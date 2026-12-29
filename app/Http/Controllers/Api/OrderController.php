<?php

namespace App\Http\Controllers\Api;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use App\Models\Batch;
use App\Models\Coupon;
use App\Models\Order;
use App\Models\OrderDetail;
use App\Models\CoursesByStudent;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use App\Services\StripeService;
use App\Models\Student;
use App\Models\Guardian;
use Illuminate\Support\Facades\Log;

class OrderController extends Controller
{
    protected $stripeService;

    public function __construct(StripeService $stripeService)
    {
        $this->stripeService = $stripeService;
    }

    /**
     * Validate coupon code
     */
    public function validateCoupon(Request $request)
    {
        $request->validate([
            'coupon_code' => 'required|string',
        ]);

        $coupon = Coupon::where('code', $request->coupon_code)
            ->where('is_active', true)
            ->where(function ($q) {
                $q->whereNull('valid_until')
                  ->orWhere('valid_until', '>=', now());
            })
            ->where(function ($q) {
                $q->whereNull('valid_from')
                  ->orWhere('valid_from', '<=', now());
            })
            ->where(function ($q) {
                $q->whereNull('usage_limit')
                  ->orWhereColumn('used_count', '<', 'usage_limit');
            })
            ->first();

        if (!$coupon) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired coupon code.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'Coupon applied successfully.',
            'data' => [
                'coupon_code'    => $coupon->code,
                'discount_type'  => $coupon->discount_type,
                'discount_value' => $coupon->discount_amount,
            ]
        ]);
    }

    /**
     * Store order for guardian (single course)
     */
    public function GuardianOrderstore(Request $request)
    {
        $request->validate([
            'guardian_id'      => 'required|exists:guardians,id',
            'student_id'       => 'required|exists:students,id',
            'course_id'        => 'required|exists:courses,id',
            'batch_id'         => 'required|exists:batches,id',
            'sub_amount'       => 'required|numeric',
            'total_amount'     => 'required|numeric',
            'payment_method'   => 'required|string',
            'discount'         => 'nullable|numeric',
            'coupon_code'      => 'nullable|string',
            'note'             => 'nullable|string',
            'is_financed'      => 'nullable|boolean',
            'finance_id'       => 'required_if:is_financed,true|nullable|string',
            'finance_provider' => 'required_if:is_financed,true|nullable|string',
            'success_url'      => 'required_if:payment_method,stripe|nullable|url',
            'cancel_url'       => 'required_if:payment_method,stripe|nullable|url',
        ]);

        // 1. Already enrolled check
        $alreadyEnrolled = CoursesByStudent::where('student_id', $request->student_id)
            ->where('course_id', $request->course_id)
            ->where('status', 'enrolled')
            ->exists();

        if ($alreadyEnrolled) {
            return response()->json([
                'success' => false,
                'message' => 'This student is already enrolled in this course.',
            ], 409);
        }

        // 2. Batch limit check
        $batch = Batch::findOrFail($request->batch_id);
        if ($batch->students !== null) {
            $enrolledCount = CoursesByStudent::where('batch_id', $request->batch_id)
                ->whereIn('status', ['enrolled', 'pending_payment'])
                ->count();

            if ($enrolledCount >= $batch->students) {
                return response()->json([
                    'success' => false,
                    'message' => 'This batch is full. No more enrollments allowed.',
                ], 422);
            }
        }

        // 3. Coupon check
        if ($request->coupon_code) {
            $coupon = Coupon::where('code', $request->coupon_code)
                ->where('is_active', true)
                ->where(function ($q) {
                    $q->whereNull('valid_until')
                      ->orWhere('valid_until', '>=', now());
                })
                ->where(function ($q) {
                    $q->whereNull('valid_from')
                      ->orWhere('valid_from', '<=', now());
                })
                ->where(function ($q) {
                    $q->whereNull('usage_limit')
                      ->orWhereColumn('used_count', '<', 'usage_limit');
                })
                ->lockForUpdate()
                ->first();

            if (!$coupon) {
                return response()->json([
                    'success' => false,
                    'message' => 'Coupon code is invalid or expired.',
                ], 422);
            }

            $coupon->increment('used_count');
        }

        try {
            DB::beginTransaction();

            // 4. Order create
            $order = Order::create([
                'order_number'     => 'ORD-' . date('Ymd') . '-' . strtoupper(Str::random(6)),
                'guardian_id'      => $request->guardian_id,
                'student_id'       => $request->student_id,
                'sub_amount'       => $request->sub_amount,
                'total_amount'     => $request->total_amount,
                'discount'         => $request->discount ?? 0,
                'coupon_code'      => $request->coupon_code,
                'payment_method'   => $request->payment_method,
                'status'           => 'pending',
                'payment_status'   => 'pending',
                'note'             => $request->note,
                'is_financed'      => $request->is_financed ?? false,
                'finance_id'       => $request->finance_id,
                'finance_provider' => $request->finance_provider,
                'ordered_at'       => now(),
            ]);

            // 5. Order detail
            OrderDetail::create([
                'order_id'   => $order->id,
                'course_id'  => $request->course_id,
                'student_id' => $request->student_id,
                'price'      => $request->total_amount,
            ]);

            // 6. Enrollment
            $status     = $request->payment_method === 'stripe' ? 'pending_payment' : 'enrolled';
            $enrolledAt = $request->payment_method === 'stripe' ? null : now();

            CoursesByStudent::updateOrCreate(
                [
                    'course_id'  => $request->course_id,
                    'student_id' => $request->student_id,
                ],
                [
                    'batch_id'    => $request->batch_id,
                    'order_id'    => $order->id,
                    'enrolled_at' => $enrolledAt,
                    'status'      => $status,
                ]
            );

            DB::commit();

            if ($request->payment_method === 'stripe') {
                $checkoutUrl = $this->createStripeCheckoutSession($order, $request->success_url, $request->cancel_url);

                if (!$checkoutUrl) {
                    throw new \Exception('Failed to create Stripe checkout session');
                }

                return response()->json([
                    'success' => true,
                    'message' => 'Redirect to Stripe checkout.',
                    'data' => [
                        'order'        => $order,
                        'checkout_url' => $checkoutUrl,
                        'redirect'     => true
                    ],
                ], 201);
            }

            return response()->json([
                'success' => true,
                'message' => 'Order placed successfully.',
                'data'    => $order->load('orderDetails.course'),
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Order failed: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Store order for student (single course) — existing flow
     */
    public function store(Request $request)
    {
        $request->validate([
            'course_id'        => 'required|exists:courses,id',
            'batch_id'         => 'required|exists:batches,id',
            'sub_amount'       => 'required|numeric',
            'total_amount'     => 'required|numeric',
            'payment_method'   => 'required|string',
            'discount'         => 'nullable|numeric',
            'coupon_code'      => 'nullable|string',
            'note'             => 'nullable|string',
            'is_financed'      => 'nullable|boolean',
            'finance_id'       => 'required_if:is_financed,true|nullable|string',
            'finance_provider' => 'required_if:is_financed,true|nullable|string',
            'success_url'      => 'required_if:payment_method,stripe|nullable|url',
            'cancel_url'       => 'required_if:payment_method,stripe|nullable|url',
        ]);

        $alreadyEnrolled = CoursesByStudent::where('student_id', Auth::user()->id)
            ->where('course_id', $request->course_id)
            ->where('status', 'enrolled')
            ->exists();

        if ($alreadyEnrolled) {
            return response()->json([
                'success' => false,
                'message' => 'You are already enrolled in this course.',
            ], 409);
        }

        $batch = Batch::findOrFail($request->batch_id);
        if ($batch->students !== null) {
            $enrolledCount = CoursesByStudent::where('batch_id', $request->batch_id)
                ->whereIn('status', ['enrolled', 'pending_payment'])
                ->count();

            if ($enrolledCount >= $batch->students) {
                return response()->json([
                    'success' => false,
                    'message' => 'This batch is full. No more enrollments allowed.',
                ], 422);
            }
        }

        if ($request->coupon_code) {
            $coupon = Coupon::where('code', $request->coupon_code)
                ->where('is_active', true)
                ->where(function ($q) {
                    $q->whereNull('valid_until')
                      ->orWhere('valid_until', '>=', now());
                })
                ->where(function ($q) {
                    $q->whereNull('valid_from')
                      ->orWhere('valid_from', '<=', now());
                })
                ->where(function ($q) {
                    $q->whereNull('usage_limit')
                      ->orWhereColumn('used_count', '<', 'usage_limit');
                })
                ->lockForUpdate()
                ->first();

            if (!$coupon) {
                return response()->json([
                    'success' => false,
                    'message' => 'Coupon code is invalid or expired.',
                ], 422);
            }

            $coupon->increment('used_count');
        }

        try {
            DB::beginTransaction();

            $order = Order::create([
                'order_number'     => 'ORD-' . date('Ymd') . '-' . strtoupper(Str::random(6)),
                'student_id'       => Auth::user()->id,
                'sub_amount'       => $request->sub_amount,
                'total_amount'     => $request->total_amount,
                'discount'         => $request->discount ?? 0,
                'coupon_code'      => $request->coupon_code,
                'payment_method'   => $request->payment_method,
                'status'           => 'pending',
                'payment_status'   => 'pending',
                'note'             => $request->note,
                'is_financed'      => $request->is_financed ?? false,
                'finance_id'       => $request->finance_id,
                'finance_provider' => $request->finance_provider,
                'ordered_at'       => now(),
            ]);

            OrderDetail::create([
                'order_id'   => $order->id,
                'course_id'  => $request->course_id,
                'student_id' => Auth::user()->id,
                'price'      => $request->total_amount,
            ]);

            $status     = $request->payment_method === 'stripe' ? 'pending_payment' : 'enrolled';
            $enrolledAt = $request->payment_method === 'stripe' ? null : now();

            CoursesByStudent::updateOrCreate(
                [
                    'course_id'  => $request->course_id,
                    'student_id' => Auth::user()->id,
                ],
                [
                    'batch_id'    => $request->batch_id,
                    'order_id'    => $order->id,
                    'enrolled_at' => $enrolledAt,
                    'status'      => $status,
                ]
            );

            DB::commit();

            if ($request->payment_method === 'stripe') {
                $checkoutUrl = $this->createStripeCheckoutSession($order, $request->success_url, $request->cancel_url);

                if (!$checkoutUrl) {
                    throw new \Exception('Failed to create Stripe checkout session');
                }

                return response()->json([
                    'success' => true,
                    'message' => 'Redirect to Stripe checkout.',
                    'data' => [
                        'order'        => $order,
                        'checkout_url' => $checkoutUrl,
                        'redirect'     => true
                    ],
                ], 201);
            }

            return response()->json([
                'success' => true,
                'message' => 'Order placed successfully.',
                'data'    => $order->load('orderDetails.course'),
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Order failed: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * ✅ NEW — MULTI-COURSE order (registration flow)
     * 1 order + N order_details + N course links + 1 Stripe session
     */
    public function storeMulti(Request $request)
    {
        $request->validate([
            'items'                => 'required|array|min:1',
            'items.*.course_id'    => 'required|integer|exists:courses,id',
            'items.*.batch_id'     => 'required|integer|exists:batches,id',
            'items.*.sub_amount'   => 'required|numeric',
            'items.*.total_amount' => 'required|numeric',
            'items.*.discount'     => 'nullable|numeric',

            'sub_amount'           => 'required|numeric',
            'total_amount'         => 'required|numeric',
            'discount'             => 'nullable|numeric',
            'coupon_code'          => 'nullable|string',
            'note'                 => 'nullable|string',
            'payment_method'       => 'required|string',
            'is_financed'          => 'nullable|boolean',
            'finance_id'           => 'required_if:is_financed,true|nullable|string',
            'finance_provider'     => 'required_if:is_financed,true|nullable|string',
            'success_url'          => 'required_if:payment_method,stripe|nullable|url',
            'cancel_url'           => 'required_if:payment_method,stripe|nullable|url',
        ]);

        $studentId = Auth::user()->id;
        $items     = $request->input('items');

        // 1) Validate each item
        foreach ($items as $item) {
            $already = CoursesByStudent::where('student_id', $studentId)
                ->where('course_id', $item['course_id'])
                ->where('status', 'enrolled')
                ->exists();

            if ($already) {
                return response()->json([
                    'success' => false,
                    'message' => 'Already enrolled in course ID ' . $item['course_id'],
                ], 409);
            }

            $batch = Batch::findOrFail($item['batch_id']);
            if ((int) $batch->course_id !== (int) $item['course_id']) {
                return response()->json([
                    'success' => false,
                    'message' => "Batch {$batch->id} does not belong to course {$item['course_id']}.",
                ], 422);
            }
            if ($batch->students !== null) {
                $count = CoursesByStudent::where('batch_id', $item['batch_id'])
                    ->whereIn('status', ['enrolled', 'pending_payment'])
                    ->count();
                if ($count >= $batch->students) {
                    return response()->json([
                        'success' => false,
                        'message' => "Batch '{$batch->name}' is full.",
                    ], 422);
                }
            }
        }

        // 2) Coupon check
        if ($request->coupon_code) {
            $coupon = Coupon::where('code', $request->coupon_code)
                ->where('is_active', true)
                ->where(function ($q) {
                    $q->whereNull('valid_until')->orWhere('valid_until', '>=', now());
                })
                ->where(function ($q) {
                    $q->whereNull('valid_from')->orWhere('valid_from', '<=', now());
                })
                ->where(function ($q) {
                    $q->whereNull('usage_limit')->orWhereColumn('used_count', '<', 'usage_limit');
                })
                ->lockForUpdate()
                ->first();

            if (!$coupon) {
                return response()->json([
                    'success' => false,
                    'message' => 'Coupon code is invalid or expired.',
                ], 422);
            }
            $coupon->increment('used_count');
        }

        try {
            DB::beginTransaction();

            // 3) ONE order
            $order = Order::create([
                'order_number'     => 'ORD-' . date('Ymd') . '-' . strtoupper(Str::random(6)),
                'student_id'       => $studentId,
                'sub_amount'       => $request->sub_amount,
                'total_amount'     => $request->total_amount,
                'discount'         => $request->discount ?? 0,
                'coupon_code'      => $request->coupon_code,
                'payment_method'   => $request->payment_method,
                'status'           => 'pending',
                'payment_status'   => 'pending',
                'note'             => $request->note,
                'is_financed'      => $request->is_financed ?? false,
                'finance_id'       => $request->finance_id,
                'finance_provider' => $request->finance_provider,
                'ordered_at'       => now(),
            ]);

            // 4) N order details + N course links
            $status     = $request->payment_method === 'stripe' ? 'pending_payment' : 'enrolled';
            $enrolledAt = $request->payment_method === 'stripe' ? null : now();

            foreach ($items as $item) {
                OrderDetail::create([
                    'order_id'   => $order->id,
                    'course_id'  => $item['course_id'],
                    'student_id' => $studentId,
                    'price'      => $item['total_amount'],
                ]);

                CoursesByStudent::updateOrCreate(
                    [
                        'student_id' => $studentId,
                        'course_id'  => $item['course_id'],
                    ],
                    [
                        'batch_id'    => $item['batch_id'],
                        'order_id'    => $order->id,
                        'status'      => $status,
                        'enrolled_at' => $enrolledAt,
                    ]
                );
            }

            DB::commit();

            // 5) Stripe or plain response
            if ($request->payment_method === 'stripe') {
                $checkoutUrl = $this->createMultiItemStripeSession(
                    $order,
                    $request->success_url,
                    $request->cancel_url
                );

                if (!$checkoutUrl) {
                    throw new \Exception('Failed to create Stripe checkout session');
                }

                return response()->json([
                    'success' => true,
                    'message' => 'Redirect to Stripe checkout.',
                    'data' => [
                        'order'        => $order->load('orderDetails.course'),
                        'checkout_url' => $checkoutUrl,
                        'redirect'     => true,
                    ],
                ], 201);
            }

            return response()->json([
                'success' => true,
                'message' => 'Order placed successfully.',
                'data'    => $order->load('orderDetails.course'),
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            Log::error('storeMulti failed: ' . $e->getMessage(), [
                'trace' => $e->getTraceAsString(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Order failed: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Stripe — single-item session (existing flow)
     */
    private function createStripeCheckoutSession($order, $successUrl, $cancelUrl)
    {
        try {
            $stripe = new \Stripe\StripeClient(config('services.stripe.secret'));

            $orderDetail = OrderDetail::where('order_id', $order->id)->first();
            $course = $orderDetail->course;
            $courseName = $course->course_name ?? 'Course Enrollment';

            $lineItems = [
                [
                    'price_data' => [
                        'currency' => 'usd',
                        'product_data' => [
                            'name' => $courseName,
                            'description' => 'Order #' . $order->order_number,
                            'metadata' => [
                                'order_id' => $order->id,
                                'order_number' => $order->order_number,
                            ]
                        ],
                        'unit_amount' => intval($order->total_amount * 100),
                    ],
                    'quantity' => 1,
                ],
            ];

            $successUrlWithParams = $successUrl;
            $cancelUrlWithParams = $cancelUrl;

            if (strpos($successUrlWithParams, 'order_id=') === false) {
                $separator = strpos($successUrlWithParams, '?') === false ? '?' : '&';
                $successUrlWithParams .= $separator . 'order_id=' . $order->id;
            }
            if (strpos($cancelUrlWithParams, 'order_id=') === false) {
                $separator = strpos($cancelUrlWithParams, '?') === false ? '?' : '&';
                $cancelUrlWithParams .= $separator . 'order_id=' . $order->id;
            }

            Log::info('🔗 Stripe URLs:', [
                'success_url' => $successUrlWithParams,
                'cancel_url' => $cancelUrlWithParams,
                'order_id' => $order->id
            ]);

            $session = $stripe->checkout->sessions->create([
                'success_url' => $successUrlWithParams . '&session_id={CHECKOUT_SESSION_ID}',
                'cancel_url' => $cancelUrlWithParams,
                'payment_method_types' => ['card'],
                'line_items' => $lineItems,
                'mode' => 'payment',
                'metadata' => [
                    'order_id' => $order->id,
                    'order_number' => $order->order_number,
                    'student_id' => $order->student_id,
                ],
                'customer_email' => Auth::user()->email ?? null,
                'payment_intent_data' => [
                    'metadata' => [
                        'order_id' => $order->id,
                        'order_number' => $order->order_number,
                    ]
                ],
            ]);

            $order->update(['checkout_session_id' => $session->id]);

            Log::info('✅ Stripe session created:', [
                'session_id' => $session->id,
                'order_id' => $order->id,
                'url' => $session->url
            ]);

            return $session->url;

        } catch (\Exception $e) {
            Log::error('Stripe Checkout Session Error: ' . $e->getMessage());
            Log::error('Stack trace: ' . $e->getTraceAsString());
            return null;
        }
    }

    /**
     * ✅ NEW — Stripe multi-item session (registration flow)
     */
    private function createMultiItemStripeSession($order, $successUrl, $cancelUrl)
    {
        try {
            $stripe = new \Stripe\StripeClient(config('services.stripe.secret'));

            $orderDetails = OrderDetail::with('course')
                ->where('order_id', $order->id)
                ->get();

            if ($orderDetails->isEmpty()) {
                Log::error('No order details for order', ['order_id' => $order->id]);
                return null;
            }

            $lineItems = [];
            foreach ($orderDetails as $detail) {
                $courseName = $detail->course->course_name ?? 'Course Enrollment';
                $lineItems[] = [
                    'price_data' => [
                        'currency' => 'usd',
                        'product_data' => [
                            'name'        => $courseName,
                            'description' => 'Order #' . $order->order_number,
                            'metadata' => [
                                'order_id'     => $order->id,
                                'order_number' => $order->order_number,
                                'course_id'    => $detail->course_id,
                            ],
                        ],
                        'unit_amount' => intval($detail->price * 100),
                    ],
                    'quantity' => 1,
                ];
            }

            $successUrlWithParams = $successUrl;
            $cancelUrlWithParams  = $cancelUrl;

            if (strpos($successUrlWithParams, 'order_id=') === false) {
                $sep = strpos($successUrlWithParams, '?') === false ? '?' : '&';
                $successUrlWithParams .= $sep . 'order_id=' . $order->id;
            }
            if (strpos($cancelUrlWithParams, 'order_id=') === false) {
                $sep = strpos($cancelUrlWithParams, '?') === false ? '?' : '&';
                $cancelUrlWithParams .= $sep . 'order_id=' . $order->id;
            }

            $session = $stripe->checkout->sessions->create([
                'success_url'          => $successUrlWithParams . '&session_id={CHECKOUT_SESSION_ID}',
                'cancel_url'           => $cancelUrlWithParams,
                'payment_method_types' => ['card'],
                'line_items'           => $lineItems,
                'mode'                 => 'payment',
                'metadata' => [
                    'order_id'     => $order->id,
                    'order_number' => $order->order_number,
                    'student_id'   => $order->student_id,
                    'is_multi'     => 'true',
                ],
                'customer_email' => Auth::user()->email ?? null,
                'payment_intent_data' => [
                    'metadata' => [
                        'order_id'     => $order->id,
                        'order_number' => $order->order_number,
                    ],
                ],
            ]);

            $order->update(['checkout_session_id' => $session->id]);

            Log::info('✅ Multi-item Stripe session created', [
                'session_id' => $session->id,
                'order_id'   => $order->id,
                'items'      => count($lineItems),
                'url'        => $session->url,
            ]);

            return $session->url;

        } catch (\Exception $e) {
            Log::error('Multi-item Stripe Error: ' . $e->getMessage());
            Log::error($e->getTraceAsString());
            return null;
        }
    }

    /**
     * Handle Stripe Webhook
     */
    public function handleStripeWebhook(Request $request)
    {
        $payload = $request->getContent();
        $sigHeader = $request->header('Stripe-Signature');
        $webhookSecret = config('services.stripe.webhook_secret');

        try {
            $event = \Stripe\Webhook::constructEvent(
                $payload,
                $sigHeader,
                $webhookSecret
            );
        } catch (\UnexpectedValueException $e) {
            return response()->json(['error' => 'Invalid payload'], 400);
        } catch (\Stripe\Exception\SignatureVerificationException $e) {
            return response()->json(['error' => 'Invalid signature'], 400);
        }

        switch ($event->type) {
            case 'checkout.session.completed':
                $session = $event->data->object;
                $this->handleCheckoutSessionCompleted($session);
                break;

            case 'checkout.session.expired':
                $session = $event->data->object;
                $this->handleCheckoutSessionExpired($session);
                break;

            case 'payment_intent.succeeded':
                $paymentIntent = $event->data->object;
                $this->handleSuccessfulPayment($paymentIntent);
                break;

            case 'payment_intent.payment_failed':
                $paymentIntent = $event->data->object;
                $this->handleFailedPayment($paymentIntent);
                break;

            case 'charge.refunded':
                $charge = $event->data->object;
                $this->handleRefundedPayment($charge);
                break;

            default:
                Log::info('Received unknown event type: ' . $event->type);
        }

        return response()->json(['received' => true]);
    }

    /**
     * Handle checkout session completed — ALL enrollments
     */
    protected function handleCheckoutSessionCompleted($session)
    {
        try {
            DB::transaction(function () use ($session) {
                $orderId = $session->metadata->order_id ?? null;

                if (!$orderId) {
                    Log::warning('No order_id in checkout session metadata', ['session_id' => $session->id]);
                    return;
                }

                $order = Order::where('id', $orderId)->lockForUpdate()->first();

                if ($order && $order->status !== 'paid') {
                    $paymentIntentId = $session->payment_intent;

                    $order->update([
                        'status'            => 'paid',
                        'payment_status'    => 'succeeded',
                        'payment_intent_id' => $paymentIntentId,
                        'paid_at'           => now(),
                    ]);

                    // ✅ Update ALL pending enrollments of this order
                    CoursesByStudent::where('order_id', $order->id)
                        ->where('status', 'pending_payment')
                        ->update([
                            'enrolled_at' => now(),
                            'status'      => 'enrolled',
                        ]);

                    Log::info('Payment successful for order', [
                        'order_id' => $order->id,
                        'order_number' => $order->order_number,
                    ]);
                }
            });
        } catch (\Exception $e) {
            Log::error('Failed to handle checkout session completed: ' . $e->getMessage());
        }
    }

    /**
     * Handle checkout session expired
     */
    protected function handleCheckoutSessionExpired($session)
    {
        try {
            $orderId = $session->metadata->order_id ?? null;

            if ($orderId) {
                $order = Order::find($orderId);

                if ($order && $order->status === 'pending') {
                    DB::transaction(function () use ($order) {
                        $order->update([
                            'status' => 'expired',
                            'payment_status' => 'expired',
                        ]);

                        CoursesByStudent::where('order_id', $order->id)
                            ->where('status', 'pending_payment')
                            ->delete();

                        if ($order->coupon_code) {
                            $coupon = Coupon::where('code', $order->coupon_code)->first();
                            if ($coupon) {
                                $coupon->decrement('used_count');
                            }
                        }
                    });
                }
            }
        } catch (\Exception $e) {
            Log::error('Failed to handle checkout session expired: ' . $e->getMessage());
        }
    }

    /**
     * Handle successful payment — ALL enrollments
     */
    protected function handleSuccessfulPayment($paymentIntent)
    {
        try {
            DB::transaction(function () use ($paymentIntent) {
                $order = Order::where('payment_intent_id', $paymentIntent->id)
                    ->lockForUpdate()
                    ->first();

                if (!$order && isset($paymentIntent->metadata->order_id)) {
                    $order = Order::where('id', $paymentIntent->metadata->order_id)
                        ->lockForUpdate()
                        ->first();
                }

                if ($order && $order->status !== 'paid') {
                    $order->update([
                        'status'            => 'paid',
                        'payment_status'    => 'succeeded',
                        'payment_intent_id' => $paymentIntent->id,
                        'paid_at'           => now(),
                    ]);

                    // ✅ Update ALL pending enrollments
                    CoursesByStudent::where('order_id', $order->id)
                        ->where('status', 'pending_payment')
                        ->update([
                            'enrolled_at' => now(),
                            'status'      => 'enrolled',
                        ]);

                    Log::info('Payment successful for order via payment_intent', ['order_id' => $order->id]);
                }
            });
        } catch (\Exception $e) {
            Log::error('Failed to handle successful payment: ' . $e->getMessage());
        }
    }

    /**
     * Handle failed payment
     */
    protected function handleFailedPayment($paymentIntent)
    {
        try {
            $order = Order::where('payment_intent_id', $paymentIntent->id)->first();

            if ($order) {
                $order->update([
                    'payment_status' => 'failed',
                    'status' => 'failed',
                ]);

                CoursesByStudent::where('order_id', $order->id)
                    ->where('status', 'pending_payment')
                    ->delete();

                Log::info('Payment failed for order', ['order_id' => $order->id]);
            }
        } catch (\Exception $e) {
            Log::error('Failed to handle failed payment: ' . $e->getMessage());
        }
    }

    /**
     * Handle refunded payment
     */
    protected function handleRefundedPayment($charge)
    {
        try {
            $paymentIntentId = $charge->payment_intent;

            if ($paymentIntentId) {
                $order = Order::where('payment_intent_id', $paymentIntentId)->first();

                if ($order) {
                    DB::transaction(function () use ($order) {
                        $order->update([
                            'status' => 'refunded',
                            'payment_status' => 'refunded',
                        ]);

                        CoursesByStudent::where('order_id', $order->id)
                            ->update([
                                'status' => 'refunded',
                                'enrolled_at' => null,
                            ]);

                        Log::info('Order refunded', ['order_id' => $order->id]);
                    });
                }
            }
        } catch (\Exception $e) {
            Log::error('Failed to handle refunded payment: ' . $e->getMessage());
        }
    }

    /**
     * Verify Stripe payment after redirect — ✅ FIXED (no payment_status column)
     */
    public function verifyPayment(Request $request)
    {
        $request->validate([
            'session_id' => 'required|string',
            'order_id'   => 'required|exists:orders,id',
        ]);

        $order = Order::find($request->order_id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found.',
            ], 404);
        }

        try {
            $stripe = new \Stripe\StripeClient(config('services.stripe.secret'));
            $session = $stripe->checkout->sessions->retrieve($request->session_id);

            if ($session->payment_status === 'paid') {
                if ($order->status !== 'paid') {
                    DB::transaction(function () use ($order, $session) {
                        $order->update([
                            'status'            => 'paid',
                            'payment_status'    => 'succeeded',
                            'payment_intent_id' => $session->payment_intent,
                            'paid_at'           => now(),
                        ]);

                        // ✅ Update ALL pending enrollments of this order
                        CoursesByStudent::where('order_id', $order->id)
                            ->where('status', 'pending_payment')
                            ->update([
                                'enrolled_at' => now(),
                                'status'      => 'enrolled',
                            ]);
                    });
                }

                return response()->json([
                    'success' => true,
                    'message' => 'Payment verified successfully.',
                    'data' => [
                        'order' => $order->fresh(),
                        'payment_status' => 'paid',
                    ]
                ]);
            }

            return response()->json([
                'success' => false,
                'message' => 'Payment not completed.',
                'data' => [
                    'payment_status' => $session->payment_status,
                ],
            ], 422);

        } catch (\Exception $e) {
            Log::error('verifyPayment failed: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to verify payment: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Process refund for an order
     */
    public function refundOrder(Request $request, $orderId)
    {
        $request->validate([
            'amount' => 'nullable|numeric|min:0',
            'reason' => 'nullable|string',
        ]);

        $order = Order::findOrFail($orderId);

        if ($order->status !== 'paid') {
            return response()->json([
                'success' => false,
                'message' => 'Only paid orders can be refunded.',
            ], 422);
        }

        if ($order->status === 'refunded') {
            return response()->json([
                'success' => false,
                'message' => 'Order already refunded.',
            ], 422);
        }

        if (!$order->payment_intent_id) {
            return response()->json([
                'success' => false,
                'message' => 'No payment record found for this order.',
            ], 422);
        }

        $refundAmount = $request->amount ? $request->amount * 100 : null;

        $result = $this->stripeService->refundPayment(
            $order->payment_intent_id,
            $refundAmount
        );

        if (!$result['success']) {
            return response()->json([
                'success' => false,
                'message' => $result['message'],
            ], 500);
        }

        return response()->json([
            'success' => true,
            'message' => 'Refund processed successfully.',
            'data' => [
                'refund_id' => $result['refund_id'],
                'order_id'  => $order->id,
            ],
        ]);
    }

    /**
     * Get payment status for an order
     */
    public function getPaymentStatus($orderId)
    {
        $order = Order::where('student_id', Auth::user()->id)->find($orderId);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'status'         => $order->status,
                'payment_status' => $order->payment_status,
                'paid_at'        => $order->paid_at,
                'amount'         => $order->total_amount,
            ],
        ]);
    }

    /**
     * List student orders
     */
    public function index()
    {
        $orders = Order::where('student_id', Auth::user()->id)
            ->with(['orderDetails.course', 'coursesByStudent.batch'])
            ->orderBy('id', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data'    => $orders,
        ]);
    }

    /**
     * Show specific order
     */
    public function show($id)
    {
        $order = Order::where('student_id', Auth::user()->id)
            ->with(['orderDetails.course', 'coursesByStudent.batch'])
            ->find($id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data'    => $order,
        ]);
    }

    /**
     * Cancel pending order
     */
    public function cancelOrder($orderId)
    {
        $order = Order::where('student_id', Auth::user()->id)
            ->where('status', 'pending')
            ->find($orderId);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or cannot be cancelled.',
            ], 404);
        }

        try {
            DB::transaction(function () use ($order) {
                $order->update(['status' => 'cancelled']);

                CoursesByStudent::where('order_id', $order->id)
                    ->where('status', 'pending_payment')
                    ->delete();

                if ($order->coupon_code) {
                    $coupon = Coupon::where('code', $order->coupon_code)->first();
                    if ($coupon) {
                        $coupon->decrement('used_count');
                    }
                }
            });

            return response()->json([
                'success' => true,
                'message' => 'Order cancelled successfully.',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to cancel order: ' . $e->getMessage(),
            ], 500);
        }
    }


    // ============ ADMIN ============

    public function adminIndex(Request $request)
    {
        $query = Order::with([
            'student',
            'student.guardian',
            'orderDetails.course',
        ])->orderBy('created_at', 'desc');

        if ($request->has('status') && $request->status) {
            $query->where('status', $request->status);
        }

        if ($request->has('search') && $request->search) {
            $search = $request->search;
            $query->whereHas('student', function ($q) use ($search) {
                $q->where('first_name', 'like', "%{$search}%")
                  ->orWhere('last_name', 'like', "%{$search}%")
                  ->orWhere('email', 'like', "%{$search}%");
            });
        }

        $orders = $query->get()->map(fn ($order) => $this->formatOrderList($order));

        return response()->json(['success' => true, 'data' => $orders]);
    }

    public function adminShow($orderId)
    {
        $order = Order::with([
            'student',
            'student.guardian',
            'orderDetails.course',
        ])->find($orderId);

        if (!$order) {
            return response()->json(['success' => false, 'message' => 'Order not found.'], 404);
        }

        return response()->json([
            'success' => true,
            'data'    => $this->formatOrderDetail($order),
        ]);
    }

    // ============ STUDENT ============

    public function studentIndex()
    {
        $user    = Auth::user();
        $student = Student::where('email', $user->email)->first();
        if (!$student) $student = $user;

        $orders = Order::with([
            'student',
            'student.guardian',
            'orderDetails.course',
        ])
        ->where('student_id', $student->id)
        ->orderBy('created_at', 'desc')
        ->get()
        ->map(fn ($order) => $this->formatOrderDetail($order));

        return response()->json(['success' => true, 'data' => $orders]);
    }

    // ============ GUARDIAN ============

    public function guardianIndex()
    {
        try {
            $user = Auth::user();

            $guardian = DB::selectOne("SELECT * FROM guardians WHERE email = ? LIMIT 1", [$user->email]);

            if (!$guardian) {
                return response()->json([
                    'success' => false,
                    'message' => 'Guardian not found.'
                ], 404);
            }

            $studentIds = DB::select("SELECT student_id FROM students_by_guardians WHERE guardian_id = ?", [$guardian->id]);
            $studentIdList = array_column($studentIds, 'student_id');

            if (empty($studentIdList)) {
                $students = DB::select("SELECT id FROM students WHERE guardian_id = ?", [$guardian->id]);
                $studentIdList = array_column($students, 'id');
            }

            if (empty($studentIdList)) {
                return response()->json([
                    'success' => true,
                    'data' => [],
                    'message' => 'No students found'
                ]);
            }

            $placeholders = implode(',', array_fill(0, count($studentIdList), '?'));

            $orders = DB::select("
                SELECT
                    o.id,
                    o.order_number,
                    o.total_amount,
                    o.sub_amount,
                    o.discount,
                    o.coupon_code,
                    o.status,
                    o.payment_status,
                    o.payment_method,
                    o.ordered_at,
                    o.created_at,
                    o.paid_at,
                    s.id as student_id,
                    s.first_name as student_first_name,
                    s.last_name as student_last_name,
                    s.email as student_email,
                    g.id as guardian_id,
                    g.first_name as guardian_first_name,
                    g.last_name as guardian_last_name,
                    g.email as guardian_email,
                    c.id as course_id,
                    c.course_name as course_name,
                    od.price as course_price
                FROM orders o
                LEFT JOIN students s ON o.student_id = s.id
                LEFT JOIN guardians g ON o.guardian_id = g.id
                LEFT JOIN order_details od ON o.id = od.order_id
                LEFT JOIN courses c ON od.course_id = c.id
                WHERE o.student_id IN ($placeholders)
                ORDER BY o.created_at DESC
            ", $studentIdList);

            $groupedOrders = [];
            foreach ($orders as $order) {
                $orderId = $order->id;

                if (!isset($groupedOrders[$orderId])) {
                    $groupedOrders[$orderId] = [
                        'id' => $order->id,
                        'order_number' => $order->order_number,
                        'student_name' => trim(($order->student_first_name ?? '') . ' ' . ($order->student_last_name ?? '')),
                        'student_email' => $order->student_email ?? 'N/A',
                        'guardian_name' => trim(($order->guardian_first_name ?? '') . ' ' . ($order->guardian_last_name ?? '')),
                        'guardian_email' => $order->guardian_email ?? null,
                        'total_amount' => floatval($order->total_amount ?? 0),
                        'sub_amount' => floatval($order->sub_amount ?? 0),
                        'discount' => floatval($order->discount ?? 0),
                        'coupon_code' => $order->coupon_code,
                        'payment_method' => $order->payment_method,
                        'status' => $order->status,
                        'payment_status' => $order->payment_status,
                        'ordered_at' => $order->ordered_at,
                        'created_at' => $order->created_at,
                        'paid_at' => $order->paid_at,
                        'courses' => []
                    ];
                }

                if ($order->course_id) {
                    $groupedOrders[$orderId]['courses'][] = [
                        'course_id' => $order->course_id,
                        'course_name' => $order->course_name ?? 'N/A',
                        'price' => floatval($order->course_price ?? 0),
                    ];
                }
            }

            $formattedOrders = array_values($groupedOrders);
            foreach ($formattedOrders as &$order) {
                if (empty($order['courses'])) {
                    $order['courses'] = [];
                }
            }

            return response()->json([
                'success' => true,
                'data' => $formattedOrders
            ]);

        } catch (\Exception $e) {
            Log::error('Error in guardianIndex: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to load bills: ' . $e->getMessage(),
            ], 500);
        }
    }

    // ============ HELPERS ============

    private function formatOrderList($order): array
    {
        $guardian = $order->student?->guardian;

        return [
            'id'             => $order->id,
            'order_number'   => $order->order_number,
            'student_name'   => trim(($order->student->first_name ?? '') . ' ' . ($order->student->last_name ?? '')),
            'student_email'  => $order->student->email ?? '-',
            'guardian_name'  => $guardian
                ? trim(($guardian->first_name ?? '') . ' ' . ($guardian->last_name ?? ''))
                : '--',
            'total_amount'   => $order->total_amount,
            'sub_amount'     => $order->sub_amount,
            'discount'       => $order->discount,
            'coupon_code'    => $order->coupon_code,
            'payment_method' => $order->payment_method,
            'status'         => $order->status,
            'ordered_at'     => $order->ordered_at,
            'created_at'     => $order->created_at,
        ];
    }

    private function formatOrderDetail($order): array
    {
        try {
            $guardian = $order->student?->guardian;
            $courses = $order->orderDetails->map(function ($detail) {
                return [
                    'course_id' => $detail->course_id,
                    'course_name' => $detail->course->course_name ?? '-',
                    'price' => $detail->price,
                ];
            });

            return [
                'id' => $order->id,
                'order_number' => $order->order_number ?? 'N/A',
                'student_name' => trim(($order->student->first_name ?? '') . ' ' . ($order->student->last_name ?? '')),
                'student_email' => $order->student->email ?? '-',
                'student_phone' => $order->student->phone ?? '-',
                'guardian_name' => $guardian ? trim(($guardian->first_name ?? '') . ' ' . ($guardian->last_name ?? '')) : '--',
                'guardian_email' => $guardian->email ?? null,
                'courses' => $courses,
                'sub_amount' => floatval($order->sub_amount ?? 0),
                'discount' => floatval($order->discount ?? 0),
                'coupon_code' => $order->coupon_code,
                'total_amount' => floatval($order->total_amount ?? 0),
                'payment_method' => $order->payment_method,
                'status' => $order->status,
                'payment_status' => $order->payment_status,
                'is_financed' => $order->is_financed ?? false,
                'finance_id' => $order->finance_id,
                'finance_provider' => $order->finance_provider,
                'note' => $order->note,
                'ordered_at' => $order->ordered_at,
                'created_at' => $order->created_at,
                'paid_at' => $order->paid_at,
                'checkout_session_id' => $order->checkout_session_id,
                'payment_intent_id' => $order->payment_intent_id,
            ];
        } catch (\Exception $e) {
            Log::error('Error in formatOrderDetail: ' . $e->getMessage());
            return [
                'id' => $order->id ?? null,
                'order_number' => $order->order_number ?? 'N/A',
                'error' => 'Failed to format order details',
            ];
        }
    }

    public function verifyGuardianPayment(Request $request)
    {
        Log::info('🔍 verifyGuardianPayment called', [
            'session_id' => $request->get('session_id'),
            'order_id' => $request->get('order_id'),
            'all_params' => $request->all()
        ]);

        $sessionId = $request->get('session_id');
        $orderId = $request->get('order_id');

        if (!$sessionId) {
            return response()->json([
                'success' => false,
                'message' => 'Missing session_id parameter.',
            ], 422);
        }

        if (!$orderId) {
            return response()->json([
                'success' => false,
                'message' => 'Missing order_id parameter.',
            ], 422);
        }

        $order = Order::find($orderId);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found.',
            ], 404);
        }

        try {
            $stripe = new \Stripe\StripeClient(config('services.stripe.secret'));
            $session = $stripe->checkout->sessions->retrieve($sessionId);

            if ($order->status === 'paid') {
                return response()->json([
                    'success' => true,
                    'message' => 'Payment already verified.',
                    'data' => [
                        'order' => $order,
                        'order_number' => $order->order_number,
                        'total_amount' => $order->total_amount,
                        'paid_at' => $order->paid_at,
                        'payment_status' => 'paid'
                    ]
                ]);
            }

            if ($session->payment_status === 'paid') {
                DB::transaction(function () use ($order, $session) {
                    $order->update([
                        'status'            => 'paid',
                        'payment_status'    => 'succeeded',
                        'payment_intent_id' => $session->payment_intent,
                        'paid_at'           => now(),
                    ]);

                    // ✅ Update ALL pending enrollments
                    CoursesByStudent::where('order_id', $order->id)
                        ->where('status', 'pending_payment')
                        ->update([
                            'enrolled_at' => now(),
                            'status'      => 'enrolled',
                        ]);
                });

                return response()->json([
                    'success' => true,
                    'message' => 'Payment verified successfully.',
                    'data' => [
                        'order' => $order,
                        'order_number' => $order->order_number,
                        'total_amount' => $order->total_amount,
                        'paid_at' => $order->paid_at,
                        'payment_status' => 'paid'
                    ]
                ]);
            }

            return response()->json([
                'success' => false,
                'message' => 'Payment not completed. Status: ' . $session->payment_status,
                'data' => [
                    'payment_status' => $session->payment_status
                ]
            ], 422);

        } catch (\Exception $e) {
            Log::error('❌ Guardian payment verification error: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to verify payment: ' . $e->getMessage(),
            ], 500);
        }
    }

    public function guardianShow($id)
    {
        $guardian = Auth::user();
        $studentIds = Student::where('guardian_id', $guardian->id)->pluck('id');

        $order = Order::with([
            'student',
            'student.guardian',
            'orderDetails.course',
            'coursesByStudent.batch',
        ])
        ->whereIn('student_id', $studentIds)
        ->find($id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $this->formatOrderDetail($order),
        ]);
    }

    public function cancelGuardianOrder($orderId)
    {
        $guardian = Auth::user();
        $studentIds = Student::where('guardian_id', $guardian->id)->pluck('id');

        $order = Order::whereIn('student_id', $studentIds)
            ->where('status', 'pending')
            ->find($orderId);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found or cannot be cancelled.',
            ], 404);
        }

        try {
            DB::transaction(function () use ($order) {
                $order->update([
                    'status' => 'cancelled',
                    'payment_status' => 'cancelled',
                ]);

                CoursesByStudent::where('order_id', $order->id)
                    ->where('status', 'pending_payment')
                    ->delete();

                if ($order->coupon_code) {
                    $coupon = Coupon::where('code', $order->coupon_code)->first();
                    if ($coupon) {
                        $coupon->decrement('used_count');
                    }
                }
            });

            return response()->json([
                'success' => true,
                'message' => 'Order cancelled successfully.',
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to cancel order: ' . $e->getMessage(),
            ], 500);
        }
    }

    public function getGuardianPaymentStatus($orderId)
    {
        $guardian = Auth::user();
        $studentIds = Student::where('guardian_id', $guardian->id)->pluck('id');

        $order = Order::whereIn('student_id', $studentIds)->find($orderId);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $order->id,
                'order_number' => $order->order_number,
                'status' => $order->status,
                'payment_status' => $order->payment_status,
                'paid_at' => $order->paid_at,
                'amount' => $order->total_amount,
                'student' => $order->student ? [
                    'id' => $order->student->id,
                    'first_name' => $order->student->first_name,
                    'last_name' => $order->student->last_name,
                ] : null,
                'course' => $order->orderDetails->first()?->course ? [
                    'id' => $order->orderDetails->first()->course->id,
                    'course_name' => $order->orderDetails->first()->course->course_name,
                ] : null,
            ],
        ]);
    }
}

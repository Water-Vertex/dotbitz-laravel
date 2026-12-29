<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Mail\AdminAppointmentConfirmationMail;
use App\Mail\AdminContactMail;
use App\Mail\CustomerAppointmentConfirmationMail;
use App\Models\Appointment;
use App\Models\Assessment;
use App\Models\AssessmentQuery;
use App\Models\Contact;
use App\Models\Course;
use App\Models\Policy;
use App\Models\CoursesByStudent;
use App\Models\Faq;
use App\Models\Blog;
use App\Models\PreRegistration;
use App\Mail\PreRegistrationConfirmationMail;
use App\Mail\AdminPreRegistrationMail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use Illuminate\Validation\Rule;

class HomeController extends Controller
{
    //

  public function index()
{
    $courses = Course::where('status', 'active')
        ->with('curriculums')
        ->orderby('sorting_order', 'asc')
        ->get();

    foreach ($courses as $course) {
        $totalWeeks = 0;

        foreach ($course->curriculums as $curriculum) {
            $totalWeeks += $this->parseWeeks($curriculum->duration);
        }

        $course->total_weeks = $totalWeeks;
    }

    $faqs = Faq::all();

    $totalSeats = 30;
    $registeredCount = PreRegistration::count();
    $remainingSeats = $totalSeats - $registeredCount;
    $remainingSeats = $remainingSeats > 0 ? $remainingSeats : 0;

    $blogs = Blog::limit(3)->get();

    return view('user.pages.index', get_defined_vars());
}

    public function About()
    {
        return view('user.pages.about');
    }

    public function Contact()
    {
        return view('user.pages.contact');
    }

    public function storeContact(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => 'required|email|max:50',
            'phone' => 'required|string|max:20',
            'subject' => 'nullable|string|max:150',
            'message' => 'required|string|max:500',
        ]);

        $contact = Contact::create([
            'name' => $request->name,
            'email' => $request->email,
            'phone' => $request->phone,
            'subject' => $request->subject,
            'message' => $request->message,
        ]);

         // ✅ Send email to admin
        Mail::to('info@dotbitz.com')->send(new AdminContactMail($contact));
        flash()->success('Your message has been sent successfully!');
        return redirect()->route('user.contact-thankyou');
    }

    public function Faq()
    {
        $faqs = Faq::all();
        return view('user.pages.faq',get_defined_vars());
    }


  public function Courses()
{
    $courses = Course::with('curriculums')
        ->orderBy('sorting_order', 'asc')
        ->get();

    foreach ($courses as $course) {
        $totalWeeks = 0;

        foreach ($course->curriculums as $curriculum) {
            $totalWeeks += $this->parseWeeks($curriculum->duration);
        }

        $course->total_weeks = $totalWeeks;
    }

    return view('user.pages.courses', get_defined_vars());
}
 private function parseWeeks(?string $duration): int
    {
        if (!$duration || trim($duration) === '') return 0;

        $d = trim($duration);

        // Range: "2-3", "1-4", "3-4"
        if (preg_match('/^(\d+)\s*-\s*(\d+)$/', $d, $m)) {
            $start = (int) $m[1];
            $end   = (int) $m[2];
            return max(0, $end - $start + 1);
        }

        // Single: "1", "2"
        if (preg_match('/^\d+$/', $d)) {
            return 1;
        }

        return 0;
    }
public function CourseDetails($slug)
{
    $course = Course::where('slug', $slug)
        ->with(['curriculums', 'instructors.details'])
        ->firstOrFail();

    // Calculate total weeks from curriculums
    $totalWeeks = 0;
    foreach ($course->curriculums as $curriculum) {
        $totalWeeks += $this->parseWeeks($curriculum->duration);
    }
    
    // Store total weeks in course object for use in view
    $course->total_weeks = $totalWeeks;

    $student_count = CoursesByStudent::where('course_id', $course->id)->count();

    // Dynamic reviews
    $reviews = \App\Models\Review::where('course_id', $course->id)
        ->where(function($q) {
            $q->where('status', 'approved')
              ->orWhere('status', 1);
        })
        ->latest()
        ->get();

    // Rating stats
    $totalReviews = $reviews->count();
    $averageRating = $totalReviews > 0 ? round($reviews->avg('rating'), 1) : 0;
    $ratingDistribution = [];
    for ($i = 5; $i >= 1; $i--) {
        $count = $reviews->where('rating', $i)->count();
        $ratingDistribution[$i] = [
            'count' => $count,
            'percent' => $totalReviews > 0 ? round(($count / $totalReviews) * 100) : 0,
        ];
    }

    // Simplified instructor processing - FIXED ambiguous column
    $courseInstructors = $course->instructors->map(function($instructor) use ($course) {
        // FIX: Specify table name for all conditions
        $instructorCourses = $instructor->courses()
            ->withCount('students')
            ->where('courses.status', 'active')  // Added 'courses.' prefix
            ->where('courses.id', '!=', $course->id)  // Added 'courses.' prefix
            ->get();
        
        $totalStudents = $instructorCourses->sum('students_count');
        
        return [
            'id' => $instructor->id,
            'first_name' => $instructor->first_name,
            'last_name' => $instructor->last_name,
            'email' => $instructor->email,
            'work_experience' => $instructor->work_experience,
            'status' => $instructor->status,
            'details' => $instructor->details,
            'other_courses' => $instructorCourses,
            'total_courses' => $instructorCourses->count(),
            'total_students' => $totalStudents,
        ];
    });

    $relatedCourses = Course::where('id', '!=', $course->id)
        ->where('status', 'active')
        ->inRandomOrder()
        ->limit(3)
        ->get();

    return view('user.pages.course-details', get_defined_vars());
}

    public function Assessmentindex()
    {
        $assessment_queries = AssessmentQuery::with('course')
            ->withExists('assigned as already_assigned')
            ->get();
        return response()->json($assessment_queries);
    }

    public function storeAppointment(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'email' => [
                'required',
                'email',
                'max:50',
                Rule::unique('appointments')->where(function ($q) use ($request) {
                    return $q->where('course_id', $request->course_id);
                }),
            ],
            'phone' => [
                'required',
                'string',
                'max:20',
                Rule::unique('appointments')->where(function ($q) use ($request) {
                    return $q->where('course_id', $request->course_id);
                }),
            ],
            'message' => 'nullable|string|max:255',
            'appointment_date' => 'required',
            'appointment_time' => 'required',
            'course_id' => 'required|integer',
        ], [
            'email.unique' => 'This email is already booked for this course.',
            'phone.unique' => 'This phone number is already booked for this course.',
        ]);

        $appointment = Appointment::create([
            'name' => $request->name,
            'email' => $request->email,
            'phone' => $request->phone,
            'message' => $request->message,
            'appointment_date' => $request->appointment_date,
            'appointment_time' => $request->appointment_time,
            'course_id' => $request->course_id,
        ]);

        // ✅ Send email to user
        Mail::to($appointment->email)->send(new CustomerAppointmentConfirmationMail($appointment));

        // ✅ Send email to admin
        Mail::to('info@dotbitz.com')->send(new AdminAppointmentConfirmationMail($appointment));

        return redirect()->route('user.appointment-thankyou')->with('success', 'Appointment booked successfully!');
    }

    public function Policy($slug)
    {
        $policy = Policy::where('slug',$slug)->first();
        return view('user.pages.policy',get_defined_vars());
    }

    public function storeAssessmentQuery(Request $request)
    {
        $request->validate([
            'full_name' => 'required|string|max:100',
            'email' => 'required|email|max:50',
            'phone' => 'required|string|max:20',
            'course_id' => 'required',
        ]);

        // Save the assessment
        AssessmentQuery::create([
            'full_name' => $request->full_name,
            'email' => $request->email,
            'phone' => $request->phone,
            'course_id' => $request->course_id,
            'message' => $request->message,
        ]);

        return redirect()->route('user.assessment-thankyou')->with('success', 'You have successfully registered for this course.');
    }

    public function getAssessmentsForAppointment($id)
    {
        $assessment_query = AssessmentQuery::find($id);

        if (!$assessment_query) {
            return response()->json(['message' => 'Assessment Query not found'], 404);
        }

        if (!$assessment_query->course_id) {
            return response()->json(['message' => 'Course not found for this assessment'], 404);
        }

        $assessments = Assessment::with('questions')
            ->where('course_id', $assessment_query->course_id)
            ->get()
            ->map(function ($a) {
                return [
                    'id' => $a->id,
                    'assessment_title' => $a->assessment_title,
                    'total_marks' => $a->total_marks,
                    'questions' => $a->questions->map(function ($q) {
                        return [
                            'id' => $q->id,
                            'question' => $q->question,
                            'marks' => $q->marks,
                        ];
                    }),
                ];
            });

        return response()->json([
            'success' => true,
            'data' => $assessments
        ]);
    }

    public function BookAssessment($id)
    {
        $course = Course::find($id);
        return view('user.pages.book-assessment', get_defined_vars());
    }

    public function BookFreeAppointment()
    {
        $courses = Course::where('status','active')->get();
        return view('user.pages.book-free-appointment', get_defined_vars());
    }

    public function AssessmentThankyou()
    {
        return view('user.pages.assessment-thankyou');
    }

    public function AppointmentThankyou()
    {
        return view('user.pages.appointment-thankyou');
    }

    public function ContactThankyou()
    {
        return view('user.pages.contact-thankyou');
    }

    public function PreRegisThankyou()
    {
        return view('user.pages.pre-regis-thankyou');
    }

    // ✅ UPDATE THIS METHOD - PreRegistration page with seat count
    public function PreRegistration()
    {
        $totalSeats = 30;
        $registeredCount = PreRegistration::count();
        $remainingSeats = $totalSeats - $registeredCount;
        $remainingSeats = $remainingSeats > 0 ? $remainingSeats : 0;
        $isFull = $remainingSeats == 0;

        return view('user.pages.pre-registration', get_defined_vars());
    }

    public function StorePreRegister(Request $request)
    {
        // Validate request
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255|unique:pre_registrations,email',
            'phone' => 'required|string|max:20',
            'message' => 'nullable|string',
        ], [
            'email.unique' => 'This email is already pre-registered!',
        ]);

        // Check seat limit (maximum 20 seats)
        $totalSeats = 20;
        $registeredCount = PreRegistration::count();

        if ($registeredCount >= $totalSeats) {
            return redirect()->back()->with('error', 'Sorry! All 20 seats have been filled. Registration is now closed.');
        }

        // Create pre-registration
        $preregister = new PreRegistration;
        $preregister->name = $request->name;
        $preregister->phone = $request->phone;
        $preregister->email = $request->email;
        $preregister->message = $request->message;

        if($preregister->save())
        {
             Mail::to($preregister->email)
                ->send(new PreRegistrationConfirmationMail($preregister));

            // ✅ Admin ko notification email
            Mail::to('info@dotbitz.com')
                ->send(new AdminPreRegistrationMail($preregister));
            return redirect()->route('user.pre-regis-thankyou')->with('success', 'Your Pre-Registration form has been submitted successfully!');
        }
        else{
            return redirect()->back()->with('error', 'Something went wrong!');
        }
    }

    public function seoPage($slug)
{
    // dd($slug);

    
    
    // dd();

    $record = \App\Models\ProgramaticSeo::where('slug', $slug)
        ->first();

    if (!$record) {
        abort(404, 'Page not found for slug: ' . $slug);
    }

    return view('user.pages.seo-page', compact('record'));
}

public function Blogs()
{
    $blogs = Blog::all();
    return view('user.pages.blogs',get_defined_vars());
}

public function BlogDetail($slug)
{
    $blog = Blog::where('slug',$slug)->first();
    $blogs = Blog::where('slug','!=',$slug)->get();
    return view('user.pages.blog-details',get_defined_vars());
}

public function Sitemap()
{
    // Static Pages
    $staticPages = [
        [
            'url'        => url('/'),
            'title'      => 'Home',
            'priority'   => '1.0',
            'changefreq' => 'daily',
            'lastmod'    => now()->format('Y-m-d'),
        ],
        [
            'url'        => url('/about-us'),
            'title'      => 'About Us',
            'priority'   => '0.8',
            'changefreq' => 'monthly',
            'lastmod'    => now()->format('Y-m-d'),
        ],
        [
            'url'        => url('/contact-us'),
            'title'      => 'Contact Us',
            'priority'   => '0.7',
            'changefreq' => 'monthly',
            'lastmod'    => now()->format('Y-m-d'),
        ],
        [
            'url'        => url('/faq'),
            'title'      => 'FAQ',
            'priority'   => '0.7',
            'changefreq' => 'monthly',
            'lastmod'    => now()->format('Y-m-d'),
        ],
        [
            'url'        => url('/courses'),
            'title'      => 'Courses',
            'priority'   => '0.9',
            'changefreq' => 'weekly',
            'lastmod'    => now()->format('Y-m-d'),
        ],
        [
            'url'        => url('/book-free-appointment'),
            'title'      => 'Book Free Appointment',
            'priority'   => '0.8',
            'changefreq' => 'monthly',
            'lastmod'    => now()->format('Y-m-d'),
        ],
        [
            'url'        => url('/pre-registration'),
            'title'      => 'Pre Registration',
            'priority'   => '0.7',
            'changefreq' => 'monthly',
            'lastmod'    => now()->format('Y-m-d'),
        ],
    ];
    
    // Courses
    $courses = [];
    try {
        $courses = Course::select('id', 'course_name', 'slug', 'updated_at')
            ->get()
            ->map(function($course) {
                $slug = $course->slug ?? \Str::slug($course->course_name ?? 'course-' . $course->id);
                return [
                    'url'        => url('/course/' . $slug),
                    'title'      => $course->course_name ?? 'Course',
                    'priority'   => '0.8',
                    'changefreq' => 'weekly',
                    'lastmod'    => $course->updated_at
                        ? $course->updated_at->format('Y-m-d')
                        : now()->format('Y-m-d'),
                ];
            })->toArray();
    } catch (\Exception $e) {}

    // Policies
    $policies = [];
    try {
        if (class_exists(\App\Models\Policy::class)) {
            $policies = Policy::select('id', 'title', 'slug', 'updated_at')
                ->get()
                ->map(function($policy) {
                    return [
                        'url'        => url('/policy/' . ($policy->slug ?? $policy->id)),
                        'title'      => $policy->title ?? 'Policy',
                        'priority'   => '0.7',
                        'changefreq' => 'monthly',
                        'lastmod'    => $policy->updated_at
                            ? $policy->updated_at->format('Y-m-d')
                            : now()->format('Y-m-d'),
                    ];
                })->toArray();
        }
    } catch (\Exception $e) {}

    // Categories
    $categories = [];
    try {
        if (class_exists(\App\Models\Category::class)) {
            $categories = Category::select('id', 'name', 'slug', 'updated_at')
                ->get()
                ->map(function($category) {
                    return [
                        'url'        => url('/category/' . ($category->slug ?? $category->id)),
                        'title'      => $category->name ?? 'Category',
                        'priority'   => '0.6',
                        'changefreq' => 'weekly',
                        'lastmod'    => $category->updated_at
                            ? $category->updated_at->format('Y-m-d')
                            : now()->format('Y-m-d'),
                    ];
                })->toArray();
        }
    } catch (\Exception $e) {}

    // Combine all URLs
    $allUrls = array_merge($staticPages, $courses, $policies, $categories);
    
    // Prepare counts for statistics
    $counts = [
        'static'     => count($staticPages),
        'courses'    => count($courses),
        'policies'   => count($policies),
        'categories' => count($categories),
        'total'      => count($allUrls),
    ];
    
    // Return HTML view with all data
    return view('user.pages.sitemap', [
        'staticPages' => $staticPages,
        'courses'     => $courses,
        'policies'    => $policies,
        'categories'  => $categories,
        'allUrls'     => $allUrls,
        'counts'      => $counts,
        'lastGenerated' => now()->format('Y-m-d H:i:s'),
    ]);
}

    function getPriorityBadgeClass($priority) {
    if ($priority >= 0.8) {
        return 'bg-danger bg-opacity-10 text-danger';
    } elseif ($priority >= 0.6) {
        return 'bg-warning bg-opacity-10 text-warning';
    } else {
        return 'bg-secondary bg-opacity-10 text-secondary';
    }
}

function getFreqBadgeClass($changefreq) {
    $classes = [
        'daily' => 'bg-primary bg-opacity-10 text-primary',
        'weekly' => 'bg-info bg-opacity-10 text-info',
        'monthly' => 'bg-success bg-opacity-10 text-success',
        'yearly' => 'bg-secondary bg-opacity-10 text-secondary',
    ];
    return $classes[$changefreq] ?? 'bg-secondary bg-opacity-10 text-secondary';
}


// public function StorePreRegister(Request $request)
// {
//     $request->validate([
//         'name'    => 'required|string|max:255',
//         'email'   => 'required|email|max:255|unique:pre_registrations,email',
//         'phone'   => 'required|string|max:20',
//         'message' => 'nullable|string',
//     ], [
//         'email.unique' => 'This email is already pre-registered!',
//     ]);

//     $totalSeats      = 20;
//     $registeredCount = PreRegistration::count();

//     if ($registeredCount >= $totalSeats) {
//         return redirect()->back()->with('error', 'Sorry! All 20 seats have been filled. Registration is now closed.');
//     }

//     $preregister          = new PreRegistration;
//     $preregister->name    = $request->name;
//     $preregister->phone   = $request->phone;
//     $preregister->email   = $request->email;
//     $preregister->message = $request->message;

//     if ($preregister->save()) {
//         // ✅ Confirmation email bhejo
//         Mail::to($preregister->email)
//             ->send(new PreRegistrationConfirmationMail($preregister));

//         return redirect()->route('user.pre-regis-thankyou')
//             ->with('success', 'Your Pre-Registration form has been submitted successfully!');
//     }

//     return redirect()->back()->with('error', 'Something went wrong!');
// }

//     public function index()
//     {
//         $courses = Course::where('status', 'active')->get();
//         $faqs = Faq::all();
//         return view('user.pages.index', get_defined_vars());
//     }

//     public function About()
//     {
//         return view('user.pages.about');
//     }

//     public function Contact()
//     {
//         return view('user.pages.contact');
//     }

//     public function storeContact(Request $request)
//     {
//         $request->validate([
//             'name' => 'required|string|max:100',
//             'email' => 'required|email|max:50',
//             'phone' => 'required|string|max:20',
//             'subject' => 'nullable|string|max:150',
//             'message' => 'required|string|max:500',
//         ]);

//         $contact = Contact::create([
//             'name' => $request->name,
//             'email' => $request->email,
//             'phone' => $request->phone,
//             'subject' => $request->subject,
//             'message' => $request->message,
//         ]);

//          // ✅ Send email to admin
//         Mail::to('info@dotbitz.com')->send(new AdminContactMail($contact));
//         flash()->success('Your message has been sent successfully!');
//         return redirect()->route('user.contact-thankyou');
//     }
//     public function Faq()
//     {
//         $faqs = Faq::all();
//         return view('user.pages.faq',get_defined_vars());
//     }


//     public function Courses()
//     {
//         $courses = Course::where('status', 'active')->get(); // fetch all courses
//         return view('user.pages.courses', get_defined_vars()); // pass to view
//     }

//     public function CourseDetails($slug)
//     {
//          $course = Course::where('slug', $slug)
//         ->with('instructor','curriculums')
//         ->firstOrFail();

//         // dd($course);

//         $student_count = CoursesByStudent::where('course_id',$course->id)->count();

//     // Get related courses (same level or category)
//     $relatedCourses = Course::where('id', '!=', $course->id)
//         ->where('status', 'active')
//         ->inRandomOrder()
//         ->limit(3)
//         ->get();

//     return view('user.pages.course-details', get_defined_vars());
// }

// public function Assessmentindex()
// {
//     // dd(1);
//     $assessment_queries = AssessmentQuery::with('course')
//         ->withExists('assigned as already_assigned')
//         ->get();
//     //   dd($assessment_queries);
//     return response()->json($assessment_queries);
// }

//     public function storeAppointment(Request $request)
//     {
//         $request->validate([
//             'name' => 'required|string|max:100',

//             'email' => [
//                 'required',
//                 'email',
//                 'max:50',
//                 Rule::unique('appointments')->where(function ($q) use ($request) {
//                     return $q->where('course_id', $request->course_id);
//                 }),

//             ],

//             'phone' => [
//                 'required',
//                 'string',
//                 'max:20',
//                 Rule::unique('appointments')->where(function ($q) use ($request) {
//                     return $q->where('course_id', $request->course_id);
//                 }),

//             ],

//             'message' => 'nullable|string|max:255',
//             'appointment_date' => 'required',
//             'appointment_time' => 'required',
//             'course_id' => 'required|integer',
//         ], [
//             'email.unique' => 'This email is already booked for this course.',
//             'phone.unique' => 'This phone number is already booked for this course.',
//         ]);



//         $appointment = Appointment::create([
//             'name' => $request->name,
//             'email' => $request->email,
//             'phone' => $request->phone,
//             'message' => $request->message,
//             'appointment_date' => $request->appointment_date,
//             'appointment_time' => $request->appointment_time,
//             'course_id' => $request->course_id,
//         ]);
//         // ✅ Send email to user
//         Mail::to($appointment->email)->send(new CustomerAppointmentConfirmationMail($appointment));


//         // ✅ Send email to admin
//         Mail::to('info@dotbitz.com')->send(new AdminAppointmentConfirmationMail($appointment));

//         return redirect()->route('user.appointment-thankyou')->with('success', 'Appointment booked successfully!');
//     }

//      public function Policy($slug)
//     {
//         $policy = Policy::where('slug',$slug)->first();
//         return view('user.pages.policy',get_defined_vars());
//     }

//    public function storeAssessmentQuery(Request $request)
// {
//     $request->validate([
//         'full_name' => 'required|string|max:100',
//         'email' => 'required|email|max:50',
//         'phone' => 'required|string|max:20',
//         'course_id' => 'required',
//     ]);

//     // Check duplicate registration
//     // $exists = AssessmentQuery::where('email', $request->email)
//     //     ->where('course_id', $request->course_id)
//     //     ->exists();

//     // if ($exists) {
//     //     return back()->with('error' , 'You have already booked this course.');
//     // }

//     // Save the assessment
//     AssessmentQuery::create([
//         'full_name' => $request->full_name,
//         'email' => $request->email,
//         'phone' => $request->phone,
//         'course_id' => $request->course_id,
//         'message' => $request->message,
//     ]);

//     return redirect()->route('user.assessment-thankyou')->with('success', 'You have successfully registered for this course.');
// }

//  public function getAssessmentsForAppointment($id)
// {
//     $assessment_query = AssessmentQuery::find($id);

//     if (!$assessment_query) {
//         return response()->json(['message' => 'Assessment Query not found'], 404);
//     }

//     if (!$assessment_query->course_id) {
//         return response()->json(['message' => 'Course not found for this assessment'], 404);
//     }

//     $assessments = Assessment::with('questions')
//         ->where('course_id', $assessment_query->course_id)
//         ->get()
//         ->map(function ($a) {
//             return [
//                'id' => $a->id,
//                 'assessment_title' => $a->assessment_title,
//                 'total_marks' => $a->total_marks,
//                 'questions' => $a->questions->map(function ($q) {
//                     return [
//                         'id' => $q->id,
//                         'question' => $q->question,
//                         'marks' => $q->marks,
//                     ];
//                 }),
//             ];
//         });

//     return response()->json([
//         'success' => true,
//         'data' => $assessments
//     ]);
// }
//     public function BookAssessment($id)
//     {
//         $course = Course::find($id);
//         return view('user.pages.book-assessment', get_defined_vars());
//     }

//     public function BookFreeAppointment()
//     {
//         $courses = Course::where('status','active')->get();
//         return view('user.pages.book-free-appointment', get_defined_vars());
//     }

//     public function AssessmentThankyou()
//     {
//         return view('user.pages.assessment-thankyou');
//     }

//     public function AppointmentThankyou()
//     {
//         return view('user.pages.appointment-thankyou');
//     }

//     public function ContactThankyou()
//     {
//         return view('user.pages.contact-thankyou');
//     }

//     public function PreRegisThankyou()
//     {
//         return view('user.pages.pre-regis-thankyou');
//     }

//     public function PreRegistration()
//     {
//         return view('user.pages.pre-registration');
//     }

//     public function StorePreRegister(Request $request)
//     {
//         $preregister = new PreRegistration;
//         $preregister->name = $request->name;
//         $preregister->phone = $request->phone;
//         $preregister->email = $request->email;
//         $preregister->message = $request->message;
//         if($preregister->save())
//         {
//             return redirect()->route('user.pre-regis-thankyou')->with('success', 'Your Pre Registeration form Submitted successfully!');
//         }
//         else{
//             return redirect()->back()->with('error', 'Something went wrong!');
//         }
//     }



}

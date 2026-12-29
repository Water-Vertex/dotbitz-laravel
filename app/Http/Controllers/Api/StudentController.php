<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Jobs\SendAdminRegistrationEmail;
use App\Jobs\SendGuardianRegistrationEmail;
use App\Jobs\SendRegistrationEmails;
use App\Jobs\SendStudentRegistrationEmail;
use App\Mail\StudentEnrollmentMail;
use App\Mail\StudentEnrollmentToAdminMail;
use App\Mail\StudentEnrollmentToGuardianMail;
use App\Models\Batch;
use App\Models\CourseInstructor;
use App\Models\CoursesByStudent;
use App\Models\Guardian;
use App\Models\Student;
use App\Models\StudentDetail;
use App\Models\StudentsByGuardian;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

class StudentController extends Controller
{
    public function index()
    {
        $students = Student::with(['studentDetails', 'guardian'])->get();

        return response()->json([
            'success' => true,
            'data' => $students
        ]);
    }

    public function InstructorIndex(Request $request)
    {
        $instructorId = $request->user()->id;

        // Get all course IDs assigned to this instructor
        $courseIds = CourseInstructor::where('instructor_id', $instructorId)->pluck('course_id');

        // Get student IDs from courses_by_student table
        $studentIds = CoursesByStudent::whereIn('course_id', $courseIds)
            ->distinct()
            ->pluck('student_id');

        // Get student details
        $students = Student::whereIn('id', $studentIds)
            ->with(['studentDetails', 'guardian'])
            ->get();

        return response()->json([
            'success' => true,
            'data' => $students
        ]);
    }

    public function update(Request $request, $id)
    {
        $student = Student::find($id);
        if (!$student) {
            return response()->json([
                'success' => false,
                'message' => 'Student not found'
            ], 404);
        }

        $studentData = $request->input('student');
        if (isset($studentData['password'])) {
            $studentData['password'] = Hash::make($studentData['password']);
        }

        $student->update($studentData);

        // Update student details if provided
        if ($request->has('student_details')) {
            foreach ($request->input('student_details') as $detail) {
                StudentDetail::updateOrCreate(
                    ['student_id' => $student->id, 'id' => $detail['id'] ?? null],
                    [
                        'institution' => $detail['institution'],
                        'degree' => $detail['degree'],
                        'field_of_study' => $detail['field_of_study'] ?? null,
                        'start_date' => $detail['start_date'],
                        'end_date' => $detail['is_current'] ? null : ($detail['end_date'] ?? null),
                        'is_current' => $detail['is_current'] ?? false,
                        'description' => $detail['description'] ?? null,
                    ]
                );
            }
        }

        // Update guardian if provided
        if ($request->has('guardian')) {
            $guardianData = $request->input('guardian');
            Guardian::updateOrCreate(
                ['student_id' => $student->id],
                $guardianData
            );
        }

        return response()->json([
            'success' => true,
            'message' => 'Student updated successfully',
            'data' => $student->fresh(['studentDetails', 'guardian'])
        ]);
    }

    public function destroy($id)
    {
        $student = Student::find($id);
        if (!$student) {
            return response()->json([
                'success' => false,
                'message' => 'Student not found'
            ], 404);
        }

        $student->delete();

        return response()->json([
            'success' => true,
            'message' => 'Student deleted successfully'
        ]);
    }

    /**
     * Register student + guardian + enrollments in ONE transaction
     */
    public function register(Request $request)
    {
        Log::info('REG: 1 entered register', [
            'ip' => $request->ip(),
            'payload_keys' => array_keys($request->all()),
        ]);

        // ─────────────────────────────────────────────────────
        // 1) VALIDATION  (⚠️ student.password REMOVED)
        // ─────────────────────────────────────────────────────
        $validator = Validator::make($request->all(), [
            'student.first_name'    => 'required|string|max:100',
            'student.last_name'     => 'required|string|max:100',
            'student.user_name'     => 'required|string|max:100|unique:students,user_name',
            'student.email'         => 'required|email|max:50|unique:students,email',
            'student.phone'         => 'required|string|max:20|unique:students,phone',
            'student.date_of_birth' => 'required|date',
            'student.gender'        => 'required|in:male,female,other',
            'student.address'       => 'nullable|string|max:255',
            'student.state'         => 'nullable|string|max:255',
            'student.city'          => 'nullable|string|max:255',
            'student.zipcode'       => 'nullable|string|max:255',
            // ❌ student.password is NO LONGER accepted from client

            'guardian' => 'sometimes|array',
            'guardian.first_name'   => 'required_with:guardian|string|max:100',
            'guardian.last_name'    => 'required_with:guardian|string|max:100',
            'guardian.email'        => 'required_with:guardian|email|max:50',
            'guardian.phone'        => 'required_with:guardian|string|max:20',
            'guardian.relationship' => 'required_with:guardian|string|max:100',

            // ✅ enrollments
            'enrollments'             => 'required|array|min:1',
            'enrollments.*.course_id' => 'required|integer|exists:courses,id',
            'enrollments.*.batch_id'  => 'required|integer|exists:batches,id',
        ]);

        if ($validator->fails()) {
            $errors = $validator->errors()->toArray();
            $formattedErrors = [];
            foreach ($errors as $field => $messages) {
                $fieldName = str_replace(['.', '_'], [' > ', ' '], $field);
                $formattedErrors[] = $fieldName . ': ' . implode(', ', $messages);
            }

            Log::warning('REG: validation failed', $errors);

            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $formattedErrors,
                'error_details' => $errors,
            ], 422);
        }

        // ─────────────────────────────────────────────────────
        // 2) AGE + GUARDIAN CHECK
        // ─────────────────────────────────────────────────────
        $dateOfBirth = $request->input('student.date_of_birth');
        $age = \Carbon\Carbon::parse($dateOfBirth)->age;

        if ($age < 18 && !$request->filled('guardian')) {
            return response()->json([
                'success' => false,
                'message' => 'Guardian information is required for students under 18 years old',
                'errors' => ['Guardian information is required for students under 18 years old'],
            ], 422);
        }

        // ─────────────────────────────────────────────────────
        // 3) BATCH VALIDATION — per enrollment
        // ─────────────────────────────────────────────────────
        $enrollments = $request->input('enrollments', []);
        $seenCourses = [];

        foreach ($enrollments as $index => $en) {
            if (in_array($en['course_id'], $seenCourses)) {
                return response()->json([
                    'success' => false,
                    'message' => "Duplicate course_id {$en['course_id']} in enrollments.",
                ], 422);
            }
            $seenCourses[] = $en['course_id'];

            $batch = Batch::find($en['batch_id']);
            if (!$batch) {
                return response()->json([
                    'success' => false,
                    'message' => "Batch {$en['batch_id']} not found.",
                ], 422);
            }
            if ((int) $batch->course_id !== (int) $en['course_id']) {
                return response()->json([
                    'success' => false,
                    'message' => "Batch {$batch->id} does not belong to course {$en['course_id']}.",
                ], 422);
            }
            if ($batch->students !== null) {
                $count = CoursesByStudent::where('batch_id', $batch->id)
                    ->whereIn('status', ['enrolled', 'pending_payment'])
                    ->count();
                if ($count >= $batch->students) {
                    return response()->json([
                        'success' => false,
                        'message' => "Batch '{$batch->name}' is full. Please choose another.",
                    ], 422);
                }
            }
        }

        // ─────────────────────────────────────────────────────
        // 4) CREATE STUDENT + GUARDIAN + ENROLLMENTS (transaction)
        // ─────────────────────────────────────────────────────
        try {
            DB::beginTransaction();

            // 4a. ✅ Generate one-time password for student
            $studentOtp = $this->generateOneTimePassword();

            // 4b. Student (with OTP hashed)
            $studentData = $request->input('student');
            $studentData['password']    = Hash::make($studentOtp);
            $studentData['student_uid'] = 'STD' . uniqid();
            $studentData['status']      = 0;

            $student = Student::create($studentData);
            Log::info('REG: student created', ['id' => $student->id]);

            // 4c. Guardian (if minor)
            $guardian = null;
            $guardianPassword = null;

            if ($age < 18 && $request->filled('guardian')) {
                $guardianData  = $request->input('guardian');
                $guardianEmail = $guardianData['email'];

                $guardian = Guardian::where('email', $guardianEmail)->first();

                if (!$guardian) {
                    $guardianPassword = $this->generateGuardianPassword();
                    $guardianData['password'] = Hash::make($guardianPassword);
                    $guardian = Guardian::create($guardianData);
                    Log::info('REG: guardian created', ['id' => $guardian->id]);
                } else {
                    Log::info('REG: guardian linked (existing)', ['id' => $guardian->id]);
                }

                StudentsByGuardian::firstOrCreate([
                    'student_id'  => $student->id,
                    'guardian_id' => $guardian->id,
                ]);
            }

            // 4d. ✅ ENROLLMENTS — pending_payment status
            foreach ($enrollments as $en) {
                CoursesByStudent::create([
                    'student_id'  => $student->id,
                    'course_id'   => $en['course_id'],
                    'batch_id'    => $en['batch_id'],
                    'order_id'    => null,
                    'enrolled_at' => null,
                    'status'      => 'pending_payment',
                ]);
            }
            Log::info('REG: enrollments created', ['count' => count($enrollments)]);

            DB::commit();
            Log::info('REG: transaction committed');

        } catch (\Exception $e) {
            DB::rollBack();
            Log::error('REG: exception', [
                'msg'  => $e->getMessage(),
                'file' => $e->getFile(),
                'line' => $e->getLine(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Registration failed: ' . $e->getMessage(),
                'errors'  => [$e->getMessage()],
            ], 500);
        }

        // ─────────────────────────────────────────────────────
        // 5) EMAILS — after response (non-blocking)
        //    ✅ studentOtp is passed to the job
        // ─────────────────────────────────────────────────────
        SendRegistrationEmails::dispatchAfterResponse(
            $student,
            $guardian,
            $guardianPassword,
            $studentOtp
        );

        // ─────────────────────────────────────────────────────
        // 6) TOKEN + RESPONSE
        // ─────────────────────────────────────────────────────
        $token = $student->createToken('student-auth-token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Student registered successfully. A one-time password has been emailed to you.',
            'data' => [
                'student'     => $student,
                'guardian'    => $guardian,
                'enrollments' => count($enrollments),
                'token'       => $token,
            ],
        ], 201);
    }

    /**
     * Generate a strong one-time password for student login.
     * Format: Dbitz@XXXXXX (6 random alphanumeric chars)
     */
    private function generateOneTimePassword(): string
    {
        $alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
        $code = '';
        for ($i = 0; $i < 6; $i++) {
            $code .= $alphabet[random_int(0, strlen($alphabet) - 1)];
        }
        return 'Dbitz@' . $code;
    }

    /**
     * Generate a strong one-time password for guardian login.
     * Format: Guard@XXXXXX
     */
    private function generateGuardianPassword(): string
    {
        $alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
        $code = '';
        for ($i = 0; $i < 6; $i++) {
            $code .= $alphabet[random_int(0, strlen($alphabet) - 1)];
        }
        return 'Guard@' . $code;
    }

    /**
     * Dispatch emails after response is sent (prevents timeout)
     */
    private function dispatchEmailsAfterResponse($student, $guardian = null, $guardianPassword = null)
    {
        try {
            // Send admin email
            Mail::to('enrollments@dotbitz.com')->send(
                new StudentEnrollmentToAdminMail($student)
            );

            // Send student email
            Mail::to($student->email)->send(
                new StudentEnrollmentMail($student)
            );

            // Send guardian email if exists
            if ($guardian && $guardianPassword) {
                Mail::to($guardian->email)->send(
                    new StudentEnrollmentToGuardianMail($student, $guardian, $guardianPassword)
                );
            }
        } catch (\Exception $e) {
            // Log email error but don't fail registration
            Log::error('Failed to send registration emails: ' . $e->getMessage());
        }
    }

    // Check if email exists
    public function checkEmailExists($email)
    {
        $exists = Student::where('email', $email)->exists();

        return response()->json([
            'exists' => $exists
        ]);
    }

    // Check if username exists
    public function checkUsernameExists($username)
    {
        $exists = Student::where('user_name', $username)->exists();

        return response()->json([
            'exists' => $exists
        ]);
    }

    // Get student details
    public function show($id)
    {
        $student = Student::with(['studentDetails', 'guardian'])->find($id);

        if (!$student) {
            return response()->json([
                'success' => false,
                'message' => 'Student not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $student
        ]);
    }

    // Get student's student details
    public function getStudentDetails($studentId)
    {
        $studentDetails = StudentDetail::where('student_id', $studentId)->get();

        return response()->json([
            'success' => true,
            'data' => $studentDetails
        ]);
    }

    // Get student's guardian
    public function getGuardian($studentId)
    {
        $guardian = Guardian::where('student_id', $studentId)->first();

        if (!$guardian) {
            return response()->json([
                'success' => false,
                'message' => 'Guardian not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $guardian
        ]);
    }

    public function profile(Request $request)
    {
        $student = $request->user(); // logged-in student

        return response()->json([
            'id' => $student->id,
            'student_uid' => $student->student_uid,
            'first_name' => $student->first_name,
            'last_name' => $student->last_name,
            'user_name' => $student->user_name,
            'email' => $student->email,
            'phone' => $student->phone,
            'date_of_birth' => $student->date_of_birth,
            'gender' => $student->gender,
            'city' => $student->city,
            'state' => $student->state,
        ]);
    }

    public function updateProfile(Request $request)
    {
        $student = $request->user(); // Get authenticated student

        // Validation
        $validated = $request->validate([
            'first_name' => 'required|string|max:255',
            'last_name' => 'required|string|max:255',
            'user_name' => 'required|string|max:255|unique:students,user_name,' . $student->id,
            'email' => 'required|email|unique:students,email,' . $student->id,
            'phone' => 'nullable|string|max:20',
            'date_of_birth' => 'nullable|date',
            'gender' => 'nullable|in:male,female,other',
            'city' => 'nullable|string|max:255',
            'state' => 'nullable|string|max:255',
        ]);

        // Update student
        $student->update($validated);

        return response()->json([
            'message' => 'Profile updated successfully',
            'data' => $student
        ], 200);
    }
}

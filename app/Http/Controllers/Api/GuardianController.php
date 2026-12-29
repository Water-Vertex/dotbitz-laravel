<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Assessment;
use App\Models\AssessmentAttempt;
use App\Models\AssessmentQuery;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Guardian;
use App\Models\Student;
use App\Models\AssignAssessment;
use App\Models\CoursesByStudent;
use Illuminate\Support\Facades\DB;

class GuardianController extends Controller
{
    /**
     * Return the authenticated guardian's profile.
     */
    public function index()
    {
        // Get the currently logged-in guardian
        $guardian = Auth::guard('guardian')->user();

        if (!$guardian) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 401);
        }

        // Return important fields only
        return response()->json([
            'id' => $guardian->id,
            'first_name' => $guardian->first_name,
            'last_name' => $guardian->last_name,
            'email' => $guardian->email,
            'phone' => $guardian->phone,
            'gender' => $guardian->gender,
            'address' => $guardian->address,
            'city' => $guardian->city,
            'state' => $guardian->state,
            'zipcode' => $guardian->zipcode,
            'status' => $guardian->status,
             'relationship' => $guardian->relationship,
        ]);
    }

     public function Adminindex()
    {
        // Get the currently logged-in guardian
        $guardians = Guardian::all();

        if (!$guardians || $guardians->isEmpty()) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 401);
        }

        // Return important fields only
        return response()->json([
            'data' => $guardians
        ]);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
public function update(Request $request)
    {
        // 1. Get the user
        $user = Auth::guard('guardian')->user();

        if (!$user) {
            return response()->json(['message' => 'Unauthorized'], 401);
        }
        $guardian = Guardian::find($user->id);

        if (!$guardian) {
            return response()->json(['message' => 'Guardian record not found'], 404);
        }
        $validatedData = $request->validate([
            'first_name' => 'nullable|string|max:100',
            'last_name'  => 'nullable|string|max:100',
            'email'      => 'nullable|email|unique:guardians,email,' . $guardian->id,
            'phone'      => 'nullable|string|max:20',
            'gender'     => 'nullable|in:male,female,other',
            'address'    => 'nullable|string|max:255',
            'city'       => 'nullable|string|max:255',
            'state'      => 'nullable|string|max:255',
            'zipcode'    => 'nullable|string|max:255',
        ]);
        $guardian->update($validatedData);

        return response()->json([
            'message' => 'Profile updated successfully',
            'data' => $guardian
        ]);
    }


    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }

 public function getGuardianStudents()
{
    // 1. Logged-in guardian ka data lein
    $guardian = Auth::user();

    if (!$guardian) {
        return response()->json(['message' => 'Unauthorized'], 401);
    }

    // Get students from students_by_guardian table
    $students = DB::table('students')
        ->join('students_by_guardians', 'students.id', '=', 'students_by_guardians.student_id')
        ->where('students_by_guardians.guardian_id', $guardian->id)
        ->select('students.*')
        ->get();

    return response()->json([
        'guardian' => [
            'id'           => $guardian->id,
            'first_name'   => $guardian->first_name,
            'last_name'    => $guardian->last_name,
            'email'        => $guardian->email,
            'phone'        => $guardian->phone,
        ],
        'students' => $students
    ]);
}
public function getCheckoutGuardianStudents($courseId)
{
    // 1. Logged-in guardian ka data lein
    $guardian = Auth::user();

    if (!$guardian) {
        return response()->json(['message' => 'Unauthorized'], 401);
    }

    // Get students from students_by_guardian table
    $students = DB::table('students')
        ->join('students_by_guardians', 'students.id', '=', 'students_by_guardians.student_id')
        ->where('students_by_guardians.guardian_id', $guardian->id)
        ->select('students.*')
        ->get();

    // Check eligibility for each student
    $studentsWithEligibility = $students->map(function ($student) use ($courseId) {
        $eligibility = $this->checkStudentEligibility($student->id, $courseId);

        return [
            'id' => $student->id,
            'student_uid' => $student->student_uid,
            'first_name' => $student->first_name,
            'last_name' => $student->last_name,
            'email' => $student->email,
            'phone' => $student->phone,
            'date_of_birth' => $student->date_of_birth,
            'gender' => $student->gender,
            'address' => $student->address,
            'state' => $student->state,
            'city' => $student->city,
            'zipcode' => $student->zipcode,
            'eligibility' => $eligibility
        ];
    });

    return response()->json([
        'guardian' => [
            'id' => $guardian->id,
            'first_name' => $guardian->first_name,
            'last_name' => $guardian->last_name,
            'email' => $guardian->email,
            'phone' => $guardian->phone,
        ],
        'students' => $studentsWithEligibility
    ]);
}

private function checkStudentEligibility($studentId, $courseId)
{
    // Check if already enrolled
    $alreadyEnrolled = CoursesByStudent::where('student_id', $studentId)
        ->where('course_id', $courseId)
        ->exists();

    if ($alreadyEnrolled) {
        return [
            'already_enrolled' => true,
            'assessment_completed' => false,
            'assessment_exempted' => false,
            'is_eligible' => false,
            'can_enroll' => false,
            'requires_assessment' => false,
            'message' => 'Already enrolled in this course'
        ];
    }

    $student = Student::find($studentId);

    // Check for assessment query
    $query = AssessmentQuery::where('email', $student->email)
        ->where('course_id', $courseId)
        ->first();

    if (!$query) {
        return [
            'already_enrolled' => false,
            'assessment_completed' => false,
            'assessment_exempted' => false,
            'is_eligible' => true,
            'can_enroll' => true,
            'requires_assessment' => false,
            'message' => 'Eligible to enroll'
        ];
    }

    // Check assessment completion
    $assessmentIds = Assessment::where('course_id', $courseId)->pluck('id');
    $assignedAssessmentIds = AssignAssessment::whereIn('assessment_id', $assessmentIds)
        ->where('appointment_id', $query->id)
        ->pluck('id');

    $assessmentCompleted = AssessmentAttempt::where('student_id', $studentId)
        ->where('status', 'completed')
        ->whereIn('assign_assessment_id', $assignedAssessmentIds)
        ->exists();

    if ($assessmentCompleted) {
        return [
            'already_enrolled' => false,
            'assessment_completed' => true,
            'assessment_exempted' => true,
            'is_eligible' => true,
            'can_enroll' => true,
            'requires_assessment' => false,
            'message' => 'Assessment completed - Eligible to enroll'
        ];
    }

    return [
        'already_enrolled' => false,
        'assessment_completed' => false,
        'assessment_exempted' => false,
        'is_eligible' => false,
        'can_enroll' => false,
        'requires_assessment' => true,
        'message' => 'Assessment required before enrollment'
    ];
}




}

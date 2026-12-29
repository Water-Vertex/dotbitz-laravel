<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Student;
use App\Models\QuizAttempt;
use App\Models\AssignmentAttempt;
use App\Models\Assignment;
use App\Models\Course;
use App\Models\Batch;
use App\Models\CourseInstructor;
use App\Models\Instructor;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class GradeController extends Controller
{
    // Admin — saare courses
    public function adminCourses()
    {
        $courses = Course::select('id', 'course_name', 'thumbnail_image')
            ->orderBy('course_name')
            ->get();

        return response()->json(['success' => true, 'data' => $courses]);
    }

    // Instructor — assigned courses
    public function instructorCourses()
    {
        $user = Auth::user();

        // Try to find instructor by user ID first, then by email
        $instructor = Instructor::where('user_id', $user->id)->first();

        if (!$instructor) {
            $instructor = Instructor::where('email', $user->email)->first();
        }

        if (!$instructor) {
            return response()->json([
                'success' => false,
                'message' => 'Instructor not found.'
            ], 404);
        }

        $courseIds = CourseInstructor::where('instructor_id', $instructor->id)
            ->pluck('course_id');

        $courses = Course::whereIn('id', $courseIds)
            ->select('id', 'course_name', 'thumbnail_image')
            ->orderBy('course_name')
            ->get();

        return response()->json(['success' => true, 'data' => $courses]);
    }

    // Guardian — students under guardian with grades
    public function guardianStudents(Request $request)
    {
        $guardian = Auth::guard('sanctum')->user();

        if (!$guardian) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized'
            ], 401);
        }

        // Get all students linked to this guardian
        $students = DB::table('students')
            ->join('students_by_guardian', 'students.id', '=', 'students_by_guardian.student_id')
            ->where('students_by_guardian.guardian_id', $guardian->id)
            ->select('students.*')
            ->get();

        return response()->json([
            'success' => true,
            'guardian' => [
                'id' => $guardian->id,
                'first_name' => $guardian->first_name,
                'last_name' => $guardian->last_name,
                'email' => $guardian->email,
                'phone' => $guardian->phone,
            ],
            'students' => $students->map(function ($student) {
                return [
                    'id' => $student->id,
                    'first_name' => $student->first_name,
                    'last_name' => $student->last_name,
                    'email' => $student->email,
                    'phone' => $student->phone,
                    'student_uid' => $student->student_uid,
                    'date_of_birth' => $student->date_of_birth,
                    'gender' => $student->gender,
                    'city' => $student->city,
                    'state' => $student->state,
                    'status' => $student->status,
                ];
            })
        ]);
    }

    // Guardian — courses for a specific student
    public function guardianStudentCourses($studentId)
    {
        $guardian = Auth::guard('sanctum')->user();

        if (!$guardian) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized'
            ], 401);
        }

        // Verify this student belongs to the guardian
        $isLinked = DB::table('students_by_guardian')
            ->where('guardian_id', $guardian->id)
            ->where('student_id', $studentId)
            ->exists();

        if (!$isLinked) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized - This student is not linked to your account'
            ], 403);
        }

        // Get enrolled courses for the student
        $courses = DB::table('courses_by_student')
            ->join('courses', 'courses_by_student.course_id', '=', 'courses.id')
            ->where('courses_by_student.student_id', $studentId)
            ->select('courses.id', 'courses.course_name', 'courses.thumbnail_image')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $courses
        ]);
    }

    // Guardian — grade detail for a specific student and course
    public function guardianStudentGradeDetail($studentId, $courseId)
    {
        $guardian = Auth::guard('sanctum')->user();

        if (!$guardian) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized'
            ], 401);
        }

        // Verify this student belongs to the guardian
        $isLinked = DB::table('students_by_guardian')
            ->where('guardian_id', $guardian->id)
            ->where('student_id', $studentId)
            ->exists();

        if (!$isLinked) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized - This student is not linked to your account'
            ], 403);
        }

        return $this->getStudentGradeDetail($courseId, $studentId);
    }

    // Batches by course
    public function batchesByCourse($courseId)
    {
        $batches = Batch::where('course_id', $courseId)
            ->select('id', 'name')
            ->get();

        return response()->json(['success' => true, 'data' => $batches]);
    }

    // Students of batch with grade summary
    public function batchStudents($courseId, $batchId)
    {
        try {
            $enrolledIds = DB::table('courses_by_student')
                ->where('course_id', $courseId)
                ->where('batch_id', $batchId)
                ->pluck('student_id');

            $students = Student::whereIn('id', $enrolledIds)
                ->select('id', 'first_name', 'last_name', 'email', 'student_uid', 'phone')
                ->get()
                ->map(function($student) use ($courseId) {
                    return $this->getStudentGradeSummary($student, $courseId);
                });

            return response()->json(['success' => true, 'data' => $students]);

        } catch (\Exception $e) {
            Log::error('Error in batchStudents: ' . $e->getMessage(), [
                'course_id' => $courseId,
                'batch_id' => $batchId,
                'trace' => $e->getTraceAsString()
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Error loading students: ' . $e->getMessage(),
                'data' => []
            ], 500);
        }
    }

    // Student detail — full grade breakdown
    public function studentDetail($courseId, $studentId)
    {
        return $this->getStudentGradeDetail($courseId, $studentId);
    }

    // ============================================
    // Private Helper Methods
    // ============================================

    /**
     * Get student grade summary for a course
     */
    private function getStudentGradeSummary($student, $courseId)
    {
        // Quiz summary
        $quizAttempts = QuizAttempt::where('student_id', $student->id)
            ->where('is_checked', true)
            ->whereHas('quiz', fn($q) => $q->where('course_id', $courseId))
            ->whereIn('status', ['completed', 'time_up', 'expired'])
            ->with('quiz')
            ->get();

        $quizTotal = $quizAttempts->sum(fn($a) => (float)($a->quiz->marks ?? 0));
        $quizObtained = $quizAttempts->sum(fn($a) => (float)($a->obtained_marks ?? 0));
        $quizPercent = $quizTotal > 0 ? round(($quizObtained / $quizTotal) * 100) : null;

        // Assignment summary
        $assignmentIds = Assignment::where('course_id', $courseId)->pluck('id');
        $assignAttempts = AssignmentAttempt::where('student_id', $student->id)
            ->whereIn('assignment_id', $assignmentIds)
            ->whereNotNull('marks')
            ->with('assignment')
            ->get();

        $assignTotal = $assignAttempts->sum(fn($a) => (float)($a->assignment->total_marks ?? 0));
        $assignObtained = $assignAttempts->sum(fn($a) => (float)($a->marks ?? 0));
        $assignPercent = $assignTotal > 0 ? round(($assignObtained / $assignTotal) * 100) : null;

        // Overall
        $overallTotal = $quizTotal + $assignTotal;
        $overallObtained = $quizObtained + $assignObtained;
        $overallPercent = $overallTotal > 0 ? round(($overallObtained / $overallTotal) * 100) : null;

        return [
            'student_id' => $student->id,
            'student_uid' => $student->student_uid,
            'first_name' => $student->first_name,
            'last_name' => $student->last_name,
            'email' => $student->email,
            'phone' => $student->phone,
            'quiz_total' => $quizTotal,
            'quiz_obtained' => $quizObtained,
            'quiz_percent' => $quizPercent,
            'quiz_count' => $quizAttempts->count(),
            'assign_total' => $assignTotal,
            'assign_obtained' => $assignObtained,
            'assign_percent' => $assignPercent,
            'assign_count' => $assignAttempts->count(),
            'overall_total' => $overallTotal,
            'overall_obtained' => $overallObtained,
            'overall_percent' => $overallPercent,
        ];
    }

    /**
     * Get student grade detail with full breakdown
     */
    private function getStudentGradeDetail($courseId, $studentId)
    {
        $student = Student::select(
            'id',
            'first_name',
            'last_name',
            'email',
            'student_uid',
            'phone',
            'date_of_birth',
            'gender',
            'address',
            'state',
            'city',
            'zipcode',
            'status'
        )->find($studentId);

        if (!$student) {
            return response()->json([
                'success' => false,
                'message' => 'Student not found.'
            ], 404);
        }

        // Quiz details
        $quizAttempts = QuizAttempt::where('student_id', $studentId)
            ->where('is_checked', true)
            ->whereHas('quiz', fn($q) => $q->where('course_id', $courseId))
            ->whereIn('status', ['completed', 'time_up', 'expired'])
            ->with('quiz')
            ->orderBy('updated_at', 'desc')
            ->get()
            ->map(function($attempt) {
                $total = (float)($attempt->quiz->marks ?? 0);
                $obtained = (float)($attempt->obtained_marks ?? 0);
                $percent = $total > 0 ? round(($obtained / $total) * 100) : 0;
                return [
                    'quiz_name' => $attempt->quiz->name ?? '-',
                    'total_marks' => $total,
                    'obtained_marks' => $obtained,
                    'percent' => $percent,
                    'status' => $attempt->status,
                    'is_overdue' => $attempt->is_overdue,
                    'remarks' => $attempt->remarks,
                ];
            });

        // Assignment details
        $assignmentIds = Assignment::where('course_id', $courseId)->pluck('id');
        $assignAttempts = AssignmentAttempt::where('student_id', $studentId)
            ->whereIn('assignment_id', $assignmentIds)
            ->whereNotNull('marks')
            ->with('assignment')
            ->orderBy('updated_at', 'desc')
            ->get()
            ->map(function($attempt) {
                $total = (float)($attempt->assignment->total_marks ?? 0);
                $obtained = (float)($attempt->marks ?? 0);
                $percent = $total > 0 ? round(($obtained / $total) * 100) : 0;
                return [
                    'assignment_name' => $attempt->assignment->title ?? '-',
                    'total_marks' => $total,
                    'obtained_marks' => $obtained,
                    'percent' => $percent,
                    'is_late' => $attempt->is_late,
                    'remarks' => $attempt->remarks,
                    'submitted_at' => $attempt->submitted_at,
                ];
            });

        // Calculate summary
        $quizTotal = $quizAttempts->sum('total_marks');
        $quizObtained = $quizAttempts->sum('obtained_marks');
        $assignTotal = $assignAttempts->sum('total_marks');
        $assignObtained = $assignAttempts->sum('obtained_marks');
        $overallTotal = $quizTotal + $assignTotal;
        $overallObtained = $quizObtained + $assignObtained;

        return response()->json([
            'success' => true,
            'data' => [
                'student' => [
                    'id' => $student->id,
                    'first_name' => $student->first_name,
                    'last_name' => $student->last_name,
                    'email' => $student->email,
                    'phone' => $student->phone,
                    'student_uid' => $student->student_uid,
                    'date_of_birth' => $student->date_of_birth,
                    'gender' => $student->gender,
                    'address' => $student->address,
                    'city' => $student->city,
                    'state' => $student->state,
                    'zipcode' => $student->zipcode,
                ],
                'summary' => [
                    'quiz_total' => $quizTotal,
                    'quiz_obtained' => $quizObtained,
                    'quiz_percent' => $quizTotal > 0 ? round(($quizObtained / $quizTotal) * 100) : 0,
                    'quiz_count' => $quizAttempts->count(),
                    'assign_total' => $assignTotal,
                    'assign_obtained' => $assignObtained,
                    'assign_percent' => $assignTotal > 0 ? round(($assignObtained / $assignTotal) * 100) : 0,
                    'assign_count' => $assignAttempts->count(),
                    'overall_total' => $overallTotal,
                    'overall_obtained' => $overallObtained,
                    'overall_percent' => $overallTotal > 0 ? round(($overallObtained / $overallTotal) * 100) : 0,
                ],
                'quizzes' => $quizAttempts,
                'assignments' => $assignAttempts,
            ],
        ]);
    }
}

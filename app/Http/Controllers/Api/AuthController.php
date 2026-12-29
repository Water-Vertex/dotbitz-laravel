<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Guardian;
use App\Models\Instructor;
use App\Models\Student;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Mail;
use App\Mail\ResetPasswordMail;
use Illuminate\Support\Facades\Log;

class AuthController extends Controller
{
    /* ================= USER LOGIN ================= */
    public function login(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6'
        ]);

        $user = User::where('email', $request->email)->first();

        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials'
            ], 401);
        }

        $token = $user->createToken('user_token')->plainTextToken;
        $roles = $user->getRoleNames();
        $permissions = $user->getAllPermissions()->pluck('name');

        return response()->json([
            'success' => true,
            'type' => 'user',
            'user' => $user,
            'token' => $token,
            'roles' => $roles,
            'permissions' => $permissions
        ]);
    }

    /* ================= GUARDIAN LOGIN ================= */
    public function guardianLogin(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6'
        ]);

        $guardian = Guardian::where('email', $request->email)->first();

        if (!$guardian || !Hash::check($request->password, $guardian->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials'
            ], 401);
        }

        $token = $guardian->createToken('guardian_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'type' => 'guardian',
            'guardian' => $guardian,
            'token' => $token
        ]);
    }

    /* ================= STUDENT LOGIN ================= */
    public function studentLogin(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6'
        ]);

        $student = Student::where('email', $request->email)->first();

        if (!$student || !Hash::check($request->password, $student->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials'
            ], 401);
        }

        $token = $student->createToken('student_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'type' => 'student',
            'student' => $student,
            'token' => $token
        ]);
    }

    /* ================= INSTRUCTOR LOGIN ================= */
    public function instructorLogin(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6'
        ]);

        $instructor = Instructor::where('email', $request->email)->first();

        if (!$instructor || !Hash::check($request->password, $instructor->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials'
            ], 401);
        }

        $token = $instructor->createToken('instructor_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'type' => 'instructor',
            'instructor' => $instructor,
            'token' => $token
        ]);
    }

    /* ================= STUDENT FORGOT PASSWORD ================= */
    public function studentForgotPassword(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:students,email'
        ]);

        try {
            $student = Student::where('email', $request->email)->first();

            // Generate reset token
            $token = Str::random(60);

            // Store token in password_resets table
            \DB::table('student_password_resets')->updateOrInsert(
                ['email' => $request->email],
                [
                    'email' => $request->email,
                    'token' => Hash::make($token),
                    'created_at' => now()
                ]
            );

            // Send email with reset link
            $resetLink = config('app.frontend_url') . '/student/reset-password?token=' . $token . '&email=' . $request->email;

            Mail::send('emails.student-reset-password', ['resetLink' => $resetLink, 'student' => $student], function ($message) use ($request) {
                $message->to($request->email)
                        ->subject('Reset Your Student Password');
            });

            return response()->json([
                'success' => true,
                'message' => 'Password reset link sent to your email'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to send reset link',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= STUDENT VALIDATE TOKEN ================= */
    public function studentValidateToken(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:students,email'
        ]);

        try {
            $resetRecord = \DB::table('student_password_resets')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid token'
                ], 400);
            }

            // Check if token is expired (60 minutes)
            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('student_password_resets')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            return response()->json([
                'success' => true,
                'message' => 'Token is valid'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to validate token',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= STUDENT RESET PASSWORD ================= */
    /* ================= STUDENT RESET PASSWORD ================= */
public function studentResetPassword(Request $request)
{
    \Log::info('Student reset password called', [
        'email' => $request->email,
        'has_token' => $request->has('token'),
        'all_data' => $request->all()
    ]);

    $validator = Validator::make($request->all(), [
        'token' => 'required|string',
        'email' => 'required|email|exists:students,email',
        'password' => 'required|min:6',
        'password_confirmation' => 'required|same:password'
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    try {
        // Use the correct table name
        $resetRecord = \DB::table('student_password_resets')
            ->where('email', $request->email)
            ->first();

        if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid or expired token'
            ], 400);
        }

        // Check if token is expired (60 minutes)
        if (now()->diffInMinutes($resetRecord->created_at) > 60) {
            \DB::table('student_password_resets')->where('email', $request->email)->delete();
            return response()->json([
                'success' => false,
                'message' => 'Token has expired. Please request a new reset link.'
            ], 400);
        }

        // Update password
        $student = Student::where('email', $request->email)->first();
        $student->password = Hash::make($request->password);
        $student->save();

        // Delete the token
        \DB::table('student_password_resets')->where('email', $request->email)->delete();

        return response()->json([
            'success' => true,
            'message' => 'Password reset successfully'
        ]);

    } catch (\Exception $e) {
        \Log::error('Student reset password error: ' . $e->getMessage());
        return response()->json([
            'success' => false,
            'message' => 'Failed to reset password',
            'error' => $e->getMessage()
        ], 500);
    }
}

    /* ================= GUARDIAN FORGOT PASSWORD ================= */
    public function guardianForgotPassword(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:guardians,email'
        ]);

        try {
            $guardian = Guardian::where('email', $request->email)->first();

            $token = Str::random(60);

            \DB::table('guardian_password_resets')->updateOrInsert(
                ['email' => $request->email],
                [
                    'email' => $request->email,
                    'token' => Hash::make($token),
                    'created_at' => now()
                ]
            );

            $resetLink = config('app.frontend_url') . '/guardian/reset-password?token=' . $token . '&email=' . $request->email;

            Mail::send('emails.guardian-reset-password', ['resetLink' => $resetLink, 'guardian' => $guardian], function ($message) use ($request) {
                $message->to($request->email)
                        ->subject('Reset Your Guardian Password');
            });

            return response()->json([
                'success' => true,
                'message' => 'Password reset link sent to your email'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to send reset link',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= GUARDIAN VALIDATE TOKEN ================= */
    public function guardianValidateToken(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:guardians,email'
        ]);

        try {
            $resetRecord = \DB::table('guardian_password_resets')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid token'
                ], 400);
            }

            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('guardian_password_resets')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            return response()->json([
                'success' => true,
                'message' => 'Token is valid'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to validate token',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= GUARDIAN RESET PASSWORD ================= */
    public function guardianResetPassword(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:guardians,email',
            'password' => 'required|min:6|confirmed'
        ]);

        try {
            $resetRecord = \DB::table('guardian_password_resets')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid or expired token'
                ], 400);
            }

            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('guardian_password_resets')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            $guardian = Guardian::where('email', $request->email)->first();
            $guardian->password = Hash::make($request->password);
            $guardian->save();

            \DB::table('guardian_password_resets')->where('email', $request->email)->delete();

            return response()->json([
                'success' => true,
                'message' => 'Password reset successfully'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to reset password',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= INSTRUCTOR FORGOT PASSWORD ================= */
    public function instructorForgotPassword(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:instructors,email'
        ]);

        try {
            $instructor = Instructor::where('email', $request->email)->first();

            $token = Str::random(60);

            \DB::table('instructor_password_resets')->updateOrInsert(
                ['email' => $request->email],
                [
                    'email' => $request->email,
                    'token' => Hash::make($token),
                    'created_at' => now()
                ]
            );

            $resetLink = config('app.frontend_url') . '/instructor/reset-password?token=' . $token . '&email=' . $request->email;

            Mail::send('emails.instructor-reset-password', ['resetLink' => $resetLink, 'instructor' => $instructor], function ($message) use ($request) {
                $message->to($request->email)
                        ->subject('Reset Your Instructor Password');
            });

            return response()->json([
                'success' => true,
                'message' => 'Password reset link sent to your email'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to send reset link',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= INSTRUCTOR VALIDATE TOKEN ================= */
    public function instructorValidateToken(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:instructors,email'
        ]);

        try {
            $resetRecord = \DB::table('instructor_password_resets')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid token'
                ], 400);
            }

            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('instructor_password_resets')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            return response()->json([
                'success' => true,
                'message' => 'Token is valid'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to validate token',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= INSTRUCTOR RESET PASSWORD ================= */
    public function instructorResetPassword(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:instructors,email',
            'password' => 'required|min:6|confirmed'
        ]);

        try {
            $resetRecord = \DB::table('instructor_password_resets')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid or expired token'
                ], 400);
            }

            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('instructor_password_resets')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            $instructor = Instructor::where('email', $request->email)->first();
            $instructor->password = Hash::make($request->password);
            $instructor->save();

            \DB::table('instructor_password_resets')->where('email', $request->email)->delete();

            return response()->json([
                'success' => true,
                'message' => 'Password reset successfully'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to reset password',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= ADMIN FORGOT PASSWORD ================= */
    public function adminForgotPassword(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:users,email'
        ]);

        try {
            $user = User::where('email', $request->email)->first();

            $token = Str::random(60);

            \DB::table('password_reset_tokens')->updateOrInsert(
                ['email' => $request->email],
                [
                    'email' => $request->email,
                    'token' => Hash::make($token),
                    'created_at' => now()
                ]
            );

            $resetLink = config('app.frontend_url') . '/admin/reset-password?token=' . $token . '&email=' . $request->email;

            Mail::send('emails.admin-reset-password', ['resetLink' => $resetLink, 'user' => $user], function ($message) use ($request) {
                $message->to($request->email)
                        ->subject('Reset Your Admin Password');
            });

            return response()->json([
                'success' => true,
                'message' => 'Password reset link sent to your email'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to send reset link',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= ADMIN VALIDATE TOKEN ================= */
    public function adminValidateToken(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:users,email'
        ]);

        try {
            $resetRecord = \DB::table('password_reset_tokens')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid token'
                ], 400);
            }

            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('password_reset_tokens')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            return response()->json([
                'success' => true,
                'message' => 'Token is valid'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to validate token',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= ADMIN RESET PASSWORD ================= */
    public function adminResetPassword(Request $request)
    {
        $request->validate([
            'token' => 'required|string',
            'email' => 'required|email|exists:users,email',
            'password' => 'required|min:6|confirmed'
        ]);

        try {
            $resetRecord = \DB::table('password_reset_tokens')
                ->where('email', $request->email)
                ->first();

            if (!$resetRecord || !Hash::check($request->token, $resetRecord->token)) {
                return response()->json([
                    'success' => false,
                    'message' => 'Invalid or expired token'
                ], 400);
            }

            if (now()->diffInMinutes($resetRecord->created_at) > 60) {
                \DB::table('password_reset_tokens')->where('email', $request->email)->delete();
                return response()->json([
                    'success' => false,
                    'message' => 'Token has expired. Please request a new reset link.'
                ], 400);
            }

            $user = User::where('email', $request->email)->first();
            $user->password = Hash::make($request->password);
            $user->save();

            \DB::table('password_reset_tokens')->where('email', $request->email)->delete();

            return response()->json([
                'success' => true,
                'message' => 'Password reset successfully'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to reset password',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    /* ================= ADMIN CHANGE PASSWORD (LOGGED IN) ================= */
/* ================= ADMIN CHANGE PASSWORD (LOGGED IN) ================= */
public function adminChangePassword(Request $request)
{
    Log::info('Admin change password called', [
        'user_id' => $request->user()?->id,
        'has_user' => $request->user() ? true : false,
        'headers' => $request->headers->all()
    ]);

    $validator = Validator::make($request->all(), [
        'current_password' => 'required|string',
        'new_password' => 'required|min:6',
        'confirm_password' => 'required|same:new_password'
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    try {
        $user = $request->user();



        // Check if current password matches
        if (!Hash::check($request->current_password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Current password is incorrect'
            ], 400);
        }

        // Update password
        $user->password = Hash::make($request->new_password);
        $user->save();

        return response()->json([
            'success' => true,
            'message' => 'Password changed successfully'
        ]);

    } catch (\Exception $e) {
        Log::error('Admin change password error: ' . $e->getMessage());
        return response()->json([
            'success' => false,
            'message' => 'Failed to change password',
            'error' => $e->getMessage()
        ], 500);
    }
}

/* ================= GUARDIAN CHANGE PASSWORD (LOGGED IN) ================= */
public function guardianChangePassword(Request $request)
{
    $validator = Validator::make($request->all(), [
        'current_password' => 'required|string',
        'new_password' => 'required|min:6',
        'confirm_password' => 'required|same:new_password'
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    try {
        $guardian = $request->user();

        if (!Hash::check($request->current_password, $guardian->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Current password is incorrect'
            ], 400);
        }

        $guardian->password = Hash::make($request->new_password);
        $guardian->save();

        return response()->json([
            'success' => true,
            'message' => 'Password changed successfully'
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Failed to change password',
            'error' => $e->getMessage()
        ], 500);
    }
}

/* ================= STUDENT CHANGE PASSWORD (LOGGED IN) ================= */
public function studentChangePassword(Request $request)
{
    $validator = Validator::make($request->all(), [
        'current_password' => 'required|string',
        'new_password' => 'required|min:6',
        'confirm_password' => 'required|same:new_password'
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    try {
        $student = $request->user();

        if (!Hash::check($request->current_password, $student->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Current password is incorrect'
            ], 400);
        }

        $student->password = Hash::make($request->new_password);
        $student->save();

        return response()->json([
            'success' => true,
            'message' => 'Password changed successfully'
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Failed to change password',
            'error' => $e->getMessage()
        ], 500);
    }
}

/* ================= INSTRUCTOR CHANGE PASSWORD (LOGGED IN) ================= */
public function instructorChangePassword(Request $request)
{
    $validator = Validator::make($request->all(), [
        'current_password' => 'required|string',
        'new_password' => 'required|min:6',
        'confirm_password' => 'required|same:new_password'
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    try {
        $instructor = $request->user();

        if (!Hash::check($request->current_password, $instructor->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Current password is incorrect'
            ], 400);
        }

        $instructor->password = Hash::make($request->new_password);
        $instructor->save();

        return response()->json([
            'success' => true,
            'message' => 'Password changed successfully'
        ]);

    } catch (\Exception $e) {
        return response()->json([
            'success' => false,
            'message' => 'Failed to change password',
            'error' => $e->getMessage()
        ], 500);
    }
}

    /* ================= LOGOUT (FOR ANY TYPE) ================= */
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'success' => true,
            'message' => 'Logged out successfully'
        ]);
    }
}

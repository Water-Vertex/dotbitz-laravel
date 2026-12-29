<?php

// app/Jobs/SendRegistrationEmails.php
namespace App\Jobs;

use App\Mail\StudentEnrollmentMail;
use App\Mail\StudentEnrollmentToAdminMail;
use App\Mail\StudentEnrollmentToGuardianMail;
use Illuminate\Bus\Queueable;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;

class SendRegistrationEmails
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public function __construct(
        public $student,
        public $guardian = null,
        public $guardianPassword = null,
        public $studentOtp = null   // ✅ NEW — one-time password for student
    ) {}

    public function handle(): void
    {
        try {
            Mail::to('enrollments@dotbitz.com')
                ->send(new StudentEnrollmentToAdminMail($this->student));

            // ✅ Pass OTP to student mail
            Mail::to($this->student->email)
                ->send(new StudentEnrollmentMail($this->student, $this->studentOtp));

            if ($this->guardian && $this->guardianPassword) {
                Mail::to($this->guardian->email)->send(
                    new StudentEnrollmentToGuardianMail(
                        $this->student,
                        $this->guardian,
                        $this->guardianPassword
                    )
                );
            }
        } catch (\Throwable $e) {
            Log::error('Registration emails failed: ' . $e->getMessage());
        }
    }
}

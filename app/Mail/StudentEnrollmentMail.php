<?php

namespace App\Mail;

use App\Models\Student;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class StudentEnrollmentMail extends Mailable
{
    use Queueable, SerializesModels;

    public $student;
    public $otp;   // ✅ NEW — one-time password

    /**
     * @param Student $student
     * @param string|null $otp  Plain-text one-time password (sent to user's email)
     */
    public function __construct(Student $student, ?string $otp = null)
    {
        $this->student = $student;
        $this->otp     = $otp;
    }

    public function build()
    {
        return $this->subject('Welcome to DotBitz — Your Login Details')
                    ->view('emails.student-enrollment');
    }
}

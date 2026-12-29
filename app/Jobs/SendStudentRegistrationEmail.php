<?php

namespace App\Jobs;

use App\Mail\StudentEnrollmentMail;
use App\Models\Student;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Mail;

class SendStudentRegistrationEmail implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    protected $student;
    public $timeout = 60; // 60 seconds
    public $tries = 3; // Retry 3 times

    public function __construct(Student $student)
    {
        $this->student = $student;
    }

    public function handle()
    {
        Mail::to($this->student->email)->send(
            new StudentEnrollmentMail($this->student)
        );
    }
}

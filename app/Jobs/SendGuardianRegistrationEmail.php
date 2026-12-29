<?php

namespace App\Jobs;

use App\Mail\StudentEnrollmentToGuardianMail;
use App\Models\Guardian;
use App\Models\Student;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Mail;

class SendGuardianRegistrationEmail implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    protected $student;
    protected $guardian;
    protected $password;

    public function __construct(Student $student, Guardian $guardian, string $password)
    {
        $this->student = $student;
        $this->guardian = $guardian;
        $this->password = $password;
    }

    public function handle()
    {
        Mail::to($this->guardian->email)->send(
            new StudentEnrollmentToGuardianMail($this->student, $this->guardian, $this->password)
        );
    }
}

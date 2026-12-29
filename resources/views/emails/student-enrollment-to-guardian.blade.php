<!-- student-enrollment-guardian.html - Plain Version -->
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Guardian Enrollment Confirmation</title>
</head>
<body style="font-family: Arial, sans-serif;">

    <h2 style="color: #073a89;">DotBitz - Guardian Enrollment Confirmation</h2>

    <p>Hello <strong>{{ $guardian->first_name }} {{ $guardian->last_name }}</strong>,</p>

    <p>Your ward <strong>{{ $student->first_name }} {{ $student->last_name }}</strong> has been successfully enrolled in DotBitz.</p>

    <hr>

    <h3>Student Details</h3>
    <p><strong>Student ID:</strong> {{ $student->student_uid }}</p>
    <p><strong>Full Name:</strong> {{ $student->first_name }} {{ $student->last_name }}</p>
    <p><strong>Email:</strong> {{ $student->email }}</p>
    <p><strong>Username:</strong> {{ $student->user_name }}</p>
    <p><strong>Enrollment Date:</strong> {{ date('F d, Y') }}</p>
    <p><strong>Status:</strong> Active</p>

    <hr>

    <h3>Guardian Details</h3>
    <p><strong>Guardian Name:</strong> {{ $guardian->first_name }} {{ $guardian->last_name }}</p>
    <p><strong>Guardian Email:</strong> {{ $guardian->email }}</p>
    <p><strong>Guardian Password:</strong> {{ $pwd }}</p>
    <p><strong>Status:</strong> Active</p>

    <hr>

    <p>
        <a href="https://portal.dotbitz.con/guardian/login" style="background: #073a89; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px;">
            Login to Guardian Portal
        </a>
    </p>
    <p style="font-size: 12px; color: #888;">Use your registered email and password to log in</p>

    <hr>

    <p><strong>Need Help?</strong></p>
    <p>Email: <a href="mailto:info@dotbitz.com">info@dotbitz.com</a></p>
    <p>Phone: +1 (380) 257-7761</p>

    <hr>

    <p style="font-size: 12px; color: #999;">
        &copy; {{ date('Y') }} DotBitz. All rights reserved.<br>
        Dublin, OH 43016
    </p>

    <p style="font-size: 11px; color: #bbb;">
        This is an automated confirmation. Please do not reply to this email.
    </p>

</body>
</html>

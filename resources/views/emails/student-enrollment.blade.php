<!-- student-enrollment-student.html -->
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Enrollment Confirmation - DotBitz</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            line-height: 1.5;
            color: #333;
            background: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 550px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 8px;
            padding: 30px;
            border: 1px solid #e0e0e0;
        }
        .header {
            text-align: center;
            padding-bottom: 20px;
            border-bottom: 2px solid #073a89;
        }
        .header h1 {
            color: #073a89;
            margin: 0;
            font-size: 24px;
        }
        .header p {
            color: #666;
            margin: 5px 0 0;
            font-size: 14px;
        }
        .content {
            padding: 20px 0;
        }
        .greeting {
            font-size: 16px;
            margin-bottom: 15px;
        }
        .greeting strong {
            color: #073a89;
        }
        .details-table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }
        .details-table td {
            padding: 8px 0;
            border-bottom: 1px solid #eee;
            font-size: 14px;
        }
        .details-table td:first-child {
            color: #666;
            width: 40%;
        }
        .details-table td:last-child {
            font-weight: 600;
            color: #073a89;
        }
        .badge {
            display: inline-block;
            background: #10b981;
            color: white;
            padding: 4px 12px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        .divider {
            border-top: 1px solid #eee;
            margin: 20px 0;
        }
        .footer {
            text-align: center;
            font-size: 12px;
            color: #999;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }
        .footer a {
            color: #073a89;
            text-decoration: none;
        }
        .footer p {
            margin: 5px 0;
        }
        .contact {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 6px;
            margin: 15px 0;
            font-size: 13px;
        }
        .contact strong {
            color: #073a89;
        }
        .btn {
            display: inline-block;
            background: #073a89;
            color: white;
            padding: 10px 25px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin: 10px 0;
        }
        .btn:hover {
            background: #052b63;
        }
        .text-center {
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>DotBitz</h1>
            <p>Enrollment Confirmation</p>
        </div>

        <!-- Content -->
        <div class="content">
            <!-- Greeting -->
            <div class="greeting">
                Hello <strong>{{ $student->first_name }} {{ $student->last_name }}</strong>,
            </div>
            <p style="font-size: 14px; color: #555;">
                Your enrollment has been confirmed. Welcome to DotBitz!
            </p>

            <!-- Enrollment Details -->
            <table class="details-table">
                <tr>
                    <td>Student ID</td>
                    <td>{{ $student->student_uid }}</td>
                </tr>
                <tr>
                    <td>Full Name</td>
                    <td>{{ $student->first_name }} {{ $student->last_name }}</td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td>{{ $student->email }}</td>
                </tr>
                <tr>
                    <td>Username</td>
                    <td>{{ $student->user_name }}</td>
                </tr>
                <tr>
                    <td>Enrollment Date</td>
                    <td>{{ date('F d, Y') }}</td>
                </tr>
                <tr>
                    <td>Status</td>
                    <td><span class="badge">Active</span></td>
                </tr>
            </table>

            {{-- ✅ One-time password block --}}
                @if(!empty($otp))
                <table width="100%" cellpadding="0" cellspacing="0" style="margin:24px 0;">
                <tr>
                    <td style="background:#fff7ed; border:2px dashed #FF6500; border-radius:12px; padding:20px; text-align:center;">
                    <p style="margin:0 0 6px; font-size:12px; color:#FF6500; font-weight:700; letter-spacing:1.5px; text-transform:uppercase;">
                        One-Time Password
                    </p>
                    <p style="margin:0; font-size:24px; font-weight:900; color:#073a89; letter-spacing:3px; font-family:'Courier New', monospace;">
                        {{ $otp }}
                    </p>
                    </td>
                </tr>
                </table>

                <p style="margin:0 0 16px; color:#666; font-size:13px; line-height:1.6;">
                ⚠️ For security reasons, please change this password immediately after your first login.
                </p>
                @endif

            <!-- Login Button -->
            <div class="text-center">
                <a href="{{ url('/student/login') }}" class="btn">Login to Dashboard</a>
            </div>

            <!-- Contact Info -->
            <div class="contact">
                <strong>Need Help?</strong>
                <p style="margin: 5px 0 0; color: #555;">
                    Email: <a href="mailto:info@dotbitz.com" style="color: #073a89;">info@dotbitz.com</a><br>
                    Phone: +1 (380) 257-7761
                </p>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p><strong>DotBitz</strong></p>
            <p>Dublin, OH 43016</p>
            <p>
                <a href="https://portal.dotbitz.con/student/login">Website</a> &bull;
                <a href="mailto:info@dotbitz.com">Contact</a>
            </p>
            <p>&copy; {{ date('Y') }} DotBitz. All rights reserved.</p>
            <p style="font-size: 11px; color: #bbb; margin-top: 10px;">
                This is an automated confirmation. Please do not reply to this email.
            </p>
        </div>
    </div>
</body>
</html>

<!-- student-enrollment-admin.html -->
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>New Student Enrollment - Admin</title>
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
        .badge {
            display: inline-block;
            background: #10b981;
            color: white;
            padding: 4px 12px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge-new {
            background: #f59e0b;
        }
        .content {
            padding: 20px 0;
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
            width: 35%;
        }
        .details-table td:last-child {
            font-weight: 600;
            color: #073a89;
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
        .btn {
            display: inline-block;
            background: #073a89;
            color: white;
            padding: 10px 25px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin: 10px 5px;
        }
        .btn-secondary {
            background: #6c757d;
        }
        .btn:hover {
            opacity: 0.9;
        }
        .text-center {
            text-align: center;
        }
        .timestamp {
            font-size: 12px;
            color: #999;
            margin-top: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>DotBitz</h1>
            <p>New Student Enrollment</p>
            <span class="badge badge-new">New Registration</span>
        </div>

        <!-- Content -->
        <div class="content">
            <p style="font-size: 14px; color: #555;">
                A new student has successfully enrolled on the platform.
            </p>

            <!-- Student Details -->
            <h3 style="color: #073a89; font-size: 14px; margin: 20px 0 10px;">Student Details</h3>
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
                    <td>Username</td>
                    <td>{{ $student->user_name }}</td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td>{{ $student->email }}</td>
                </tr>
                <tr>
                    <td>Phone</td>
                    <td>{{ $student->phone }}</td>
                </tr>
                <tr>
                    <td>Date of Birth</td>
                    <td>{{ $student->date_of_birth }}</td>
                </tr>
                <tr>
                    <td>Gender</td>
                    <td>{{ ucfirst($student->gender) }}</td>
                </tr>
                <tr>
                    <td>Address</td>
                    <td>{{ $student->address }}, {{ $student->city }}, {{ $student->state }} {{ $student->zipcode }}</td>
                </tr>
                <tr>
                    <td>Registration Date</td>
                    <td>{{ date('F d, Y H:i:s') }}</td>
                </tr>
                <tr>
                    <td>Status</td>
                    <td><span class="badge">Active</span></td>
                </tr>
            </table>

            <!-- Admin Actions -->
            <div style="background: #f8f9fa; padding: 15px; border-radius: 6px; margin: 15px 0;">
                <p style="margin: 0; font-size: 13px; color: #666;">
                    <strong>Actions Required:</strong>
                </p>
                <ul style="margin: 8px 0 0; padding-left: 20px; font-size: 13px; color: #555;">
                    <li>Verify student details</li>
                    <li>Assign to appropriate batch/course</li>
                    <li>Set up access if needed</li>
                </ul>
            </div>

           
            <!-- Timestamp -->
            <div class="text-center timestamp">
                Notification sent: {{ date('F d, Y \a\t h:i A') }}
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">

            <p>&copy; {{ date('Y') }} DotBitz. All rights reserved.</p>
            <p style="font-size: 11px; color: #bbb; margin-top: 10px;">
                This is an automated notification from the enrollment system.
            </p>
        </div>
    </div>
</body>
</html>

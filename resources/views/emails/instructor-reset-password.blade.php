<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Reset Your Password - DotBitz Instructor</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            line-height: 1.6;
            color: #333;
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 30px auto;
            padding: 0;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #073a89 0%, #0091b9 100%);
            padding: 40px 20px;
            text-align: center;
            color: white;
        }
        .header h1 {
            margin: 0;
            font-size: 28px;
            font-weight: 700;
        }
        .header p {
            margin: 10px 0 0;
            opacity: 0.9;
            font-size: 16px;
        }
        .logo {
            width: 80px;
            height: 80px;
            margin: 0 auto 20px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: bold;
            color: #ffd500;
        }
        .content {
            padding: 40px;
        }
        .reset-section {
            text-align: center;
            margin-bottom: 30px;
        }
        .reset-icon {
            font-size: 48px;
            color: #0091b9;
            margin-bottom: 20px;
        }
        .alert-box {
            padding: 15px 20px;
            margin: 20px 0;
            border-radius: 8px;
        }
        .alert-box.warning {
            background: #fef3c7;
            border-left: 4px solid #f59e0b;
        }
        .alert-box.info {
            background: #e0f2fe;
            border-left: 4px solid #0ea5e9;
        }
        .reset-button {
            display: inline-block;
            background: linear-gradient(135deg, #073a89 0%, #0091b9 100%);
            color: white;
            padding: 15px 40px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            margin: 20px 0;
            text-align: center;
            transition: transform 0.2s;
        }
        .reset-button:hover {
            transform: scale(1.02);
        }
        .security-tips {
            background: #f8fafc;
            padding: 20px;
            border-radius: 10px;
            margin: 25px 0;
        }
        .security-tips h3 {
            color: #073a89;
            margin-top: 0;
        }
        .security-tips ul {
            padding-left: 20px;
            margin: 10px 0;
        }
        .security-tips li {
            margin: 8px 0;
        }
        .divider {
            border: none;
            border-top: 2px solid #e2e8f0;
            margin: 30px 0;
        }
        .footer {
            background: #f8fafc;
            text-align: center;
            font-size: 14px;
            color: #64748b;
            padding: 30px 20px;
            border-top: 1px solid #e2e8f0;
        }
        .social-links {
            margin: 20px 0;
        }
        .social-links a {
            display: inline-block;
            margin: 0 10px;
            color: #073a89;
            text-decoration: none;
        }
        .contact-info {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
        }
        .badge {
            display: inline-block;
            background: #10b981;
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin: 10px 0;
        }
        .code-block {
            background: #f1f5f9;
            padding: 15px;
            border-radius: 8px;
            font-family: 'Courier New', monospace;
            font-size: 14px;
            word-break: break-all;
            text-align: center;
            margin: 15px 0;
            color: #073a89;
        }
        .instructor-icon {
            font-size: 48px;
            color: #0091b9;
            margin-bottom: 20px;
        }
        @media only screen and (max-width: 480px) {
            .content {
                padding: 20px;
            }
            .reset-button {
                display: block;
                padding: 15px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="logo">DB</div>
            <h1>Reset Your Instructor Password</h1>
            <p>Secure your DotBitz Instructor account</p>
        </div>

        <div class="content">
            <div class="reset-section">
                <div class="instructor-icon">👨‍🏫</div>
                <h2>Hello, {{ $instructor->first_name ?? 'Instructor' }}!</h2>
                <p style="font-size: 16px; color: #64748b;">
                    We received a request to reset your password for your DotBitz Instructor account.
                    If you didn't make this request, you can safely ignore this email.
                </p>
                <span class="badge">Instructor Password Reset Request</span>
            </div>

            <div class="alert-box warning">
                <strong>⏰ Time Sensitive:</strong> This password reset link will expire in <strong>60 minutes</strong>.
                For security reasons, please complete the process before the link expires.
            </div>

            <div style="text-align: center; margin: 30px 0;">
                <a href="{{ $resetLink }}" class="reset-button">Reset My Instructor Password</a>
                <p style="font-size: 14px; color: #64748b; margin-top: 10px;">
                    Or copy and paste this link into your browser:
                </p>
                <div class="code-block">
                    {{ $resetLink }}
                </div>
            </div>

            <div class="alert-box info">
                <strong>🔒 Didn't request this?</strong>
                <p style="margin: 10px 0 0;">
                    If you didn't request a password reset, please ignore this email. 
                    Your account is still secure and no action is required.
                </p>
            </div>

            <hr class="divider">

            <div class="security-tips">
                <h3>🔑 Password Security Tips</h3>
                <ul>
                    <li>Use a <strong>strong password</strong> with at least 8 characters</li>
                    <li>Include a mix of uppercase, lowercase, numbers, and special characters</li>
                    <li>Don't reuse passwords across different websites</li>
                    <li>Consider using a <strong>password manager</strong> for better security</li>
                    <li>Enable two-factor authentication if available</li>
                </ul>
            </div>

            <div class="contact-info">
                <h4 style="color: #073a89; margin-top: 0;">Need Help?</h4>
                <p>If you're having trouble resetting your password or need assistance:</p>
                <p>📧 Email: support@dotbitz.com<br>
                   🕐 Support Hours: Mon-Fri, 9 AM - 6 PM EST</p>
                <p style="margin-top: 10px; font-size: 14px; color: #64748b;">
                    Our support team is always happy to help!
                </p>
            </div>

            <div style="background: #f0f7ff; padding: 15px; border-radius: 8px; margin-top: 20px;">
                <p style="font-size: 13px; color: #64748b; margin: 0; text-align: center;">
                    <strong>Note:</strong> This password reset link is for Instructor accounts only. 
                    If you need to reset a Student or Guardian account password, please use the respective login page.
                </p>
            </div>
        </div>

        <div class="footer">
            <div class="social-links">
                <a href="#">Website</a> •
                <a href="#">Blog</a> •
                <a href="#">Twitter</a> •
                <a href="#">LinkedIn</a> •
                <a href="#">YouTube</a>
            </div>
            <p><strong>DotBitz - Learn to Code, Build Your Future</strong></p>
            <p>This is an automated password reset email. Please do not reply to this email.</p>
            <p>&copy; {{ date('Y') }} DotBitz. All rights reserved.<br>
               123 Tech Street, Silicon Valley, CA 94000</p>
            <p style="font-size: 12px; margin-top: 15px;">
                You're receiving this email because you requested a password reset on DotBitz.<br>
                <a href="#" style="color: #073a89;">Unsubscribe</a> |
                <a href="#" style="color: #073a89;">Privacy Policy</a> |
                <a href="#" style="color: #073a89;">Terms of Service</a>
            </p>
        </div>
    </div>
</body>
</html>
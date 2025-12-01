<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="CSE445_Assignment5_Hadley.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Member Registration - CSE445 Assignment 6</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 10px;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: 500;
        }
        .form-group input[type="text"],
        .form-group input[type="password"],
        .form-group input[type="email"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 14px;
        }
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        .captcha-container {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
        }
        .captcha-image {
            background: white;
            padding: 10px;
            border: 2px solid #667eea;
            border-radius: 5px;
            font-size: 24px;
            font-weight: bold;
            letter-spacing: 5px;
            color: #667eea;
            font-family: 'Courier New', monospace;
            display: inline-block;
            margin-bottom: 10px;
        }
        .btn {
            width: 100%;
            padding: 12px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn:hover {
            background: #764ba2;
        }
        .message {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
        }
        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .info-box {
            background: #e7f3ff;
            border-left: 4px solid #2196F3;
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
        }
        .password-requirements {
            font-size: 13px;
            color: #666;
            margin-top: 5px;
        }
        .back-link {
            text-align: center;
            margin-top: 20px;
        }
        .back-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: bold;
        }
        .back-link a:hover {
            color: #764ba2;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>📝 Member Registration</h1>
            <p class="subtitle">Create your account to access member features</p>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false"></asp:Panel>

            <div class="info-box">
                <strong>Registration Benefits:</strong>
                <ul style="margin: 10px 0; padding-left: 20px;">
                    <li>Access to member-only features</li>
                    <li>Secure account with encrypted password</li>
                    <li>Personalized dashboard</li>
                </ul>
            </div>

            <div class="form-group">
                <label for="txtUsername">Username: *</label>
                <asp:TextBox ID="txtUsername" runat="server" placeholder="Choose a username" MaxLength="50"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtFullName">Full Name: *</label>
                <asp:TextBox ID="txtFullName" runat="server" placeholder="Enter your full name" MaxLength="100"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtEmail">Email Address: *</label>
                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="your.email@example.com" MaxLength="100"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtPassword">Password: *</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Create a strong password"></asp:TextBox>
                <div class="password-requirements">
                    Password must be at least 8 characters long and contain:<br/>
                    • At least one uppercase letter<br/>
                    • At least one lowercase letter<br/>
                    • At least one number<br/>
                    • At least one special character (!@#$%^&*)
                </div>
            </div>

            <div class="form-group">
                <label for="txtConfirmPassword">Confirm Password: *</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Re-enter your password"></asp:TextBox>
            </div>

            <div class="captcha-container">
                <label style="font-weight: bold; margin-bottom: 10px; display: block;">Security Verification</label>
                <div class="captcha-image">
                    <asp:Label ID="lblCaptcha" runat="server"></asp:Label>
                </div>
                <asp:Button ID="btnRefreshCaptcha" runat="server" Text="🔄 Refresh Code" 
                    OnClick="btnRefreshCaptcha_Click" 
                    style="background: #6c757d; color: white; border: none; padding: 8px 16px; border-radius: 5px; cursor: pointer; margin-top: 10px;" />
                <div class="form-group" style="margin-top: 15px;">
                    <label for="txtCaptcha">Enter the code above: *</label>
                    <asp:TextBox ID="txtCaptcha" runat="server" placeholder="Enter verification code" MaxLength="6"></asp:TextBox>
                </div>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" />

            <div class="back-link">
                Already have an account? 
                <a href="Login.aspx">Login here</a> | 
                <a href="Default.aspx">Back to Home</a>
            </div>
        </div>
    </form>
</body>
</html>

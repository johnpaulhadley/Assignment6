<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Member.aspx.cs" Inherits="CSE445_Assignment5_Hadley.Member" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Member Area - CSE445 Assignment 6</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .container {
            max-width: 900px;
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
        .welcome-box {
            background: #28a745;
            color: white;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            text-align: center;
        }
        .profile-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            border-left: 4px solid #28a745;
        }
        .profile-section h2 {
            color: #28a745;
            margin-top: 0;
        }
        .profile-item {
            margin: 15px 0;
            padding: 10px;
            background: white;
            border-radius: 5px;
        }
        .profile-item label {
            font-weight: bold;
            color: #333;
            display: inline-block;
            width: 150px;
        }
        .profile-item span {
            color: #666;
        }
        .button-group {
            text-align: center;
            margin-top: 30px;
        }
        .btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin: 5px;
            transition: background 0.3s;
        }
        .btn:hover {
            background: #764ba2;
        }
        .btn-danger {
            background: #dc3545;
        }
        .btn-danger:hover {
            background: #c82333;
        }
        .feature-section {
            background: #e7f3ff;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            border-left: 4px solid #2196F3;
        }
        .feature-section h3 {
            color: #2196F3;
            margin-top: 0;
        }
        .message {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
        }
        .info {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>👤 Member Dashboard</h1>
            
            <div class="welcome-box">
                <h2 style="margin: 0; color: white;">
                    Welcome back, <asp:Label ID="lblUsername" runat="server"></asp:Label>!</h2>
                <p style="margin: 10px 0 0 0;">You have successfully accessed the Member area.</p>
            </div>

            <div class="profile-section">
                <h2>📋 Your Profile</h2>
                <p>Here is your account information stored in the Member.xml file:</p>
                
                <div class="profile-item">
                    <label>Username:</label>
                    <span><asp:Label ID="lblProfileUsername" runat="server"></asp:Label></span>
                </div>
                
                <div class="profile-item">
                    <label>Full Name:</label>
                    <span><asp:Label ID="lblFullName" runat="server"></asp:Label></span>
                </div>
                
                <div class="profile-item">
                    <label>Email:</label>
                    <span><asp:Label ID="lblEmail" runat="server"></asp:Label></span>
                </div>
                
                <div class="profile-item">
                    <label>Member Since:</label>
                    <span><asp:Label ID="lblDateCreated" runat="server"></asp:Label></span>
                </div>
                
                <div class="profile-item">
                    <label>Account Type:</label>
                    <span>Member (XML Authenticated)</span>
                </div>
            </div>

            <div class="feature-section">
                <h3>✨ Member Features</h3>
                <p><strong>Current Features (Assignment 6):</strong></p>
                <ul>
                    <li>✅ XML-based authentication with SHA-256 password hashing</li>
                    <li>✅ Self-registration capability with CAPTCHA verification</li>
                    <li>✅ Secure session management</li>
                    <li>✅ Profile information display from Member.xml</li>
                    <li>✅ Role-based access control</li>
                </ul>
                
                <p style="margin-top: 20px;"><strong>How This Works:</strong></p>
                <p>
                    Your credentials are stored securely in <code>App_Data/Member.xml</code>. 
                    Passwords are hashed using SHA-256 encryption via the CryptoUtils.dll library. 
                    Authentication is performed by comparing the hashed password from your login 
                    with the stored hash in the XML file.
                </p>
            </div>

            <div class="message info">
                <strong>🔐 Security Note:</strong> Your password is encrypted using SHA-256 hashing 
                and is never stored in plain text. The local CryptoUtils.dll ensures passwords 
                are hashed client-side before storage.
            </div>

            <div class="button-group">
                <asp:Button ID="btnHome" runat="server" Text="← Back to Home" CssClass="btn" 
                    PostBackUrl="~/Default.aspx" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger" 
                    OnClick="btnLogout_Click" />
            </div>

            <div style="margin-top: 40px; padding-top: 20px; border-top: 2px solid #eee; text-align: center; color: #999;">
                <p>CSE445 Assignment 6 - XML-Based Member Authentication</p>
                <p style="font-size: 12px;">Password hashed with CryptoUtils.dll | Stored in Member.xml</p>
            </div>
        </div>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="CSE445_Assignment5_Hadley.Staff" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Staff Area - CSE445 Assignment 5</title>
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
            background: #dc3545;
            color: white;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            text-align: center;
        }
        .info-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            border-left: 4px solid #dc3545;
        }
        .info-section h2 {
            color: #dc3545;
            margin-top: 0;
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
        .btn-warning {
            background: #ffc107;
            color: #333;
        }
        .btn-warning:hover {
            background: #e0a800;
        }
        .admin-tools {
            background: #fff3cd;
            border: 1px solid #ffc107;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
        }
        .admin-tools h3 {
            color: #856404;
            margin-top: 0;
        }
        .feature-list {
            list-style: none;
            padding: 0;
        }
        .feature-list li {
            padding: 10px;
            margin: 10px 0;
            background: white;
            border-radius: 5px;
            border-left: 3px solid #dc3545;
        }
        .feature-list li:before {
            content: "⚙️ ";
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>👨‍💼 Staff Administration Area</h1>
            
            <div class="welcome-box">
                <h2 style="margin: 0; color: white;">Welcome, Staff Member!</h2>
                <p style="margin: 10px 0 0 0;">You have successfully accessed the Staff-only area.</p>
            </div>

            <div class="info-section">
                <h2>📋 Page Information</h2>
                <p>
                    This is the <strong>Staff Area</strong> - a protected page that requires staff authentication.
                    Access is controlled through session state management with Staff role verification.
                </p>
                <p>
                    <strong>Current Implementation (Assignment 5):</strong>
                </p>
                <ul>
                    <li>✅ Session-based authentication with Staff role</li>
                    <li>✅ Access to error logs via Global.asax integration</li>
                    <li>✅ Login redirection for unauthorized users</li>
                    <li>✅ Secure logout with session cleanup</li>
                </ul>
            </div>

            <div class="admin-tools">
                <h3>🛠️ Staff Tools</h3>
                <p>
                    <strong>Error Log Viewer:</strong> View all application errors logged by Global.asax.
                    This demonstrates the Global.asax Application_Error event handler functionality.
                </p>
                <asp:Button ID="btnLogs" runat="server" Text="📊 View Error Logs" CssClass="btn btn-warning" 
                    PostBackUrl="~/ErrorLog.aspx" />
                <p style="margin-top: 15px; color: #666; font-size: 13px;">
                    <strong>💡 Tip:</strong> Trigger an error from the Default page to see it appear in the log.
                </p>
            </div>

            <div class="info-section">
                <h2>🚀 Future Features (Assignment 6)</h2>
                <p>In the next assignment, this page will include:</p>
                <ul class="feature-list">
                    <li>XML-based staff credential management (Staff.xml)</li>
                    <li>Administrator interface for adding staff accounts</li>
                    <li>User management dashboard</li>
                    <li>System monitoring and analytics</li>
                    <li>Content moderation tools</li>
                    <li>Application configuration management</li>
                </ul>
            </div>

            <div class="button-group">
                <asp:Button ID="btnHome" runat="server" Text="← Back to Home" CssClass="btn" 
                    PostBackUrl="~/Default.aspx" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger" 
                    OnClick="btnLogout_Click" />
            </div>

            <div style="margin-top: 40px; padding-top: 20px; border-top: 2px solid #eee; text-align: center; color: #999;">
                <p>CSE445 Assignment 5 - Staff Administration Area</p>
            </div>
        </div>
    </form>
</body>
</html>

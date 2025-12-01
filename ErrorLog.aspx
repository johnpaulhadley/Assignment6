<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ErrorLog.aspx.cs" Inherits="CSE445_Assignment5_Hadley.ErrorLog" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Error Log - CSE445 Assignment 5</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .container {
            max-width: 1200px;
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
        .header-box {
            background: #ffc107;
            color: #333;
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
            border-left: 4px solid #ffc107;
        }
        .log-container {
            background: #1e1e1e;
            color: #d4d4d4;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            max-height: 600px;
            overflow-y: auto;
            font-family: 'Consolas', 'Monaco', 'Courier New', monospace;
            font-size: 13px;
            line-height: 1.6;
        }
        .log-container pre {
            margin: 0;
            white-space: pre-wrap;
            word-wrap: break-word;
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
        .empty-log {
            text-align: center;
            padding: 40px;
            color: #999;
            font-style: italic;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>📊 Application Error Log</h1>
            
            <div class="header-box">
                <h2 style="margin: 0;">⚠️ Global.asax Error Logger</h2>
                <p style="margin: 10px 0 0 0;">Viewing all errors logged by Application_Error event handler</p>
            </div>

            <div class="info-section">
                <h3>About This Component</h3>
                <p>
                    This page displays the contents of <code>App_Data/ErrorLog.txt</code>, which is populated by the 
                    <strong>Application_Error</strong> event handler in <code>Global.asax</code>.
                </p>
                <p>
                    <strong>Functionality:</strong>
                </p>
                <ul>
                    <li>✅ Logs all unhandled exceptions automatically</li>
                    <li>✅ Captures timestamp, exception type, and stack trace</li>
                    <li>✅ Accessible only to Staff members</li>
                    <li>✅ Demonstrates Global.asax event handling</li>
                </ul>
                <p>
                    <strong>💡 How to Test:</strong> Go to the Default page and click "Trigger Demo Error" to generate a test error.
                </p>
            </div>

            <h2 style="margin-top: 30px;">📜 Error Log Contents</h2>
            <div class="log-container">
                <asp:Literal ID="litLog" runat="server"></asp:Literal>
            </div>

            <div class="button-group">
                <asp:Button ID="btnBack" runat="server" Text="← Back to Staff Area" CssClass="btn" 
                    PostBackUrl="~/Staff.aspx" />
            </div>

            <div style="margin-top: 40px; padding-top: 20px; border-top: 2px solid #eee; text-align: center; color: #999;">
                <p>CSE445 Assignment 5 - Error Log Viewer</p>
            </div>
        </div>
    </form>
</body>
</html>

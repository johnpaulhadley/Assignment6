<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CSE445_Assignment5_Hadley.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CSE445 Assignment 5 - Hadley</title>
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
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 10px;
        }
        h2 {
            color: #667eea;
            border-bottom: 2px solid #667eea;
            padding-bottom: 10px;
            margin-top: 30px;
        }
        h3 {
            color: #555;
            margin-top: 20px;
        }
        .intro {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            border-left: 4px solid #667eea;
        }
        .intro p {
            margin: 10px 0;
            line-height: 1.6;
        }
        .welcome-bar {
            background: #28a745;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .nav-buttons {
            margin: 20px 0;
            text-align: center;
        }
        .nav-buttons .btn {
            margin: 5px;
        }
        .btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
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
        .btn-success {
            background: #28a745;
        }
        .btn-success:hover {
            background: #218838;
        }
        .btn-warning {
            background: #ffc107;
            color: #333;
        }
        .btn-warning:hover {
            background: #e0a800;
        }
        .tryit-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            border: 1px solid #dee2e6;
        }
        .tryit-section input[type="text"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .result {
            margin-top: 15px;
            padding: 15px;
            background: #e7f3ff;
            border-left: 4px solid #2196F3;
            border-radius: 4px;
            word-wrap: break-word;
        }
        .gridview {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            background: white;
        }
        .gridview th {
            background: #667eea;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }
        .gridview td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .gridview tr:hover {
            background: #f5f5f5;
        }
        .test-credentials {
            background: #fff3cd;
            border: 1px solid #ffc107;
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
        }
        .test-credentials strong {
            color: #856404;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>🎓 CSE445 Assignment 5 - Service-Oriented Web Application</h1>
            <p style="text-align: center; color: #666; margin-bottom: 20px;">
                <strong>Author:</strong> John Hadley
            </p>

            <!-- Welcome Bar (only visible when logged in) -->
            <asp:Panel ID="pnlWelcome" runat="server" Visible="false" CssClass="welcome-bar">
                <div>
                    <strong>Welcome!</strong> 
                    <asp:Label ID="lblUser" runat="server" Text=""></asp:Label>
                </div>
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger" OnClick="btnLogout_Click" />
            </asp:Panel>

            <!-- Introduction Section -->
            <div class="intro">
                <h2>📖 Application Overview</h2>
                <p>
                    This is a <strong>modular, service-oriented ASP.NET Web Forms application</strong> demonstrating:
                </p>
                <ul>
                    <li>✅ <strong>Multi-tier architecture</strong> with presentation, service, and data layers</li>
                    <li>✅ <strong>DLL-based cryptography</strong> (SHA-256 hashing and AES encryption)</li>
                    <li>✅ <strong>ASMX Web Service</strong> for file storage operations</li>
                    <li>✅ <strong>User authentication</strong> with Member and Staff roles</li>
                    <li>✅ <strong>Global error logging</strong> using Global.asax</li>
                    <li>✅ <strong>Reusable user controls</strong> for modular UI components</li>
                    <li>✅ <strong>Session state management</strong> for user tracking</li>
                </ul>
                
                <h3>🎯 How to Test This Application:</h3>
                <p>
                    All functionality is accessible from this page. Use the <strong>TryIt sections</strong> below to test each component.
                    Navigate to Member or Staff pages using the buttons in the navigation section.
                </p>
                
                <div class="test-credentials">
                    <strong>🔑 Test Credentials:</strong><br/>
                    <strong>Staff Account:</strong> Username: <code>TA</code> | Password: <code>Cse445!</code><br/>
                    <strong>Member Account:</strong> Username: <code>member</code> | Password: <code>password123</code>
                </div>
            </div>

            <!-- Navigation Buttons -->
            <div class="nav-buttons">
                <h2>🧭 Page Navigation</h2>
                <asp:Button ID="btnMember" runat="server" Text="Go to Member Page" CssClass="btn btn-success" OnClick="btnMember_Click" />
                <asp:Button ID="btnStaff" runat="server" Text="Go to Staff Page" CssClass="btn btn-success" OnClick="btnStaff_Click" />
                <asp:Button ID="btnRegister" runat="server" Text="📝 Register New Account" CssClass="btn" OnClick="btnRegister_Click" 
                    style="background: #28a745;" />
            </div>

            <!-- Service Directory -->
            <h2>📋 Application and Components Summary Table</h2>
            <p><strong>Percentage of Contribution:</strong> Hadley: 100% (Individual work)</p>
            <asp:GridView ID="gvDirectory" runat="server" AutoGenerateColumns="true" 
                CssClass="gridview" GridLines="None">
            </asp:GridView>

            <!-- TryIt Section 1: SHA-256 Hash Demo -->
            <div class="tryit-section">
                <h2>🔐 TryIt #1: SHA-256 Hash Function (DLL Component)</h2>
                <p><strong>Description:</strong> Demonstrates the CryptoUtils.dll SHA-256 hashing function. Enter any text to see its hash.</p>
                
                <asp:Label ID="Label_ExampleInput" runat="server" Text="Enter text to hash:"></asp:Label>
                <asp:TextBox ID="txtInput" runat="server" placeholder="e.g., HelloWorld123"></asp:TextBox>
                <asp:Button ID="btnHash" runat="server" Text="Compute Hash" CssClass="btn" OnClick="btnHash_Click" />
                
                <div class="result">
                    <asp:Label ID="lblHashResult" runat="server" Text="Result will appear here..."></asp:Label>
                </div>
            </div>

            <!-- TryIt Section 2: File Storage Service Demo -->
            <div class="tryit-section">
                <h2>📁 TryIt #2: File Storage Service (ASMX Web Service)</h2>
                <p><strong>Description:</strong> Demonstrates the StorageService.asmx web service. Provide a URL to download and store a file on the server.</p>
                
                <asp:Label runat="server" Text="Enter a file URL:"></asp:Label>
                <asp:TextBox ID="txtFileUrl" runat="server" 
                    placeholder="e.g., https://example.com/image.png"></asp:TextBox>
                <asp:Button ID="btnStoreFile" runat="server" Text="Store File" CssClass="btn" OnClick="btnStoreFile_Click" />
                
                <div class="result">
                    <asp:Label ID="lblFileUrlResult" runat="server" Text="Result will appear here..."></asp:Label>
                </div>
                
                <p style="margin-top: 15px; color: #666; font-size: 13px;">
                    <strong>💡 Test URL:</strong> 
                    <code>https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png</code>
                </p>
            </div>

            <!-- TryIt Section 3: Global.asax Error Logger Demo -->
            <div class="tryit-section">
                <h2>⚠️ TryIt #3: Global.asax Error Logger</h2>
                <p><strong>Description:</strong> Demonstrates the Global.asax Application_Error event handler. Click the button to trigger an error that will be logged.</p>
                
                <asp:Button ID="btnTriggerError" runat="server" Text="Trigger Demo Error" 
                    CssClass="btn btn-warning" OnClick="btnTriggerError_Click" />
                
                <p style="margin-top: 15px; color: #666; font-size: 13px;">
                    <strong>📝 Note:</strong> After triggering an error, log in as Staff to view the error log at the Staff page.
                </p>
            </div>

            <!-- Footer -->
            <div style="margin-top: 40px; padding-top: 20px; border-top: 2px solid #eee; text-align: center; color: #999;">
                <p>CSE445 - Distributed Software Development | Arizona State University</p>
                <p>© 2025 John Hadley</p>
            </div>
        </div>
    </form>
</body>
</html>

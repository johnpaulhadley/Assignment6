<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CSE445_Assignment5_Hadley.Login" %>
<%@ Register Src="~/LoginWindow.ascx" TagPrefix="uc" TagName="LoginWindow" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - CSE445 Assignment 5</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            max-width: 400px;
            width: 100%;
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
        .home-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            padding: 10px;
            color: #667eea;
            text-decoration: none;
            font-weight: bold;
        }
        .home-link:hover {
            color: #764ba2;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h1>🔐 Login</h1>
            <p class="subtitle">CSE445 Assignment 5 - Hadley</p>
            
            <!-- User Control for Login -->
            <uc:LoginWindow ID="Login1" runat="server" />
            
            <div style="text-align: center; margin-top: 20px; padding: 15px; background: #f8f9fa; border-radius: 5px;">
                <p style="margin: 0; color: #666;">
                    Don't have an account? 
                    <a href="Register.aspx" style="color: #667eea; font-weight: bold; text-decoration: none;">Register here</a>
                </p>
            </div>
            
            <asp:HyperLink ID="lnkHome" runat="server" NavigateUrl="~/Default.aspx" CssClass="home-link">
                ← Back to Home
            </asp:HyperLink>
        </div>
    </form>
</body>
</html>

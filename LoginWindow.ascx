<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="LoginWindow.ascx.cs" Inherits="CSE445_Assignment5_Hadley.LoginWindow" %>

<style>
    .login-form {
        width: 100%;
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
    .form-group input[type="password"] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 5px;
        box-sizing: border-box;
        font-size: 14px;
    }
    .form-group input[type="text"]:focus,
    .form-group input[type="password"]:focus {
        outline: none;
        border-color: #667eea;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }
    .btn-login {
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
    .btn-login:hover {
        background: #764ba2;
    }
    .error-message {
        color: #dc3545;
        text-align: center;
        margin-top: 15px;
        font-weight: bold;
    }
    .credentials-box {
        background: #f8f9fa;
        padding: 15px;
        border-radius: 5px;
        margin-bottom: 20px;
        font-size: 13px;
        border: 1px solid #dee2e6;
    }
    .credentials-box strong {
        color: #667eea;
    }
</style>

<div class="login-form">
    <div class="credentials-box">
        <strong>Test Credentials:</strong><br/>
        Staff: <code>TA</code> / <code>Cse445!</code><br/>
        Member: <code>member</code> / <code>password123</code>
    </div>
    
    <div class="form-group">
        <label for="txtUsername">Username:</label>
        <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter username"></asp:TextBox>
    </div>
    
    <div class="form-group">
        <label for="txtPassword">Password:</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter password"></asp:TextBox>
    </div>
    
    <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />
    
    <asp:Label ID="lblMessage" runat="server" CssClass="error-message"></asp:Label>
</div>

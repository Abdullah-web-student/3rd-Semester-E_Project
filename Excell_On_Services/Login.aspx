<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Excell_On_Services.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - Login</title>
    
    <!-- External CSS (FontAwesome + Template Style) -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="css/style.css" />

    <style>
        body {
            background: linear-gradient(135deg, #4CAF50, #2e7d32);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            font-family: 'Poppins', sans-serif;
        }

        .login-container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }

        .login-header {
            margin-bottom: 30px;
        }

        .login-header h1 {
            color: #2e7d32;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .login-header p {
            color: #777;
            font-size: 16px;
        }

        .form-group {
            position: relative;
            margin-bottom: 25px;
            text-align: left;
        }

        .form-group i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #aaa;
        }

        .form-control {
            padding-left: 45px;
            height: 50px;
            border: 2px solid #e0e0e0;
            border-radius: 25px;
            width: 100%;
        }

        .btn-login {
            width: 100%;
            height: 50px;
            background: linear-gradient(135deg, #4CAF50, #2e7d32);
            border: none;
            border-radius: 25px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(76, 175, 80, 0.3);
        }

        .demo-info {
            background: #e8f5e8;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            color: #2e7d32;
            text-align: left;
        }

        .demo-info strong {
            display: block;
            margin-bottom: 5px;
        }

        .login-footer {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
            font-size: 14px;
            color: #888;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-header">
                <h1><i class="fas fa-shield-alt"></i> Admin Dashboard</h1>
                <p>Sign in to manage your application</p>
            </div>

            <%--<div class="demo-info">
                <strong>Demo Credentials:</strong>
                Username: <code>admin</code><br />
                Password: <code>admin123</code>
            </div>--%>

            <div class="form-group">
                <i class="fas fa-user"></i>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username"></asp:TextBox>
            </div>

            <div class="form-group">
                <i class="fas fa-lock"></i>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password"></asp:TextBox>
            </div>

            <%--<asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-login" OnClick="btnLogin_Click" />--%>
            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-login" OnClick="btnLogin_Click" />
            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>

            <div class="login-footer">
                <p><i class="fas fa-info-circle"></i> Admin Dashboard v1.0 - Modern Management System</p>
            </div>
        </div>
    </form>
</body>
</html>

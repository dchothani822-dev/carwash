<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="carwash.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .login-container {
            max-width: 400px;
            margin: 80px auto;
            padding: 40px 30px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .login-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 35px;
            font-size: 32px;
            font-weight: 700;
            background: linear-gradient(135deg, #3498db, #2c3e50);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2c3e50;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s ease;
            box-sizing: border-box;
            background: #f8f9fa;
        }

        .form-control:focus {
            border-color: #3498db;
            background: #fff;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            outline: none;
            transform: translateY(-1px);
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, #2980b9, #3498db);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(52, 152, 219, 0.3);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .validation-error {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 6px;
            display: block;
            font-weight: 500;
        }

        .login-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 20px 0;
            padding: 15px 0;
            border-top: 1px solid #ecf0f1;
            border-bottom: 1px solid #ecf0f1;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .remember-me label {
            color: #7f8c8d;
            font-size: 14px;
            cursor: pointer;
        }

        .forgot-password {
            color: #3498db;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
        }

        .forgot-password:hover {
            text-decoration: underline;
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            color: #7f8c8d;
            font-size: 14px;
        }

        .register-link a {
            color: #3498db;
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        .message-success {
            color: #27ae60;
            background: #d5f4e6;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 500;
            border: 1px solid #a3e4bc;
        }

        .message-error {
            color: #e74c3c;
            background: #fadbd8;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 500;
            border: 1px solid #f5b7b1;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .login-container {
                margin: 40px 20px;
                padding: 30px 25px;
            }

            .login-title {
                font-size: 28px;
            }
        }

        @media (max-width: 480px) {
            .login-container {
                margin: 20px 15px;
                padding: 25px 20px;
            }

            .login-title {
                font-size: 24px;
            }

            .form-control {
                padding: 12px 14px;
            }

            .btn-login {
                padding: 12px;
            }

            .login-options {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
        }

        .field-required::after {
            content: " *";
            color: #e74c3c;
        }

        .checkbox-custom {
            width: 18px;
            height: 18px;
            border: 2px solid #bdc3c7;
            border-radius: 4px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .checkbox-custom:checked {
            background-color: #3498db;
            border-color: #3498db;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-container">
        <h2 class="login-title">Welcome Back</h2>
        
        <!-- Success/Error Messages -->
        <asp:Label ID="lblError" runat="server" CssClass="message-error" Visible="false"></asp:Label>

        <div class="form-group">
            <label class="form-label field-required" for="<%= txtUsername.ClientID %>">&nbsp;Email</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username or email" MaxLength="100"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                ControlToValidate="txtUsername" 
                ErrorMessage="Username or email is required" 
                CssClass="validation-error" 
                Display="Dynamic">
            </asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label class="form-label field-required" for="<%= txtPassword.ClientID %>">Password</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Enter your password" TextMode="Password" MaxLength="255"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                ControlToValidate="txtPassword" 
                ErrorMessage="Password is required" 
                CssClass="validation-error" 
                Display="Dynamic">
            </asp:RequiredFieldValidator>
        </div>

        <div class="login-options">
            <div class="remember-me">
                <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="checkbox-custom" />
                <label for="<%= chkRememberMe.ClientID %>">Remember me</label>
            </div>
            <asp:HyperLink ID="lnkForgotPassword" runat="server" NavigateUrl="~/forgot-password.aspx" CssClass="forgot-password">
                Forgot Password?
            </asp:HyperLink>
        </div>

        <div class="form-group">
            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-login" OnClick="btnLogin_Click" />
        </div>

        <div class="register-link">
            Don't have an account? 
            <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="~/register.aspx">Create Account</asp:HyperLink>
        </div>
    </div>
</asp:Content>
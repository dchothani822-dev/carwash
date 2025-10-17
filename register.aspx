<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="carwash.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .register-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .register-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
            font-size: 28px;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #2c3e50;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e1e8ed;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            outline: none;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-register:hover {
            background: linear-gradient(135deg, #2980b9, #3498db);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .validation-error {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-col {
            flex: 1;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #7f8c8d;
        }

        .login-link a {
            color: #3498db;
            text-decoration: none;
            font-weight: 500;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .register-container {
                margin: 20px;
                padding: 20px;
            }

            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }

        @media (max-width: 480px) {
            .register-container {
                margin: 10px;
                padding: 15px;
            }

            .register-title {
                font-size: 24px;
            }

            .form-control {
                padding: 10px 12px;
            }
        }

        .field-required::after {
            content: " *";
            color: #e74c3c;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="register-container">
        <h2 class="register-title">Create Your Account</h2>
        
        <div class="form-group">
            <label class="form-label field-required" for="<%= txtUsername.ClientID %>">Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username" MaxLength="50"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                ControlToValidate="txtUsername" 
                ErrorMessage="Username is required" 
                CssClass="validation-error" 
                Display="Dynamic">
            </asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revUsername" runat="server"
                ControlToValidate="txtUsername"
                ValidationExpression="^[a-zA-Z0-9_]{3,50}$"
                ErrorMessage="Username must be 3-50 characters (letters, numbers, underscore only)"
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <label class="form-label field-required" for="<%= txtEmail.ClientID %>">Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email" TextMode="Email" MaxLength="100"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                ControlToValidate="txtEmail" 
                ErrorMessage="Email is required" 
                CssClass="validation-error" 
                Display="Dynamic">
            </asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                ErrorMessage="Please enter a valid email address"
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>
        </div>

        <div class="form-row">
            <div class="form-col">
                <div class="form-group">
                    <label class="form-label field-required" for="<%= txtPassword.ClientID %>">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Enter password" TextMode="Password" MaxLength="255"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                        ControlToValidate="txtPassword" 
                        ErrorMessage="Password is required" 
                        CssClass="validation-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revPassword" runat="server"
                        ControlToValidate="txtPassword"
                        ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\da-zA-Z]).{8,}$"
                        ErrorMessage="Password must be at least 8 characters with uppercase, lowercase, number and special character"
                        CssClass="validation-error"
                        Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>
            </div>
            <div class="form-col">
                <div class="form-group">
                    <label class="form-label field-required" for="<%= txtConfirmPassword.ClientID %>">Confirm Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" placeholder="Confirm password" TextMode="Password" MaxLength="255"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                        ControlToValidate="txtConfirmPassword" 
                        ErrorMessage="Please confirm your password" 
                        CssClass="validation-error" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvPassword" runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ControlToCompare="txtPassword"
                        Operator="Equal"
                        Type="String"
                        ErrorMessage="Passwords do not match"
                        CssClass="validation-error"
                        Display="Dynamic">
                    </asp:CompareValidator>
                </div>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label field-required" for="<%= txtContactNo.ClientID %>">Contact Number</label>
            <asp:TextBox ID="txtContactNo" runat="server" CssClass="form-control" placeholder="Enter your contact number" MaxLength="15"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvContactNo" runat="server" 
                ControlToValidate="txtContactNo" 
                ErrorMessage="Contact number is required" 
                CssClass="validation-error" 
                Display="Dynamic">
            </asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revContactNo" runat="server"
                ControlToValidate="txtContactNo"
                ValidationExpression="^[0-9+\-\s()]{10,15}$"
                ErrorMessage="Please enter a valid contact number"
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-register" OnClick="btnRegister_Click" />
        </div>

        <div class="form-group">
            <asp:Label ID="lblMessage" runat="server" CssClass="validation-error" Visible="false">Register Successfully...!!!</asp:Label>
        </div>

        <div class="login-link">
            Already have an account? <a href="login.aspx">Sign In</a>
        </div>
    </div>
</asp:Content>
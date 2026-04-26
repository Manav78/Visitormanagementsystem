<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginRegi.aspx.cs" Inherits="Visitormanagementsystem.LoginRegi" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login | Visitor Management System</title>
    <style>
        /* Base Reset */
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(15, 23, 42, 0.7), rgba(15, 23, 42, 0.8)), url('Images/vms3.jpg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        @media (min-width: 992px) {
            body {
                justify-content: flex-end;
                padding-right: 10%;
            }
        }

        form {
            width: 100%;
            display: flex;
            justify-content: inherit;
        }

        .card {
            width: 100%;
            max-width: 400px;
            background: rgba(30, 41, 59, 0.85);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin: 20px;
            box-sizing: border-box;
            animation: slideIn 0.6s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #f8fafc;
            font-size: 28px;
            font-weight: 700;
        }

        .input-group {
            margin-bottom: 20px;
        }

            .input-group label {
                display: block;
                color: #94a3b8;
                margin-bottom: 8px;
                font-size: 14px;
            }

        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 12px 15px;
            background: rgba(15, 23, 42, 0.6);
            border: 1px solid #334155;
            border-radius: 10px;
            color: white;
            font-size: 16px;
            transition: 0.3s;
            box-sizing: border-box;
        }

        input:focus {
            outline: none;
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
        }

        .btn {
            width: 100%;
            padding: 14px;
            background: #2563eb;
            border: none;
            color: white;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 700;
            font-size: 16px;
            transition: 0.3s;
            margin-top: 10px;
        }

            .btn:hover {
                background: #1d4ed8;
                transform: translateY(-2px);
            }

        .msg-label {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            font-weight: 500;
        }

        .brand {
            text-align: center;
            margin-bottom: 10px;
            font-weight: 800;
            color: #3b82f6;
            letter-spacing: 1px;
        }

        .forgot-link {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #94a3b8;
            font-size: 13px;
            text-decoration: none;
            cursor: pointer;
        }

            .forgot-link:hover {
                color: #3b82f6;
                text-decoration: underline;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">
            <div class="brand">VMS PORTAL</div>

            <asp:MultiView ID="mvLogin" runat="server" ActiveViewIndex="0">
                <%-- View 0: Login Form --%>
                <asp:View ID="vLogin" runat="server">
                    <div id="loginForm">
                        <h2>Welcome Back</h2>
                        <div class="input-group">
                            <label>Email Address</label>
                            <asp:TextBox ID="txtLoginEmail" runat="server" Placeholder="name@company.com" TextMode="Email"></asp:TextBox>
                        </div>
                        <div class="input-group">
                            <label>Password</label>
                            <asp:TextBox ID="txtLoginPass" runat="server" TextMode="Password" Placeholder="••••••••"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnLogin" runat="server" CssClass="btn" Text="Sign In" OnClick="btnLogin_Click" />
                        <asp:LinkButton ID="lnkForgot" runat="server" CssClass="forgot-link" OnClick="lnkForgot_Click" CausesValidation="false">Forgot Password?</asp:LinkButton>
                    </div>
                </asp:View>

                <%-- View 1: Forgot Password Form --%>
                <asp:View ID="vForgot" runat="server">
                    <div id="forgotForm">
                        <h2>Reset Password</h2>
                        <p style="color: #94a3b8; text-align: center; font-size: 13px; margin-bottom: 20px;">Verify your registered email to update your password.</p>
                        <div class="input-group">
                            <label>Registered Email</label>
                            <asp:TextBox ID="txtForgotEmail" runat="server" Placeholder="Verify your email" TextMode="Email"></asp:TextBox>
                        </div>
                        <div class="input-group">
                            <label>New Password</label>
                            <asp:TextBox ID="txtNewPass" runat="server" TextMode="Password" Placeholder="••••••••"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnUpdatePass" runat="server" CssClass="btn" Text="Update Password" OnClick="btnUpdatePass_Click" />
                        <asp:LinkButton ID="btnBackLogin" runat="server" CssClass="forgot-link" OnClick="btnBackLogin_Click" CausesValidation="false">Back to Sign In</asp:LinkButton>
                    </div>
                </asp:View>
            </asp:MultiView>

            <asp:Label ID="lblLoginMsg" runat="server" CssClass="msg-label" ForeColor="#ef4444"></asp:Label>
        </div>
    </form>
</body>
</html>

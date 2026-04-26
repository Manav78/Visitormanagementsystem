<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddUser.aspx.cs" Inherits="Visitormanagementsystem.AddUser" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Add User | VMS Dark</title>

    <style>
        html, body {
            padding: 0;
            margin: 0;
            min-height: 100%;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background: #0f172a url('Images/vms.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #f8fafc;
        }

        /* Sidebar - Hidden on mobile */
        .sidebar {
            width: 220px;
            height: 100vh;
            background: #111827;
            position: fixed;
            left: 0;
            top: 0;
            color: white;
            padding-top: 20px;
            z-index: 100;
            transition: 0.3s;
        }

        .sidebar h2 { text-align: center; margin-bottom: 20px; color: #3b82f6; }

        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #94a3b8;
            text-decoration: none;
            transition: 0.3s;
        }

        .sidebar a:hover { background: #1e293b; color: white; }

        /* Navbar adjustment */
        .navbar {
            height: 60px;
            background: rgba(15, 23, 42, 0.8);
            backdrop-filter: blur(8px);
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            margin-left: 220px;
            border-bottom: 1px solid #1e293b;
        }

        /* Main Content Container */
        .main {
            min-height: calc(100vh - 60px);
            display: flex;
            justify-content: center;
            align-items: center;
            margin-left: 220px;
            padding: 20px;
            transition: 0.3s;
        }

        /* Dark Card Style */
        .card {
            width: 100%;
            max-width: 420px;
            background: rgba(30, 41, 59, 0.9);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.5);
            border: 1px solid #334155;
            backdrop-filter: blur(12px);
        }

        .card h2 { text-align: center; margin-bottom: 25px; color: #f8fafc; }

        .input-box { margin-bottom: 18px; }

        .input-box label {
            display: block;
            font-size: 14px;
            color: #94a3b8;
            margin-bottom: 6px;
        }

        .input-box input,
        .input-box select {
            width: 100%;
            padding: 12px;
            background: #0f172a;
            border: 1px solid #334155;
            border-radius: 8px;
            font-size: 14px;
            color: white;
            transition: 0.3s;
            box-sizing: border-box;
        }

        .input-box input:focus {
            border-color: #3b82f6;
            outline: none;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #2563eb;
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover { background: #1d4ed8; transform: translateY(-1px); }

        .error-text { color: #f87171; font-size: 12px; margin-top: 4px; }

        /* Mobile Responsiveness */
        @media (max-width: 768px) {
            .sidebar { width: 0; overflow: hidden; }
            .navbar { margin-left: 0; padding: 0 15px; }
            .main { margin-left: 0; padding: 15px; }
            .card { padding: 20px; }
        }

        /* Success Popup Dark */
        .popup-content {
            background: #1e293b;
            color: white;
            padding: 30px;
            border-radius: 15px;
            border: 1px solid #334155;
            text-align: center;
        }
    </style>

    <script type="text/javascript">
        function showSuccessPopup() {
            let popup = document.getElementById("successPopup");
            if (popup) { popup.style.display = "flex"; }
            setTimeout(function () { popup.style.display = "none"; }, 2500);
        }
    </script>
</head>

<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>VMS</h2>
            <a href="Dashborad.aspx">🏠 Dashboard</a>
            <a href="VisitorEntry.aspx">➕ Add Visitor</a>
            <a href="ViewVisitors.aspx">👁 View Visitors</a>
            <a href="AddUser.aspx">👤 Add User</a>
        </div>

        <div class="navbar">
            <h2>VMS Admin</h2>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" 
                OnClick="btnLogout_Click" CausesValidation="false" />
        </div>

        <div class="main">
            <div class="card">
                <h2>Add New User</h2>

                <div class="input-box">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" placeholder="Enter Full Name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
                        ErrorMessage="Full name is required" CssClass="error-text" 
                        ValidationGroup="AddUserGroup" Display="Dynamic" />
                </div>

                <div class="input-box">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" TextMode="Email" runat="server" placeholder="example@mail.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                        ErrorMessage="Email is required" CssClass="error-text" 
                        ValidationGroup="AddUserGroup" Display="Dynamic" />
                </div>

                <div class="input-box">
                    <label>Password</label>
                    <asp:TextBox ID="txtPass" TextMode="Password" runat="server" placeholder="••••••••"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPass" 
                        ErrorMessage="Password is required" CssClass="error-text" 
                        ValidationGroup="AddUserGroup" Display="Dynamic" />
                </div>

                <div class="input-box">
                    <label>Select Role</label>
                    <asp:DropDownList ID="ddlRole" runat="server">
                        <asp:ListItem Text="-- Select Role --" Value="" />
                        <asp:ListItem Text="Receptionist" Value="Receptionist" />
                        <asp:ListItem Text="Admin" Value="Admin" />
                        <asp:ListItem Text="Employee" Value="Employee" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvRole" runat="server" ControlToValidate="ddlRole" 
                        InitialValue="" ErrorMessage="Please select a role" CssClass="error-text" 
                        ValidationGroup="AddUserGroup" Display="Dynamic" />
                </div>

                <asp:Button ID="btnAdd" runat="server" Text="Add User" CssClass="btn" 
                    OnClick="btnAdd_Click" ValidationGroup="AddUserGroup" />

                <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
                <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
            </div>
        </div>

        <div id="successPopup" class="popup" style="position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.8); display: none; justify-content: center; align-items: center; z-index: 9999;">
            <div class="popup-content">
                <div style="font-size: 50px; color: #22c55e;">✔</div>
                <h2>Success!</h2>
                <p>User added successfully</p>
            </div>
        </div>
    </form>
</body>
</html>
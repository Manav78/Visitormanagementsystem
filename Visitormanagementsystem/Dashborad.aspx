<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashborad.aspx.cs" Inherits="Visitormanagementsystem.Dashborad" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | VMS Dark</title>

    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background: #0f172a; 
            font-family: 'Segoe UI', Roboto, sans-serif;
            color: #f8fafc;
        }

        form { display: flex; min-height: 100vh; }

        /* Sidebar */
        .sidebar {
            width: 240px;
            background: #111827;
            position: fixed;
            height: 100vh;
            border-right: 1px solid #1e293b;
            z-index: 100;
        }
        .sidebar h2 { text-align: center; color: #3b82f6; margin: 30px 0; letter-spacing: 2px; }
        .sidebar a {
            display: block;
            padding: 15px 25px;
            color: #94a3b8;
            text-decoration: none;
            transition: 0.3s;
            font-size: 15px;
        }
        .sidebar a:hover { background: #1e293b; color: white; border-left: 4px solid #3b82f6; }

        /* Wrapper */
        .content-wrapper {
            flex: 1;
            margin-left: 240px;
            display: flex;
            flex-direction: column;
        }

        /* Header */
        .header {
            height: 70px;
            background: rgba(15, 23, 42, 0.9);
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
            border-bottom: 1px solid #1e293b;
        }

        .logout-btn {
            background: #ef4444;
            border: none;
            padding: 8px 20px;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
        }

        /* Main Content */
        .main {
            padding: 40px;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        /* Stats Cards */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 25px;
        }
        .card {
            padding: 30px;
            border-radius: 20px;
            text-align: left;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }
        .card:hover { transform: translateY(-8px); }
        .total { background: linear-gradient(135deg, #6366f1, #a855f7); }
        .today { background: linear-gradient(135deg, #06b6d4, #3b82f6); }
        .pending { background: linear-gradient(135deg, #f59e0b, #ea580c); }
        .approved { background: linear-gradient(135deg, #10b981, #059669); }
        
        .card h3 { margin: 0; font-size: 14px; text-transform: uppercase; opacity: 0.8; }
        .card h1 { margin: 15px 0 0 0; font-size: 45px; }

        /* Utility Section (The space filler) */
        .utility-panel {
            background: #1e293b;
            border: 1px solid #334155;
            border-radius: 20px;
            padding: 40px;
            flex: 1; /* Pushes content down */
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }

        #clock { font-size: 60px; font-weight: 800; color: #3b82f6; margin-bottom: 10px; }
        #date { font-size: 18px; color: #94a3b8; margin-bottom: 30px; }

        .quick-links { display: flex; gap: 15px; flex-wrap: wrap; justify-content: center; }
        .q-btn {
            padding: 12px 25px;
            background: #334155;
            color: #f1f5f9;
            text-decoration: none;
            border-radius: 12px;
            font-size: 14px;
            transition: 0.3s;
            border: 1px solid transparent;
        }
        .q-btn:hover { background: #3b82f6; border-color: #f1f5f9; }

        /* Mobile Fixes */
        @media (max-width: 768px) {
            .sidebar { width: 0; display: none; }
            .content-wrapper { margin-left: 0; }
            .header { padding: 0 20px; }
            .main { padding: 25px; }
            #clock { font-size: 40px; }
        }
    </style>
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

        <div class="content-wrapper">
            <div class="header">
                <div><b>VMS / ADMIN PORTAL</b></div>
                <div>
                    Welcome, <b><asp:Label ID="lblUser" runat="server"></asp:Label></b>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
                </div>
            </div>

            <div class="main">
                <div class="cards-grid">
                    <div class="card total" onclick="window.location='ViewVisitors.aspx?filter=total'">
                        <h3>Total Visitors</h3>
                        <h1><asp:Label ID="lblTotal" runat="server"></asp:Label></h1>
                    </div>
                    <div class="card today" onclick="window.location='ViewVisitors.aspx?filter=today'">
                        <h3>Today</h3>
                        <h1><asp:Label ID="lblToday" runat="server"></asp:Label></h1>
                    </div>
                    <div class="card pending" onclick="window.location='ViewVisitors.aspx?filter=pending'">
                        <h3>Pending</h3>
                        <h1><asp:Label ID="lblPending" runat="server"></asp:Label></h1>
                    </div>
                    <div class="card approved" onclick="window.location='ViewVisitors.aspx?filter=approved'">
                        <h3>Approved</h3>
                        <h1><asp:Label ID="lblApproved" runat="server"></asp:Label></h1>
                    </div>
                </div>

                <div class="utility-panel">
                    <div id="clock">00:00:00</div>
                    <div id="date">Loading Date...</div>
                    
                    <div class="quick-links">
                        <a href="VisitorEntry.aspx" class="q-btn">Register New Entry</a>
                        <a href="ViewVisitors.aspx" class="q-btn">Generate Report</a>
                        <a href="AddUser.aspx" class="q-btn">User Management</a>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script>
        function updateClock() {
            const now = new Date();
            const hours = String(now.getHours()).padStart(2, '0');
            const minutes = String(now.getMinutes()).padStart(2, '0');
            const seconds = String(now.getSeconds()).padStart(2, '0');
            document.getElementById('clock').textContent = `${hours}:${minutes}:${seconds}`;

            const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
            document.getElementById('date').textContent = now.toLocaleDateString(undefined, options);
        }
        setInterval(updateClock, 1000);
        updateClock();
    </script>
</body>
</html>
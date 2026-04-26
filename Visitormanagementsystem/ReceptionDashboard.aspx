<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReceptionDashboard.aspx.cs" Inherits="Visitormanagementsystem.ReceptionDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reception Dashboard | VMS Dark</title>
    <style>
        /* Base Reset & Full Height */
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background: #0f172a; 
            font-family: 'Segoe UI', Roboto, sans-serif;
            color: #f8fafc;
        }

        form {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 240px;
            background: #111827;
            color: white;
            padding-top: 20px;
            position: fixed;
            height: 100vh;
            z-index: 100;
            transition: 0.3s;
            border-right: 1px solid #1e293b;
        }

        .sidebar h2 { text-align: center; color: #3b82f6; margin-bottom: 30px; letter-spacing: 1px; }
        .sidebar a {
            display: block;
            padding: 15px 25px;
            color: #94a3b8;
            text-decoration: none;
            transition: 0.3s;
        }
        .sidebar a:hover { background: #1e293b; color: white; border-left: 4px solid #3b82f6; }

        /* Content Wrapper */
        .content-wrapper {
            flex: 1;
            margin-left: 240px;
            display: flex;
            flex-direction: column;
            transition: 0.3s;
        }

        /* Header */
        .header {
            height: 65px;
            background: rgba(15, 23, 42, 0.9);
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            border-bottom: 1px solid #1e293b;
        }

        .logout-btn {
            background: #ef4444;
            border: none;
            padding: 8px 18px;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s;
        }
        .logout-btn:hover { background: #dc2626; transform: scale(1.05); }

        /* Main Content */
        .main {
            padding: 30px;
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        /* Stats Grid - 3 Columns for Reception */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .stat-card {
            padding: 30px;
            border-radius: 20px;
            color: white;
            text-align: center;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.3);
            cursor: pointer;
            transition: 0.3s;
            border: 1px solid rgba(255,255,255,0.05);
        }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.4); }
        
        .total { background: linear-gradient(135deg, #6366f1, #8b5cf6); }
        .today { background: linear-gradient(135deg, #14b8a6, #0ea5e9); }
        .pending { background: linear-gradient(135deg, #f59e0b, #d97706); }

        .stat-card h3 { margin: 0; font-size: 14px; text-transform: uppercase; opacity: 0.8; }
        .stat-card h1 { margin: 10px 0 0 0; font-size: 40px; }

        /* Action Grid */
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .action-card {
            background: #1e293b;
            border: 1px solid #334155;
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            cursor: pointer;
            transition: 0.3s;
        }
        .action-card:hover { background: #334155; border-color: #3b82f6; transform: translateY(-3px); }
        .action-card h3 { color: #3b82f6; margin-bottom: 5px; }
        .action-card p { color: #94a3b8; margin: 0; font-size: 14px; }

        /* Info Section to fill empty space */
        .info-box {
            background: rgba(30, 41, 59, 0.5);
            border: 1px solid #334155;
            border-radius: 15px;
            padding: 30px;
            flex: 1; /* Fills remaining height */
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        .info-box h4 { color: #3b82f6; margin-bottom: 10px; font-size: 18px; }
        .info-box p { color: #94a3b8; max-width: 400px; margin: 0; }

        /* Responsive Breakpoints */
        @media (max-width: 992px) {
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .total { grid-column: span 2; }
        }

        @media (max-width: 768px) {
            .sidebar { width: 0; overflow: hidden; border: none; }
            .content-wrapper { margin-left: 0; }
            .header { padding: 0 15px; }
            .actions-grid { grid-template-columns: 1fr; }
            .stats-grid { grid-template-columns: 1fr; }
            .total { grid-column: span 1; }
        }
    </style>
</head>

<body>
<form runat="server">
 
    <div class="sidebar">
        <h2>VMS</h2>
        <a href="ReceptionDashboard.aspx">🏠 Dashboard</a>
        <a href="ReceptionVisitorEntry.aspx">➕ Add Visitor</a>
        <a href="ReceptionViewVisitors.aspx">👁 View Visitors</a>
    </div>
 
    <div class="content-wrapper">
        <div class="header">
            <div><b>RECEPTION PORTAL</b></div>
            <div>
                Welcome, <b><asp:Label ID="lblUser" runat="server" ForeColor="#3b82f6"></asp:Label></b>
                &nbsp;&nbsp;
                <asp:Button ID="btnLogout" runat="server" Text="Logout"
                    CssClass="logout-btn" OnClick="btnLogout_Click"/>
            </div>
        </div>

        <div class="main">
            <div class="stats-grid">
               <div class="stat-card total" onclick="window.location='ReceptionViewVisitors.aspx?filter=total'">
                    <h3>Total Visitors</h3>
                    <h1><asp:Label ID="lblTotal" runat="server"></asp:Label></h1>
                </div>

               <div class="stat-card today" onclick="window.location='ReceptionViewVisitors.aspx?filter=today'">
                    <h3>Today's Entries</h3>
                    <h1><asp:Label ID="lblToday" runat="server"></asp:Label></h1>
                </div>

               <div class="stat-card pending" onclick="window.location='ReceptionViewVisitors.aspx?filter=pending'">
                    <h3>Awaiting Approval</h3>
                    <h1><asp:Label ID="lblPending" runat="server"></asp:Label></h1>
                </div>
            </div>
             
            <div class="actions-grid">
                <div class="action-card" onclick="window.location='ReceptionVisitorEntry.aspx'">
                    <h3>➕ Add Visitor</h3>
                    <p>Start a new visitor registration</p>
                </div>

                <div class="action-card" onclick="window.location='ReceptionViewVisitors.aspx'">
                    <h3>👁 View Visitors</h3>
                    <p>Access and search visitor logs</p>
                </div>
            </div>

            <div class="info-box">
                <h4>Receptionist Workspace</h4>
                <p>Use this dashboard to monitor incoming guests and manage quick check-ins. All records are synced in real-time with the central database.</p>
            </div>
        </div>
    </div>

</form>
</body>
</html>
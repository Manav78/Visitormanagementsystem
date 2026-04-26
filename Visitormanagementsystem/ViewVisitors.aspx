<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewVisitors.aspx.cs" Inherits="Visitormanagementsystem.ViewVisitors" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Visitors | VMS Dark</title>
    <style>
        /* Base Reset & Theme */
        html, body {
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: #0f172a; 
            font-family: 'Segoe UI', Roboto, sans-serif;
            color: #f8fafc;
        }

        form { display: flex; min-height: 100vh; }

        /* Sidebar - Desktop */
        .sidebar {
            width: 220px;
            height: 100vh;
            background: #111827;
            position: fixed;
            color: white;
            padding-top: 20px;
            transition: 0.3s;
            z-index: 1000;
        }

        .sidebar h2 { text-align: center; color: #3b82f6; }

        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #94a3b8;
            text-decoration: none;
            transition: 0.3s;
        }

        .sidebar a:hover { background: #1e293b; color: white; border-left: 4px solid #3b82f6; }

        /* Header */
        .header {
            height: 65px;
            background: rgba(15, 23, 42, 0.9);
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            margin-left: 220px;
            border-bottom: 1px solid #1e293b;
            width: calc(100% - 220px);
            transition: 0.3s;
        }

        .logout-btn {
            background: #ef4444;
            border: none;
            padding: 8px 18px;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
        }

        /* Main Content Container */
        .main {
            margin-left: 220px;
            padding: 30px;
            flex: 1;
            transition: 0.3s;
        }

        /* Search Box Dark Styling */
        .search-box {
            display: flex;
            gap: 10px;
            align-items: center;
            margin-bottom: 25px;
            padding: 20px;
            border-radius: 15px;
            background: rgba(30, 41, 59, 0.7);
            border: 1px solid #334155;
            flex-wrap: wrap;
        }

        .search-input { flex: 1; min-width: 200px; }

        .input {
            width: 100%;
            padding: 12px;
            background: #0f172a;
            border: 1px solid #334155;
            border-radius: 8px;
            color: white;
            font-size: 14px;
        }

        .btn-search, .btn-reset {
            padding: 10px 20px;
            border-radius: 8px;
            border: none;
            color: white;
            cursor: pointer;
            font-weight: 600;
        }
        .btn-search { background: #2563eb; }
        .btn-reset { background: #475569; }

        /* Card & Table */
        .card {
            background: #1e293b;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.3);
            border: 1px solid #334155;
        }

        .filter-box { display: flex; gap: 10px; margin: 15px 0; flex-wrap: wrap; }
        
        .filter-btn {
            padding: 8px 18px;
            border: none;
            border-radius: 20px;
            background: #334155;
            color: #cbd5e1;
            cursor: pointer;
            transition: 0.3s;
        }

        .filter-btn:hover { background: #3b82f6; color: white; }

        /* GRIDVIEW STYLING */
        .table-responsive { width: 100%; overflow-x: auto; margin-top: 20px; }

        .table {
            width: 100%;
            border-collapse: collapse;
            color: #e2e8f0;
        }

        .table th {
            background: #0f172a;
            color: #3b82f6;
            padding: 15px;
            text-align: left;
            border-bottom: 2px solid #334155;
        }

        .table td { padding: 12px 15px; border-bottom: 1px solid #334155; }
        .table tr:hover { background: rgba(59, 130, 246, 0.05); }

        /* Status & Action Buttons */
        .btn_approve { background: #22c55e; color: white; border: none; padding: 6px 12px; border-radius: 15px; cursor: pointer; }
        .btn_reject { background: #ef4444; color: white; border: none; padding: 6px 12px; border-radius: 15px; cursor: pointer; }
        .btn_checkout { background: #f59e0b; color: white; border: none; padding: 6px 12px; border-radius: 6px; cursor: pointer; }
        .btn_Print { background: #3b82f6; color: white; border: none; padding: 6px 12px; border-radius: 6px; cursor: pointer; }

        /* Special Hover for Reject Filter */
        #btnRejectedFilter:hover { background: #ef4444; transform: scale(1.05); }

        /* MOBILE ADJUSTMENTS */
        @media (max-width: 768px) {
            .sidebar { width: 0; overflow: hidden; }
            .header, .main { margin-left: 0; width: 100%; }
            .header { padding: 0 15px; font-size: 14px; }
            .search-box { flex-direction: column; align-items: stretch; }
            .main { padding: 15px; }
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

        <div class="content-wrapper" style="flex: 1; display: flex; flex-direction: column;">
            <div class="header">
                <div><b>ADMIN / VIEW VISITORS</b></div>
                <div>
                    Welcome, <b><asp:Label ID="lblAdmin" runat="server" ForeColor="#3b82f6"></asp:Label></b>
                    &nbsp;
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
                </div>
            </div>

            <div class="main">
                <div class="search-box">
                    <div class="search-input">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="input" Placeholder="🔍 Search by Name or Phone"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-search" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnReset_Click" />
                </div>

                <div class="card">
                    <h2 style="margin-top:0;">Visitor Records</h2>
                    <div class="filter-box">
                        <asp:Button ID="btnTotal" runat="server" Text="Total" CssClass="filter-btn" OnClick="btnTotal_Click" />
                        <asp:Button ID="btnToday" runat="server" Text="Today" CssClass="filter-btn" OnClick="btnToday_Click" />
                        <asp:Button ID="btnPending" runat="server" Text="Pending" CssClass="filter-btn" OnClick="btnPending_Click" />
                        <asp:Button ID="btnApproved" runat="server" Text="Approved" CssClass="filter-btn" OnClick="btnApproved_Click" />
                        <asp:Button ID="btnRejectedFilter" runat="server" Text="Rejected" CssClass="filter-btn" OnClick="btnRejectedFilter_Click" />
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false"
                            CssClass="table" DataKeyNames="VisitID"
                            OnRowCommand="GridView1_RowCommand" OnRowDataBound="GridView1_RowDataBound">
                            <Columns>
                                <asp:BoundField DataField="VisitID" HeaderText="ID" />
                                <asp:BoundField DataField="FullName" HeaderText="Name" />
                                <asp:BoundField DataField="PhoneNumber" HeaderText="Phone" />
                                <asp:BoundField DataField="Purpose" HeaderText="Purpose" />
                                <asp:BoundField DataField="WhomToMeet" HeaderText="Meet Person" />
                                <asp:BoundField DataField="status" HeaderText="Status" />
                                <asp:BoundField DataField="CheckInTime" HeaderText="In Time" />
                                <asp:BoundField DataField="CheckOutTime" HeaderText="Out Time" />
                                
                                <asp:TemplateField HeaderText="Approve">
                                    <ItemTemplate>
                                        <asp:Button ID="btnapprove" runat="server" Text="Approve" CommandName="Approve"
                                            CommandArgument="<%# Container.DataItemIndex %>" CssClass="btn_approve"
                                            OnClientClick="return confirm('Approve this visitor?');" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Reject">
                                    <ItemTemplate>
                                        <asp:Button ID="btnreject" runat="server" Text="Reject" CommandName="Reject"
                                            CommandArgument="<%# Container.DataItemIndex %>" CssClass="btn_reject"
                                            OnClientClick="return confirm('Reject this visitor?');" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Checkout">
                                    <ItemTemplate>
                                        <asp:Button ID="btnCheckout" runat="server" Text="Check-Out" CommandName="Checkout"
                                            CommandArgument="<%# Container.DataItemIndex %>" CssClass="btn_checkout"
                                            OnClientClick="return confirm('Confirm Check-Out?');" />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Print">
                                    <ItemTemplate>
                                        <asp:Button ID="btnPrint" runat="server" Text="Print" CommandName="Print"
                                            CommandArgument="<%# Container.DataItemIndex %>" CssClass="btn_Print"
                                            OnClientClick="return confirm('Print visitor pass?');" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
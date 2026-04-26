<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReceptionViewVisitors.aspx.cs" Inherits="Visitormanagementsystem.ReceptionViewVisitors" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Reception View Visitors | VMS</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background: #0f172a;
            font-family: 'Segoe UI', sans-serif;
            color: #f8fafc;
        }

        form {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 240px;
            background: #111827;
            position: fixed;
            height: 100vh;
            border-right: 1px solid #1e293b;
            z-index: 100;
        }

            .sidebar h2 {
                text-align: center;
                color: #3b82f6;
                margin: 30px 0;
            }

            .sidebar a {
                display: block;
                padding: 15px 25px;
                color: #94a3b8;
                text-decoration: none;
                transition: 0.3s;
            }

                .sidebar a:hover {
                    background: #1e293b;
                    color: white;
                    border-left: 4px solid #3b82f6;
                }

        .content-wrapper {
            flex: 1;
            margin-left: 240px;
            display: flex;
            flex-direction: column;
        }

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
        }

        .main {
            padding: 30px;
            flex: 1;
        }

        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
            background: rgba(30, 41, 59, 0.7);
            padding: 20px;
            border-radius: 15px;
            border: 1px solid #334155;
        }

        .input {
            flex: 1;
            padding: 12px;
            background: #0f172a;
            border: 1px solid #334155;
            border-radius: 8px;
            color: white;
        }

        .btn-search {
            background: #2563eb;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
        }

        .btn-reset {
            background: #475569;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
        }

        .card {
            background: #1e293b;
            padding: 25px;
            border-radius: 15px;
            border: 1px solid #334155;
        }

        .filter-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .filter-btn {
            padding: 8px 18px;
            border-radius: 20px;
            border: none;
            background: #334155;
            color: #f1f5f9;
            cursor: pointer;
        }

            .filter-btn:hover {
                background: #3b82f6;
            }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .grid-view {
            width: 100%;
            border-collapse: collapse;
            color: #e2e8f0;
            text-align: center;
        }

            .grid-view th {
                background: #0f172a;
                color: #3b82f6;
                padding: 12px;
                border-bottom: 2px solid #334155;
            }

            .grid-view td {
                padding: 12px;
                border-bottom: 1px solid #334155;
            }

        .btn_checkout {
            background: #f59e0b;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
            margin-right: 5px;
        }

        .btn_print {
            background: #3b82f6;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>VMS</h2>
            <a href="ReceptionDashboard.aspx">🏠 Dashboard</a>
            <a href="ReceptionVisitorEntry.aspx">➕ Add Visitor</a>
            <a href="ReceptionViewVisitors.aspx">👁 View Visitors</a>
        </div>

        <div class="content-wrapper">
            <div class="header">
                <div><b>RECEPTION / RECORDS</b></div>
                <div>
                    Welcome, <b>
                        <asp:Label ID="lblAdmin" runat="server" ForeColor="#3b82f6"></asp:Label></b>
                    &nbsp;&nbsp;
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" CausesValidation="false" />
                </div>
            </div>

            <div class="main">
                <div class="search-box">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="input" Placeholder="🔍 Search by Name or Phone"></asp:TextBox>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-search" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnReset_Click" />
                </div>

                <div class="card">
                    <div class="filter-box">
                        <asp:Button ID="btnTotal" runat="server" Text="Total" CssClass="filter-btn" OnClick="btnTotal_Click" />
                        <asp:Button ID="btnToday" runat="server" Text="Today" CssClass="filter-btn" OnClick="btnToday_Click" />
                        <asp:Button ID="btnPending" runat="server" Text="Pending" CssClass="filter-btn" OnClick="btnPending_Click" />
                        <asp:Button ID="btnApproved" runat="server" Text="Approved" CssClass="filter-btn" OnClick="btnApproved_Click" />
                        <asp:Button ID="btnRejectedFilter" runat="server" Text="Rejected" CssClass="filter-btn" OnClick="btnRejectedFilter_Click" />
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false"
                            CssClass="grid-view" DataKeyNames="VisitID"
                            OnRowCommand="GridView1_RowCommand" OnRowDataBound="GridView1_RowDataBound">
                            <Columns>
                                <asp:BoundField DataField="VisitID" HeaderText="ID" />
                                <asp:BoundField DataField="FullName" HeaderText="Name" />
                                <asp:BoundField DataField="PhoneNumber" HeaderText="Phone" />
                                <asp:BoundField DataField="Purpose" HeaderText="Purpose" />
                                <asp:BoundField DataField="WhomToMeet" HeaderText="Meet Person" />
                                <asp:BoundField DataField="CheckInTime" HeaderText="In Time" DataFormatString="{0:dd-MM HH:mm}" />
                                <asp:BoundField DataField="CheckOutTime" HeaderText="Out Time" DataFormatString="{0:dd-MM HH:mm}" />
                                <asp:BoundField DataField="Status" HeaderText="Status" />
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:Button ID="btnCheckout" runat="server" Text="Out" CommandName="Checkout"
                                            CommandArgument="<%# Container.DataItemIndex %>" CssClass="btn_checkout"
                                            OnClientClick="return confirm('Confirm Check-Out?');" />
                                        <asp:Button ID="btnPrint" runat="server" Text="Print" CommandName="Print"
                                            CommandArgument="<%# Container.DataItemIndex %>" CssClass="btn_print" />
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

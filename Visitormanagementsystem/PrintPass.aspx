<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintPass.aspx.cs" Inherits="Visitormanagementsystem.PrintPass" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Visitor Pass</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: #e5e7eb; 
            margin: 0; 
            padding: 20px; 
            display: flex; 
            flex-direction: column; 
            align-items: center; 
        }

        .Pass { 
            width: 380px; /* Optimized width for better alignment */
            background: white; 
            border-radius: 20px; 
            box-shadow: 0 15px 35px rgba(0,0,0,0.1); 
            overflow: hidden; 
            border: 1px solid #d1d5db;
        }

        .header { 
            background: #1e3a8a; 
            color: white; 
            padding: 20px; 
            text-align: center;
        }

        .header h2 { margin: 0; font-size: 22px; text-transform: uppercase; letter-spacing: 1px; }
        .header p { margin: 5px 0 0; font-size: 12px; opacity: 0.8; }

        .content { 
            padding: 25px; 
            display: flex; 
            flex-direction: column; 
            align-items: center; 
        }

        /* Fixed Image Circle and Squashing */
        .visitor-photo {
            width: 125px;
            height: 125px;
            border-radius: 50%; 
            object-fit: cover; /* Prevents squashing */
            object-position: center;
            border: 4px solid #f3f4f6;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            margin-bottom: 25px;
            display: block;
        }

        .info-container {
            width: 100%;
            margin-top: 5px;
        }

        /* Grid alignment to ensure labels and text are perfectly lined up */
        .detail { 
            display: grid;
            grid-template-columns: 115px 1fr; 
            gap: 10px;
            margin-bottom: 12px; 
            font-size: 14px; 
            color: #4b5563;
            border-bottom: 1px solid #f3f4f6;
            padding-bottom: 5px;
            text-align: left;
        }

        .detail b { color: #111827; font-weight: 600; }
        .detail span { color: #1f2937; word-break: break-all; }

        .status-badge { 
            margin-top: 20px; 
            padding: 6px 20px; 
            border-radius: 50px; 
            background: #dcfce7; 
            color: #166534; 
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
            display: inline-block;
        }

        .print-btn {
            display: block; 
            margin: 30px auto;
            padding: 12px 35px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
            transition: 0.3s;
        }

        .print-btn:hover { background: #1d4ed8; transform: translateY(-2px); }

        @media print {
            body { background: white; padding: 0; }
            .Pass { box-shadow: none; border: 1px solid #ddd; margin: 0 auto; }
            .print-btn { display: none; }
        }
    </style>
    <script>function printPage() { window.print(); }</script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="Pass">
            <div class="header">
                <h2>Visitor Pass</h2>
                <p>Visitor Management System</p>
            </div>
            
            <div class="content">
                <asp:Image ID="imgVisitor" runat="server" CssClass="visitor-photo" ImageUrl="~/Images/default-user.png" />
                
                <div class="info-container">
                    <div class="detail"><b>Name:</b> <span><asp:Label ID="lblName" runat="server" /></span></div>
                    <div class="detail"><b>Phone:</b> <span><asp:Label ID="lblPhone" runat="server" /></span></div>
                    <div class="detail"><b>Purpose:</b> <span><asp:Label ID="lblPurpose" runat="server" /></span></div>
                    <div class="detail"><b>Meeting With:</b> <span><asp:Label ID="lblMeet" runat="server" /></span></div>
                    <div class="detail"><b>Check-In:</b> <span><asp:Label ID="lblIn" runat="server" /></span></div>
                    <div class="detail"><b>Check-Out:</b> <span><asp:Label ID="lblOut" runat="server" /></span></div>
                </div>

                <div class="status-badge">
                    <asp:Label ID="lblStatus" runat="server" Text="PENDING"></asp:Label>
                </div>
            </div>
        </div>
        
        <button type="button" class="print-btn" onclick="printPage()">Print Pass</button>
    </form>
</body>
</html>
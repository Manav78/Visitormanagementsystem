<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ReceptionVisitorEntry.aspx.cs" Inherits="Visitormanagementsystem.ReceptionVisitorEntry" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Add Visitor</title>
    <style>
        /* BASE THEME - Keeping your structure, updating colors */
        body {
            margin: 0;
            font-family: 'Segoe UI';
            background: #0f172a url('Images/vms.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #f8fafc;
            min-height: 100vh;
        }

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
            color: white;
            text-decoration: none;
        }

        .sidebar a:hover { background: #374151; }

        .header {
            margin-left: 220px;
            padding: 15px 25px;
            background: rgba(15, 23, 42, 0.85); /* Darkened header */
            border-bottom: 1px solid #1e293b;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: 0.3s;
        }

        .logout-btn {
            background: #ef4444;
            border: none;
            padding: 8px 15px;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }

        .main {
            margin-left: 220px;
            padding: 40px;
            transition: 0.3s;
        }

        /* CARD STYLING */
        .card {
            max-width: 800px;
            margin: auto;
            background: rgba(30, 41, 59, 0.95); /* Dark theme card */
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.4);
            border: 1px solid #334155;
        }

        .card h2 { margin-bottom: 20px; color: #f8fafc; text-align: center;}

        /* FORM GRID - Responsive friendly */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            column-gap: 30px;
            row-gap: 25px;
        }

        .form-group {
            position: relative;
            margin-bottom: 5px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 14px 12px;
            border: 1px solid #334155;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
            background: #0f172a; /* Dark inputs */
            color: white;
            box-sizing: border-box;
        }

        .form-group label {
            position: absolute;
            top: -8px;
            left: 10px;
            color: #3b82f6;
            font-size: 12px;
            transition: 0.3s;
            background: #1e293b; /* Matches card bg */
            padding: 0 5px;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #2563eb;
            box-shadow: 0 0 8px rgba(37,99,235,0.3);
        }

        .full { grid-column: span 2; }

        .btn {
            grid-column: span 2;
            padding: 12px;
            background: linear-gradient(45deg, #2563eb, #1e40af);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            transition: 0.3s;
            font-weight: bold;
        }

        .btn:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(37,99,235,0.4); }

        /* Error and Msg Styling */
        .msg { margin-top: 10px; color: #22c55e; display: block; text-align: center; }
        .error { color: #f87171; font-size: 12px; display: block; }

        /* RESPONSIVE MEDIA QUERIES */
        @media (max-width: 768px) {
            .sidebar { width: 0; overflow: hidden; }
            .header, .main { margin-left: 0; }
            .form-grid { grid-template-columns: 1fr; }
            .full, .btn { grid-column: span 1; }
            .card { padding: 20px; }
        }

        /* POPUP THEME adjustment */
        .popup {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.8);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .popup-content {
            background: #1e293b;
            color: white;
            padding: 30px 40px;
            border-radius: 15px;
            text-align: center;
            border: 1px solid #334155;
        }

        .checkmark { font-size: 50px; color: #22c55e; }

        /* Camera Controls */
        #btnCapture, #btnRetake {
            padding: 10px 20px;
            background: #334155;
            color: white;
            border: 1px solid #475569;
            border-radius: 8px;
            cursor: pointer;
        }
    </style>

    <script>
        function confirmSave() { return confirm("Are you sure you want to save this visitor?"); }
        let video, canvas, preview, btnCapture, btnRetake;

        document.addEventListener("DOMContentLoaded", function () {
            video = document.getElementById("video");
            canvas = document.getElementById("canvas");
            preview = document.getElementById("preview");
            btnCapture = document.getElementById("btnCapture");
            btnRetake = document.getElementById("btnRetake");
            startCamera();
            btnCapture.onclick = capturePhoto;
            btnRetake.onclick = retakePhoto;

            const ddl = document.getElementById('<%= ddlIDType.ClientID %>');
            const txt = document.getElementById('<%= txtIDNumber.ClientID %>');

            ddl.addEventListener("change", function () {
                txt.value = "";
                if (ddl.value === "Aadhar") { txt.maxLength = 12; txt.placeholder = "12 digit Aadhar"; }
                else if (ddl.value === "PAN") { txt.maxLength = 10; txt.placeholder = "ABCDE1234F"; }
                else if (ddl.value === "Driving Licence") { txt.maxLength = 15; txt.placeholder = "DL Number"; }
            });

            txt.addEventListener("input", function () {
                if (ddl.value === "Aadhar") { txt.value = txt.value.replace(/\D/g, ''); }
                if (ddl.value === "PAN") { txt.value = txt.value.toUpperCase(); }
            });
        });

        function startCamera() {
            navigator.mediaDevices.getUserMedia({ video: true })
                .then(function (stream) { video.srcObject = stream; video.play(); })
                .catch(function () { console.log("Camera Error"); });
        }

        function capturePhoto() {
            let ctx = canvas.getContext("2d");
            ctx.drawImage(video, 0, 0, canvas.width, canvas.height);
            let imageData = canvas.toDataURL("image/png");
            preview.src = imageData;
            preview.style.display = "block";
            video.style.display = "none";
            document.getElementById('<%= hiddenImage.ClientID %>').value = imageData;
            btnCapture.style.display = "none";
            btnRetake.style.display = "inline-block";
        }

        function retakePhoto() {
            preview.style.display = "none";
            video.style.display = "block";
            document.getElementById('<%= hiddenImage.ClientID %>').value = "";
            btnCapture.style.display = "inline-block";
            btnRetake.style.display = "none";
        }

        function showSuccessPopup() {
            let popup = document.getElementById("successPopup");
            let sound = document.getElementById("successSound");
            popup.style.display = "flex";
            if (sound) { sound.play().catch(() => { }); }
            setTimeout(function () { popup.style.display = "none"; }, 2500);
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>VMS</h2>
            <a href="ReceptionDashboard.aspx">🏠 Dashboard</a>
            <a href="ReceptionVisitorEntry.aspx">➕ Add Visitor</a>
            <a href="ReceptionViewVisitors.aspx">👁 View Visitors</a>
        </div>

        <div class="header">
            <div><b>Visitor Management System</b></div>
            <div>
                Welcome, <asp:Label ID="lblAdmin" runat="server"></asp:Label>
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" CausesValidation="false" style="margin-left: 10px;" />
            </div>
        </div>

        <div class="main">
            <div class="card">
                <h2>Add Visitor</h2>
                <div class="form-grid">
                    <div class="form-group">
                        <asp:TextBox ID="txtName" runat="server" placeholder=" "></asp:TextBox>
                        <label>Full Name</label>
                        <asp:RequiredFieldValidator ControlToValidate="txtName" ErrorMessage="* Name required" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:TextBox ID="txtPhone" TextMode="Phone" runat="server" MaxLength="10" placeholder=" "></asp:TextBox>
                        <label>Phone Number</label>
                        <asp:RequiredFieldValidator ControlToValidate="txtPhone" ErrorMessage="* Phone required" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:TextBox ID="txtEmail" TextMode="Email" runat="server" placeholder=" "></asp:TextBox>
                        <label>Email</label>
                        <asp:RequiredFieldValidator ControlToValidate="txtEmail" ErrorMessage="* Email required" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:TextBox ID="txtCompany" runat="server" placeholder=" "></asp:TextBox>
                        <label>Company Name</label>
                    </div>

                    <div class="form-group">
                        <asp:DropDownList ID="ddlGender" runat="server">
                            <asp:ListItem Text="Select Gender" Value="" />
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Female</asp:ListItem>
                            <asp:ListItem>Other</asp:ListItem>
                        </asp:DropDownList>
                        <label>Gender</label>
                        <asp:RequiredFieldValidator ControlToValidate="ddlGender" InitialValue="" ErrorMessage="* Select gender" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:TextBox ID="txtVehicle" runat="server" placeholder=" "></asp:TextBox>
                        <label>Vehicle Number</label>
                    </div>

                    <div class="form-group">
                        <asp:DropDownList ID="ddlIDType" runat="server">
                            <asp:ListItem Text="Select ID Type" Value="" />
                            <asp:ListItem Text="Aadhar" Value="Aadhar" />
                            <asp:ListItem Text="PAN" Value="PAN" />
                            <asp:ListItem Text="Driving Licence" Value="Driving Licence" />
                        </asp:DropDownList>
                        <label>Select ID Type</label>
                        <asp:RequiredFieldValidator ControlToValidate="ddlIDType" InitialValue="" ErrorMessage="* Select ID type" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:TextBox ID="txtIDNumber" runat="server" placeholder=" "></asp:TextBox>
                        <label>ID Number</label>
                        <asp:RequiredFieldValidator ControlToValidate="txtIDNumber" ErrorMessage="* ID number required" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group full">
                        <asp:TextBox ID="txtPurpose" runat="server" placeholder=" "></asp:TextBox>
                        <label>Purpose Of Visit</label>
                        <asp:RequiredFieldValidator ControlToValidate="txtPurpose" ErrorMessage="* Purpose required" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group full">
                        <asp:DropDownList ID="ddlWhomToMeet" runat="server">
                            <asp:ListItem Text="-- Select Person --" Value="" />
                        </asp:DropDownList>
                        <label>Whom To Meet</label>
                        <asp:RequiredFieldValidator ControlToValidate="ddlWhomToMeet" ErrorMessage="* Required" CssClass="error" runat="server" Display="Dynamic" />
                    </div>

                    <div class="form-group full">
                        <asp:TextBox ID="txtRemarks" runat="server" placeholder=" "></asp:TextBox>
                        <label>Remarks</label>
                    </div>

                    <div class="form-group full" style="text-align:center; padding: 20px; background: #1e293b; border-radius: 10px; border: 1px dashed #475569;">
                        <video id="video" width="260" height="200" autoplay muted playsinline style="border-radius:10px; background: black;"></video>
                        <canvas id="canvas" width="260" height="200" style="display:none;"></canvas>
                        <img id="preview" width="260" height="200" style="display:none; border-radius:10px; margin: auto;" />
                        <br /><br />
                        <button type="button" id="btnCapture">📸 Capture</button> 
                        <button type="button" id="btnRetake" style="display:none;">🔄 Retake</button>
                        <asp:HiddenField ID="hiddenImage" runat="server" />
                        <div style="margin-top: 10px; color: #94a3b8; font-size: 12px;">Visitor Photo</div>
                    </div>

                    <asp:Button ID="btnSave" runat="server" Text="Save Visitor" CssClass="btn" OnClick="btnSave_Click" OnClientClick="return confirmSave();" CausesValidation="true" />
                </div>
                <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
                <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>
            </div>
        </div>

        <div id="successPopup" class="popup">
            <div class="popup-content">
                <div class="checkmark">✔</div>
                <h2>Success!</h2>
                <p>Visitor saved successfully</p>
            </div>
        </div>
        <audio id="successSound"><source src="https://www.soundjay.com/buttons/sounds/button-3.mp3" type="audio/mpeg"></audio>
    </form>
</body>
</html>
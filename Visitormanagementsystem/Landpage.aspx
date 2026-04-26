<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Landpage.aspx.cs" Inherits="Visitormanagementsystem.Landpage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Welcome | Visitor Management System</title>

    <style>
        /* 1. RESET & BASE HEIGHT */
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background: #0f172a url('Images/vms.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }

        /* 2. THE STICKY FOOTER LOGIC */
        form {
            display: flex;
            flex-direction: column;
            min-height: 100vh; /* Forces form to be at least the height of the screen */
            margin: 0;
        }

        /* 3. NAVBAR */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 5%;
            background: rgba(15, 23, 42, 0.8);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            z-index: 10;
        }

        .logo {
            font-size: 26px;
            font-weight: 800;
            letter-spacing: 2px;
            color: #3b82f6;
        }

        .login-btn {
            background: linear-gradient(45deg, #2563eb, #1e40af);
            padding: 10px 25px;
            border-radius: 10px;
            text-decoration: none;
            color: white;
            font-weight: 600;
            transition: 0.3s;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(37, 99, 235, 0.4);
        }

        /* 4. MAIN CONTAINER (The 'Spring' that pushes footer down) */
        .container {
            flex: 1; /* This expands to fill all available space */
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .card {
            text-align: center;
            padding: 50px 30px;
            width: 100%;
            max-width: 550px;
            border-radius: 24px;
            background: rgba(30, 41, 59, 0.75);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.6);
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .title {
            font-size: clamp(28px, 5vw, 42px);
            font-weight: 800;
            margin-bottom: 15px;
            background: linear-gradient(to right, #60a5fa, #34d399);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .subtitle {
            color: #94a3b8;
            margin-bottom: 35px;
            font-size: 1.1rem;
            line-height: 1.6;
        }

        .btn-start {
            padding: 16px 40px;
            font-size: 18px;
            font-weight: 700;
            border: none;
            border-radius: 12px;
            background: #2563eb;
            color: white;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-start:hover {
            background: #1d4ed8;
            transform: scale(1.05);
            box-shadow: 0 15px 30px rgba(37, 99, 235, 0.4);
        }

        .features {
            margin-top: 35px;
            font-size: 14px;
            color: #64748b;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* 5. FOOTER (Stays at bottom) */
        .footer {
            padding: 20px;
            text-align: center;
            font-size: 13px;
            color: #64748b;
            background: rgba(15, 23, 42, 0.95);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        /* MOBILE OPTIMIZATIONS */
        @media (max-width: 600px) {
            .navbar { padding: 15px 20px; }
            .card { 
                padding: 40px 20px; 
                background: rgba(30, 41, 59, 0.9); 
                border-radius: 15px; 
                box-shadow: none; 
            }
            .container { align-items: flex-start; padding-top: 40px; }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        
        <div class="navbar">
            <div class="logo">VMS</div>
            <a href="LoginRegi.aspx" class="login-btn">Sign In</a>
        </div>

        <div class="container">
            <div class="card">
                <h1 class="title">Visitor Management System</h1>

                <p class="subtitle">
                    The smart, secure, and seamless way to monitor and manage guest access for your modern workspace.
                </p>

                <asp:Button ID="btnStart" runat="server"
                    Text="Get Started"
                    CssClass="btn-start"
                    OnClick="btnStart_Click" />

                <div class="features">
                    Tracking • Approval • Digital Logs
                </div>
            </div>
        </div>

        <div class="footer">
            © 2026 Visitor Management System | Built with ❤️ by Manav, Pritam & Jay
        </div>

    </form>
</body>
</html>
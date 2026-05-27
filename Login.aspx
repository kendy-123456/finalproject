<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="finals.Login" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

    <style>
        .auth-wrapper {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        .auth-card {
            background: #ffffff;
            border: 1px solid rgba(226, 232, 240, 0.8);
            border-radius: 24px;
            padding: 40px;
            width: 100%;
            max-width: 440px;
            box-shadow: 0 10px 25px -5px rgba(79, 70, 229, 0.05), 0 20px 25px -5px rgba(15, 23, 42, 0.05);
        }
        .auth-header { text-align: center; margin-bottom: 30px; }
        .auth-icon-shield {
            background: #e0e7ff; color: #4f46e5; width: 60px; height: 60px; 
            border-radius: 16px; display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.5rem; margin-bottom: 16px;
        }
        .auth-header h2 { font-size: 1.6rem; font-weight: 800; color: #0f172a; margin: 0; letter-spacing: -0.5px; }
        .auth-header p { color: #64748b; font-size: 0.92rem; margin: 6px 0 0 0; }

        .form-group { margin-bottom: 20px; position: relative; }
        .form-group label { display: block; font-weight: 600; margin-bottom: 8px; color: #334155; font-size: 0.88rem; }
        
        .input-container { position: relative; }
        .input-container i { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); color: #94a3b8; font-size: 1rem; }
        .form-control { 
            width: 100%; padding: 12px 16px 12px 46px; border: 1px solid #cbd5e1; 
            border-radius: 12px; font-size: 0.95rem; color: #0f172a; background-color: #ffffff;
            transition: all 0.2s ease;
        }
        .form-control:focus { outline: none; border-color: #4f46e5; box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.15); }

        .btn-submit-auth { 
            width: 100%; background: #4f46e5; color: white; border: none; padding: 14px; 
            border-radius: 12px; font-weight: 600; font-size: 1rem; cursor: pointer; 
            margin-top: 10px; display: flex; align-items: center; justify-content: center; gap: 8px;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2); transition: all 0.2s ease;
        }
        .btn-submit-auth:hover { background: #4338ca; transform: translateY(-1px); box-shadow: 0 6px 20px rgba(79, 70, 229, 0.3); }

        .alert-ui { padding: 12px 16px; border-radius: 12px; font-size: 0.88rem; margin-bottom: 20px; font-weight: 500; display: flex; align-items: center; gap: 8px; }
        .alert-danger { background: #fef2f2; color: #b91c1c; border: 1px solid #fee2e2; }
        .alert-success { background: #f0fdf4; color: #15803d; border: 1px solid #dcfce7; font-weight: 600; }
        
        .auth-footer { margin-top: 25px; font-size: 0.9rem; text-align: center; color: #64748b; border-top: 1px solid #f1f5f9; padding-top: 20px; }
        .auth-footer a { color: #4f46e5; font-weight: 600; text-decoration: none; }
        .auth-footer a:hover { text-decoration: underline; }
    </style>

    <div class="auth-wrapper">
        <div class="auth-card">
            
            <div class="auth-header">
                <div class="auth-icon-shield"><i class="fa-solid fa-lock"></i></div>
                <h2>Terminal Authentication</h2>
                <p>Provide your system keys to access your workspace node</p>
            </div>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" class="alert-ui alert-success">
                <i class="fa-solid fa-circle-check"></i> Account deployed! Authenticate credentials.
            </asp:Panel>
            
            <asp:Panel ID="pnlError" runat="server" Visible="false" class="alert-ui alert-danger">
                <i class="fa-solid fa-circle-exclamation"></i> <asp:Label ID="lblError" runat="server"></asp:Label>
            </asp:Panel>

            <div class="form-group">
                <label>Email Address</label>
                <div class="input-container">
                    <i class="fa-solid fa-envelope"></i>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="name@company.com" Required="true"></asp:TextBox>
                </div>
            </div>
            
            <div class="form-group">
                <label>Password Master-Key</label>
                <div class="input-container">
                    <i class="fa-solid fa-key"></i>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••" Required="true"></asp:TextBox>
                </div>
            </div>

            <asp:LinkButton ID="btnLogin" runat="server" CssClass="btn-submit-auth" OnClick="btnLogin_Click">
                <span>Sign In to Environment</span> <i class="fa-solid fa-arrow-right"></i>
            </asp:LinkButton>
            
            <div class="auth-footer">
                New network operator? <a href="Registration.aspx">Register profile node</a>
            </div>
        </div>
    </div>
</asp:Content>
<%@ Page Title="Registration" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="finals.Registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

    <style>
        /* RESET & BASE */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        .auth-wrapper {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            min-height: 85vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
            box-sizing: border-box;
        }
        .auth-card {
            background: #ffffff;
            border: 1px solid rgba(226, 232, 240, 0.8);
            border-radius: 24px;
            padding: 40px;
            width: 100%;
            max-width: 480px;
            box-shadow: 0 10px 25px -5px rgba(79, 70, 229, 0.05), 0 20px 25px -5px rgba(15, 23, 42, 0.05);
            box-sizing: border-box;
        }
        .auth-header { text-align: center; margin-bottom: 30px; }
        .auth-icon-user {
            background: #f3e8ff; color: #a855f7; width: 60px; height: 60px; 
            border-radius: 16px; display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.5rem; margin-bottom: 16px;
        }
        .auth-header h2 { font-size: 1.6rem; font-weight: 800; color: #0f172a; margin: 0; letter-spacing: -0.5px; }
        .auth-header p { color: #64748b; font-size: 0.92rem; margin: 6px 0 0 0; }

        /* FORM GROUPS */
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-weight: 600; margin-bottom: 8px; color: #334155; font-size: 0.88rem; }
        
        /* ----- FIXED CONTAINER: No overlap between icon and text ----- */
        .input-container { 
            position: relative; 
            width: 100%;
        }
        
        /* Icon stays on the left, but text will NEVER overlap because of padding */
        .input-container i { 
            position: absolute; 
            left: 14px; 
            top: 50%; 
            transform: translateY(-50%); 
            color: #94a3b8; 
            font-size: 1rem; 
            z-index: 2;
            width: 18px;      /* Fixed width for consistent alignment */
            text-align: center;
            pointer-events: none;
        }
        
        /* Base input style - the padding ensures text never touches the icon */
        .form-control { 
            width: 100%; 
            padding: 12px 16px 12px 42px !important;   /* Left padding creates safe zone for icon */
            border: 1px solid #cbd5e1; 
            border-radius: 12px; 
            font-size: 0.95rem; 
            color: #0f172a; 
            background-color: #ffffff;
            transition: all 0.2s ease; 
            appearance: none; 
            -webkit-appearance: none;
            box-sizing: border-box;
            display: block;
            line-height: 1.4;
        }
        
        /* Fix for select dropdowns: they need extra right padding for the custom arrow */
        select.form-control {
            padding: 12px 36px 12px 42px !important;   /* Right padding for select arrow, left for icon */
            cursor: pointer;
        }
        
        /* Special style for select container to add custom chevron (without overlapping text) */
        .select-container {
            position: relative;
        }
        
        .select-container::after {
            content: '\f107';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #64748b;
            pointer-events: none;
            z-index: 2;
            font-size: 0.9rem;
        }
        
        /* Remove default arrow in IE/Edge for cleaner look */
        select.form-control::-ms-expand {
            display: none;
        }
        
        /* Focus state enhancement */
        .form-control:focus { 
            outline: none; 
            border-color: #a855f7; 
            box-shadow: 0 0 0 4px rgba(168, 85, 247, 0.15); 
        }
        
        /* Fix potential issues with autofill background */
        .form-control:-webkit-autofill,
        .form-control:-webkit-autofill:focus {
            transition: background-color 600000s 0s, color 600000s 0s;
        }
        
        /* Buttons and alerts */
        .btn-submit-auth { 
            width: 100%; background: #a855f7; color: white; border: none; padding: 14px; 
            border-radius: 12px; font-weight: 600; font-size: 1rem; cursor: pointer; 
            margin-top: 10px; display: flex; align-items: center; justify-content: center; gap: 8px;
            box-shadow: 0 4px 12px rgba(168, 85, 247, 0.2); transition: all 0.2s ease;
            box-sizing: border-box;
            text-decoration: none;
        }
        .btn-submit-auth:hover { background: #9333ea; transform: translateY(-1px); box-shadow: 0 6px 20px rgba(168, 85, 247, 0.3); }

        .alert-ui { padding: 12px 16px; border-radius: 12px; font-size: 0.88rem; margin-bottom: 20px; font-weight: 500; display: flex; align-items: center; gap: 8px; box-sizing: border-box; }
        .alert-danger { background: #fef2f2; color: #b91c1c; border: 1px solid #fee2e2; }
        
        .auth-footer { margin-top: 25px; font-size: 0.9rem; text-align: center; color: #64748b; border-top: 1px solid #f1f5f9; padding-top: 20px; }
        .auth-footer a { color: #a855f7; font-weight: 600; text-decoration: none; }
        .auth-footer a:hover { text-decoration: underline; }
        
        /* Mobile responsiveness: ensure no overflow on small devices */
        @media (max-width: 500px) {
            .auth-card {
                padding: 28px 20px;
            }
            .form-control {
                font-size: 0.9rem;
                padding: 11px 14px 11px 40px !important;
            }
            select.form-control {
                padding: 11px 34px 11px 40px !important;
            }
            .input-container i {
                left: 12px;
            }
        }
        
        /* Ensure proper spacing in any context */
        input, select, textarea {
            font-family: inherit;
        }
    </style>

    <div class="auth-wrapper">
        <div class="auth-card">
            
            <div class="auth-header">
                <div class="auth-icon-user"><i class="fa-solid fa-user-gear"></i></div>
                <h2>Deploy Profile Node</h2>
                <p>Register a structural account profile to activate catalog nodes</p>
            </div>

            <asp:Panel ID="pnlError" runat="server" Visible="false" class="alert-ui alert-danger">
                <i class="fa-solid fa-circle-exclamation"></i> <asp:Label ID="lblError" runat="server"></asp:Label>
            </asp:Panel>

            <!-- FULL NAME -->
            <div class="form-group">
                <label>Full Name</label>
                <div class="input-container">
                    <i class="fa-solid fa-user"></i>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Juan Dela Cruz" Required="true"></asp:TextBox>
                </div>
            </div>
            
            <!-- EMAIL -->
            <div class="form-group">
                <label>Email Address</label>
                <div class="input-container">
                    <i class="fa-solid fa-envelope"></i>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="juan@company.com" Required="true"></asp:TextBox>
                </div>
            </div>
            
            <!-- PASSWORD -->
            <div class="form-group">
                <label>Password Security-Key</label>
                <div class="input-container">
                    <i class="fa-solid fa-key"></i>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Create strong password" Required="true"></asp:TextBox>
                </div>
            </div>
            
            <!-- MEMBERSHIP TIER - DROPDOWN with custom chevron (no overlap) -->
            <div class="form-group">
                <label>Corporate Membership Tier</label>
                <div class="input-container select-container">
                    <i class="fa-solid fa-award"></i>
                    <asp:DropDownList ID="ddlMembership" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Silver Tier Node (5% Account Discount)" Value="Silver"></asp:ListItem>
                        <asp:ListItem Text="Gold Tier Node (10% Account Discount)" Value="Gold"></asp:ListItem>
                        <asp:ListItem Text="Platinum Tier Node (15% Account Discount)" Value="Platinum"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <!-- REGISTER BUTTON -->
            <asp:LinkButton ID="btnRegister" runat="server" CssClass="btn-submit-auth" OnClick="btnRegister_Click">
                <span>Deploy Account Node</span> <i class="fa-solid fa-user-plus"></i>
            </asp:LinkButton>
            
            <div class="auth-footer">
                Already registered? <a href="Login.aspx">Access terminal matrix</a>
            </div>
        </div>
    </div>
</asp:Content>
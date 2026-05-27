<%@ Page Title="User Dashboard" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="finals.UserDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .dashboard-container { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; }
        @media (max-width: 768px) { .dashboard-container { grid-template-columns: 1fr; } }
        .welcome-card { background: linear-gradient(135deg, #4f46e5 0%, #3730a3 100%); color: white; padding: 30px; border-radius: 12px; margin-bottom: 20px; }
        .welcome-card h2 { font-size: 1.8rem; font-weight: 800; margin-bottom: 5px; }
        .tier-badge { display: inline-block; background: rgba(255,255,255,0.2); padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 0.85rem; margin-top: 10px; }
        .profile-panel { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 25px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; font-weight: 600; margin-bottom: 6px; font-size: 0.9rem; color: #475569; }
        .action-links { display: flex; gap: 15px; margin-top: 20px; }
    </style>

    <div class="dashboard-container">
        <!-- LEFT SIDE: USER INFO & ACTIONS -->
        <div>
            <div class="welcome-card">
                <h2>Mabuhay, <asp:Label ID="lblWelcomeName" runat="server" Text="User"></asp:Label>!</h2>
                <p>Welcome to your Central Account Management Node.</p>
                <div class="tier-badge"><i class="fa-solid fa-award"></i> <asp:Label ID="lblTier" runat="server" Text="Silver Member"></asp:Label> (<asp:Label ID="lblDiscount" runat="server" Text="5%"></asp:Label> Off)</div>
            </div>

            <h3>System Access Links</h3>
            <p style="color: #64748b; margin-bottom: 15px;">Navigate seamlessly through your account tools:</p>
            <div class="action-links">
                <a href="Shop.aspx" class="btn-modern" style="text-decoration:none;"><i class="fa-solid fa-store"></i> Go to Shop Catalog</a>
                <a href="OrderHistory.aspx" class="btn-modern" style="background:#64748b; text-decoration:none;"><i class="fa-solid fa-clock-rotate-left"></i> View Order History</a>
            </div>
        </div>

        <!-- RIGHT SIDE: PROFILE MANAGER (CHANGE PASSWORD) -->
        <div class="profile-panel">
            <h3 style="margin-bottom: 5px;"><i class="fa-solid fa-user-shield" style="color:#4f46e5;"></i> Profile Security Manager</h3>
            <p style="color:#64748b; font-size:0.88rem; margin-bottom:20px;">Modify your system authorization security key below.</p>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" Style="background:#f0fdf4; color:#16a34a; padding:12px; border-radius:8px; margin-bottom:15px; font-weight:600; font-size:0.9rem;">
                <i class="fa-solid fa-circle-check"></i> Security key overwritten and updated successfully!
            </asp:Panel>
            <asp:Panel ID="pnlError" runat="server" Visible="false" Style="background:#fef2f2; color:#dc2626; padding:12px; border-radius:8px; margin-bottom:15px; font-weight:600; font-size:0.9rem;">
                <i class="fa-solid fa-circle-xmark"></i> <asp:Label ID="lblError" runat="server"></asp:Label>
            </asp:Panel>

            <div class="form-group">
                <label>Current Password</label>
                <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" placeholder="Enter current password"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>New Secure Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" placeholder="Minimum 6 characters"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Confirm New Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Re-type new password"></asp:TextBox>
            </div>
            
            <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Security Key" CssClass="btn-modern" Style="width:100%; margin-top:10px;" OnClick="btnUpdatePassword_Click" />
        </div>
    </div>
</asp:Content>
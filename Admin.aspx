<%@ Page Title="Admin Terminal Console" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="finals.Admin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        :root {
            --neon-blue: #3a86ff;
            --neon-purple: #8338ec;
            --neon-emerald: #06d6a0;
            --neon-amber: #ffb703;
            --slate-dark: #0f172a;
            --slate-muted: #64748b;
        }

        .admin-wrapper {
            margin-top: 30px;
            display: grid;
            grid-template-columns: 250px 1fr;
            gap: 30px;
        }

        @media (max-width: 992px) {
            .admin-wrapper { grid-template-columns: 1fr; }
        }

        .admin-sidebar {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px;
            display: flex;
            flex-direction: column;
            gap: 8px;
            height: fit-content;
            box-shadow: 0 4px 15px rgba(0,0,0,0.01);
        }

        .nav-tab-btn {
            background: transparent;
            border: none;
            text-align: left;
            padding: 14px 18px;
            border-radius: 10px;
            font-weight: 700;
            color: var(--slate-muted);
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 0.95rem;
            transition: all 0.2s;
            width: 100%;
        }
        .nav-tab-btn:hover {
            background: #f8fafc;
            color: var(--slate-dark);
        }
        .nav-tab-btn.active-tab {
            background: var(--slate-dark);
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.15);
        }

        .admin-panel-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.02);
            min-height: 500px;
        }

        .panel-heading {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--slate-dark);
            margin-top: 0;
            margin-bottom: 25px;
            border-bottom: 2px solid #f1f5f9;
            padding-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }
        .input-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .input-group label {
            font-size: 0.85rem;
            font-weight: 700;
            color: var(--slate-muted);
            text-transform: uppercase;
        }
        .form-control-node {
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 600;
            transition: border 0.2s;
        }
        .form-control-node:focus {
            border-color: var(--neon-blue);
            outline: none;
        }

        .btn-action-core {
            border: none; padding: 12px 24px; border-radius: 8px; font-weight: 700; cursor: pointer;
            display: inline-flex; align-items: center; gap: 8px; font-size: 0.95rem; transition: all 0.2s;
        }
        .btn-submit { background: var(--neon-blue); color: #fff; }
        .btn-submit:hover { background: #2563eb; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.2); }

        .admin-table-view {
            width: 100%; border-collapse: collapse; margin-top: 10px; overflow: hidden; border-radius: 8px;
        }
        .admin-table-view th {
            background: #f1f5f9; color: var(--slate-muted); padding: 14px; font-size: 0.8rem;
            text-transform: uppercase; font-weight: 800; text-align: left; border-bottom: 2px solid #e2e8f0;
        }
        .admin-table-view td { padding: 14px; border-bottom: 1px solid #f1f5f9; font-size: 0.95rem; color: #334155; }
        .admin-table-view tr:hover { background: #f8fafc; }

        .report-grid-summary {
            display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 30px;
        }
        .score-card {
            border-radius: 14px; padding: 25px; border-left: 5px solid; display: flex; flex-direction: column; gap: 8px;
        }
        .score-card.sales { background: #f0fdf4; border-left-color: var(--neon-emerald); color: #166534; }
        .score-card.inventory { background: #eff6ff; border-left-color: var(--neon-blue); color: #1e40af; }
        .score-num { font-size: 2.2rem; font-weight: 900; }

        .chart-row { display: flex; align-items: center; gap: 15px; margin-bottom: 12px; font-size: 0.9rem; }
        .chart-label { width: 150px; font-weight: 700; text-overflow: ellipsis; overflow: hidden; white-space: nowrap; }
        .chart-bar-container { flex-grow: 1; background: #e2e8f0; height: 16px; border-radius: 10px; overflow: hidden; }
        .chart-bar-fill { background: var(--neon-purple); height: 100%; border-radius: 10px; transition: width 0.5s ease-out; }
        .chart-value { width: 60px; font-weight: 800; text-align: right; }

        .toast-banner { padding: 14px; border-radius: 8px; margin-bottom: 20px; font-weight: 600; font-size: 0.95rem; }
        .toast-ok { background: #ecfdf5; color: #065f46; border: 1px solid #a7f3d0; }
        .toast-warn { background: #fef2f2; color: #991b1b; border: 1px solid #fca5a5; }
        .badge-type { background: #f1f5f9; padding: 4px 10px; border-radius: 20px; font-size: 0.8rem; font-weight: 700; text-transform: uppercase; }
        
        .heavy-metric-cell {
            font-weight: 800 !important;
            font-size: 1.1rem !important;
            color: #0f172a !important;
        }
    </style>

    <asp:Label ID="lblStatus" runat="server" CssClass="toast-banner" Visible="false"></asp:Label>

    <div class="admin-wrapper">
        
        <div class="admin-sidebar">
            <div style="font-size: 0.8rem; font-weight: 800; color: var(--slate-muted); padding: 5px 10px; text-transform: uppercase;">Control Nodes</div>
            
            <asp:LinkButton ID="btnTabProducts" runat="server" OnClick="ChangeTab_Click" CommandArgument="Products" CssClass="nav-tab-btn active-tab">
                <i class="fa-solid fa-box"></i> Stock Inventory
            </asp:LinkButton>
            
            <asp:LinkButton ID="btnTabMembers" runat="server" OnClick="ChangeTab_Click" CommandArgument="Members" CssClass="nav-tab-btn">
                <i class="fa-solid fa-users"></i> Member Registry
            </asp:LinkButton>
            
            <asp:LinkButton ID="btnTabTransactions" runat="server" OnClick="ChangeTab_Click" CommandArgument="Transactions" CssClass="nav-tab-btn">
                <i class="fa-solid fa-receipt"></i> Transaction Logs
            </asp:LinkButton>
            
            <asp:LinkButton ID="btnTabReports" runat="server" OnClick="ChangeTab_Click" CommandArgument="Reports" CssClass="nav-tab-btn">
                <i class="fa-solid fa-chart-pie"></i> Executive Reports
            </asp:LinkButton>
        </div>

        <div class="admin-panel-card">
            <asp:MultiView ID="mvAdminConsole" runat="server" ActiveViewIndex="0">

                <asp:View ID="vwProducts" runat="server">
                    <h3 class="panel-heading"><i class="fa-solid fa-box" style="color: var(--neon-blue);"></i> Adding of New Products & Inventory</h3>
                    
                    <div style="background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px; margin-bottom: 25px;">
                        <div style="font-size: 0.95rem; font-weight: 800; margin-bottom: 15px; color: var(--slate-dark);">Register New Product SKU Node</div>
                        <div class="form-grid">
                            <div class="input-group">
                                <label>Product SKU Code</label>
                                <asp:TextBox ID="txtProductCode" runat="server" CssClass="form-control-node" Placeholder="e.g., MSE"></asp:TextBox>
                            </div>
                            <div class="input-group">
                                <label>Product Description Name</label>
                                <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control-node" Placeholder="e.g., Mouse"></asp:TextBox>
                            </div>
                            <div class="input-group">
                                <label>Base Supplier Price (₱)</label>
                                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control-node" TextMode="Number" step="0.01" Placeholder="0.00"></asp:TextBox>
                            </div>
                            <div class="input-group">
                                <label>Initial Allocation Stocks</label>
                                <asp:TextBox ID="txtStocks" runat="server" CssClass="form-control-node" TextMode="Number" Placeholder="100"></asp:TextBox>
                            </div>
                        </div>
                        <div style="font-size: 0.8rem; color: var(--slate-muted); margin-bottom: 15px;">
                            💡 <em>Note: Selling Retail Price (SRP) must match database constraints upon entry.</em>
                        </div>
                        <asp:Button ID="btnSaveProduct" runat="server" Text="➕ Commit Product to Node" OnClick="btnSaveProduct_Click" CssClass="btn-action-core btn-submit" />
                    </div>

                    <div style="font-size: 1.1rem; font-weight: 800; margin-bottom: 12px; color: var(--slate-dark);">Active Core Product Registry</div>
                    <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="false" CssClass="admin-table-view" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="ProductId" HeaderText="Node ID" />
                            <asp:TemplateField HeaderText="SKU Code">
                                <ItemTemplate><strong style="color: var(--neon-blue);"><%# Eval("ProductCode") %></strong></ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="ProductName" HeaderText="Product Name Description" />
                            <asp:BoundField DataField="Price" HeaderText="Cost Price" DataFormatString="{0:C}" />
                            <asp:TemplateField HeaderText="Calculated Retail SRP">
                                <ItemTemplate><strong style="color: var(--slate-dark);"><%# string.Format("{0:C}", Eval("SRP")) %></strong></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Available Volume">
                                <ItemTemplate>
                                    <span style='font-weight:700; color: <%# Convert.ToInt32(Eval("Stocks")) <= 20 ? "#ff007f" : "#334155" %>'>
                                        <%# Eval("Stocks") %> pcs
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </asp:View>

                <asp:View ID="vwMembers" runat="server">
                    <h3 class="panel-heading"><i class="fa-solid fa-users" style="color: var(--neon-purple);"></i> Registered System Members Records</h3>
                    <asp:GridView ID="gvMembers" runat="server" AutoGenerateColumns="false" CssClass="admin-table-view" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="UserId" HeaderText="Account UID" />
                            <asp:BoundField DataField="FullName" HeaderText="Full Name" ItemStyle-Font-Bold="true" />
                            <asp:BoundField DataField="Email" HeaderText="Secured Email Account Link" />
                            <asp:TemplateField HeaderText="Membership Matrix Scale">
                                <ItemTemplate>
                                    <span class="badge-type"><%# Eval("MembershipType") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="CreatedAt" HeaderText="Registration Date" DataFormatString="{0:yyyy-MM-dd}" />
                        </Columns>
                    </asp:GridView>
                </asp:View>

                <asp:View ID="vwTransactions" runat="server">
                    <h3 class="panel-heading"><i class="fa-solid fa-receipt" style="color: var(--neon-amber);"></i> Closed Transaction Sales Ledgers</h3>
                    <asp:GridView ID="gvTransactions" runat="server" AutoGenerateColumns="false" CssClass="admin-table-view" GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="Transaction Invoice">
                                <ItemTemplate><strong>#TXN-<%# Convert.ToInt32(Eval("TransactionId")).ToString("D6") %></strong></ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="FullName" HeaderText="Customer / Buyer" />
                            <asp:BoundField DataField="TransactionDate" HeaderText="Date and Time Logs" DataFormatString="{0:MMMM dd, yyyy - hh:mm tt}" />
                            <asp:TemplateField HeaderText="Grand Settlement Total" ItemStyle-HorizontalAlign="Right" HeaderStyle-HorizontalAlign="Right">
                                <ItemTemplate><strong style="color: var(--neon-emerald);"><%# string.Format("{0:C}", Eval("GrandTotal")) %></strong></ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </asp:View>

                <asp:View ID="vwReports" runat="server">
                    <h3 class="panel-heading"><i class="fa-solid fa-chart-pie" style="color: var(--neon-emerald);"></i> Executive Intelligence Report Module</h3>
                    
                    <div class="report-grid-summary">
                        <div class="score-card sales">
                            <span>System Aggregate Revenue (Total Sales Amount)</span>
                            <div class="score-num"><asp:Label ID="lblTotalSales" runat="server" Text="₱0.00"></asp:Label></div>
                        </div>
                        <div class="score-card inventory">
                            <span>Warehouse Inventory Status Log</span>
                            <div class="score-num" style="font-size: 1.35rem; font-weight: 700; margin-top: 10px;">
                                Monitoring active product distribution lines and live stock bars below.
                            </div>
                        </div>
                    </div>

                    <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 25px; margin-bottom: 30px;">
                        <div style="font-size: 1.05rem; font-weight: 800; margin-bottom: 20px; color: var(--slate-dark);">
                            <i class="fa-solid fa-chart-bar" style="color: var(--neon-purple);"></i> Warehouse Stock Allocation Matrix Graph Chart
                        </div>
                        
                        <asp:Repeater ID="rptStockChart" runat="server">
                            <ItemTemplate>
                                <div class="chart-row">
                                    <div class="chart-label" title='<%# Eval("ProductName") %>'><%# Eval("ProductName") %></div>
                                    <div class="chart-bar-container">
                                        <div class="chart-bar-fill" style='width: <%# Math.Min(100, (Convert.ToDecimal(Eval("Stocks")) / 200m) * 100m) %>%'></div>
                                    </div>
                                    <div class="chart-value"><%# Eval("Stocks") %> units</div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                    <div style="font-size: 1.05rem; font-weight: 800; margin-bottom: 12px; color: var(--slate-dark);">
                        <i class="fa-solid fa-sitemap" style="color: var(--neon-amber);"></i> Client Tier Density Distribution Table
                    </div>
                    <asp:GridView ID="gvMembersPerTypeReport" runat="server" AutoGenerateColumns="false" CssClass="admin-table-view" GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="Assigned Tier Bracket">
                                <ItemTemplate>
                                    <span class="badge-type"><%# Eval("MembershipType") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="MemberCount" HeaderText="Enrolled Active User Base Accounts" ItemStyle-CssClass="heavy-metric-cell" />
                        </Columns>
                    </asp:GridView>
                </asp:View>

            </asp:MultiView>
        </div>

    </div>

</asp:Content>
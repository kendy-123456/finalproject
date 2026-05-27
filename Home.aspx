<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="finals.Home" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

    <style>
        /* Modern Design System Tokens */
        :root {
            --bg-gradient: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            --accent-primary: #4f46e5;       /* Indigo */
            --accent-primary-hover: #4338ca;
            --accent-secondary: #0ea5e9;     /* Sky Blue */
            --text-dark: #0f172a;            /* Slate 900 */
            --text-muted: #64748b;           /* Slate 500 */
            --card-bg: #ffffff;
            --card-border: rgba(226, 232, 240, 0.8);
            --shadow-sm: 0 2px 4px 0 rgba(0, 0, 0, 0.02);
            --shadow-md: 0 10px 25px -5px rgba(79, 70, 229, 0.1), 0 8px 10px -6px rgba(79, 70, 229, 0.05);
            --shadow-hover: 0 20px 25px -5px rgba(15, 23, 42, 0.08), 0 10px 10px -5px rgba(15, 23, 42, 0.04);
        }

        /* App Reset Framework Overrides */
        #main-layout-wrapper {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background: var(--bg-gradient);
            min-height: 100vh;
            padding: 20px 0 60px 0;
        }

        /* Hero Hub Showcase Banner Section */
        .hero-hub-container {
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #311042 100%);
            padding: 50px 40px;
            border-radius: 24px;
            color: #ffffff;
            margin-bottom: 40px;
            position: relative;
            overflow: hidden;
            box-shadow: var(--shadow-md);
            border: 1px solid rgba(255, 255, 255, 0.05);
        }
        .hero-hub-container::before {
            content: ''; position: absolute; top: -50%; right: -10%; width: 450px; height: 450px;
            background: radial-gradient(circle, rgba(99, 102, 241, 0.15) 0%, transparent 70%);
            pointer-events: none;
        }
        .hero-hub-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(99, 102, 241, 0.2);
            border: 1px solid rgba(99, 102, 241, 0.3);
            padding: 6px 14px;
            border-radius: 100px;
            font-size: 0.8rem;
            font-weight: 600;
            color: #e0e7ff;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 20px;
        }
        .hero-hub-container h2 { font-size: 2.4rem; font-weight: 800; margin: 0; letter-spacing: -0.5px; background: linear-gradient(to right, #ffffff, #e2e8f0); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .hero-hub-container p { color: #94a3b8; font-size: 1.1rem; margin: 12px 0 0 0; max-width: 600px; line-height: 1.6; }

        /* Dashboard Split Workspace Structure */
        .workspace-layout-matrix {
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 35px;
            align-items: start;
        }
        @media (max-width: 992px) {
            .workspace-layout-matrix { grid-template-columns: 1fr; }
        }

        /* Modern Premium White Floating Cards */
        .premium-ui-card {
            background: var(--card-bg);
            border: 1px solid var(--card-border);
            border-radius: 20px;
            padding: 30px;
            box-shadow: var(--shadow-sm);
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .premium-ui-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-hover);
            border-color: rgba(79, 70, 229, 0.15);
        }
        .premium-ui-card h3 {
            font-size: 1.25rem; font-weight: 700; color: var(--text-dark); margin-top: 0; margin-bottom: 25px;
            display: flex; align-items: center; gap: 10px; padding-bottom: 15px; border-bottom: 1px solid #f1f5f9;
        }
        .premium-ui-card h3 i { color: var(--accent-primary); }

        /* Stacked Navigation Button Block Elements */
        .portal-stack-actions { display: flex; flex-direction: column; gap: 14px; }
        .interactive-nav-link {
            display: flex; align-items: center; justify-content: space-between;
            padding: 16px 20px; border-radius: 12px; font-weight: 600; font-size: 0.98rem; text-decoration: none;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .link-primary-node { background: var(--accent-primary); color: #ffffff; box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2); }
        .link-primary-node:hover { background: var(--accent-primary-hover); transform: translateX(3px); box-shadow: 0 6px 20px rgba(79, 70, 229, 0.3); }
        
        .link-secondary-node { background: #f8fafc; color: var(--text-dark); border: 1px solid var(--card-border); }
        .link-secondary-node:hover { background: #f1f5f9; color: var(--accent-primary); border-color: var(--accent-primary); transform: translateX(3px); }

        /* Features Bullet List Design Rules */
        .feature-bullet-list { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: column; gap: 18px; }
        .feature-bullet-item { display: flex; align-items: flex-start; gap: 14px; font-size: 0.95rem; color: var(--text-muted); line-height: 1.5; }
        .feature-bullet-item .icon-wrapper { background: #f0fdf4; color: #16a34a; padding: 6px; border-radius: 8px; font-size: 0.9rem; display: flex; align-items: center; justify-content: center; }

        /* Clean High-Contrast Corporate Table Design */
        .premium-ledger-gridview {
            width: 100%; border-collapse: separate; border-spacing: 0; border: none !important; margin-top: 5px;
        }
        .premium-ledger-gridview th {
            background-color: #f8fafc !important; color: var(--text-muted) !important;
            font-weight: 700 !important; font-size: 0.75rem !important; text-transform: uppercase;
            letter-spacing: 1px; padding: 16px 20px !important; border-bottom: 2px solid #e2e8f0 !important; border-top: none !important;
        }
        .premium-ledger-gridview td {
            padding: 16px 20px !important; border-bottom: 1px solid #f1f5f9 !important;
            color: var(--text-dark); font-size: 0.95rem; background: #ffffff;
        }
        .premium-ledger-gridview tr:last-child td { border-bottom: none !important; }
        .premium-ledger-gridview tr { transition: background-color 0.2s ease; }
        .premium-ledger-gridview tr:hover td { background-color: #f8fafc !important; }

        /* Custom Status Badge pill markers */
        .stock-pill-badge {
            background: #e0f2fe; color: #0369a1; padding: 4px 10px; border-radius: 100px; font-size: 0.8rem; font-weight: 700; display: inline-block;
        }
        .currency-text-format { font-weight: 700; color: #0f172a; }
    </style>

    <div id="main-layout-wrapper">
        <div class="container">
            
            <div class="hero-hub-container">
                <div class="hero-hub-badge"><i class="fa-solid fa-circle-dot fa-fade" style="color: #22c55e;"></i> Core Live Production Module Active</div>
                <h2>Automated Sales & Inventory Management Engine</h2>
                <p>Enterprise multi-tier platform engineered for role-based system queries, isolated dynamic calculations, secure transactions, and granular reporting tools.</p>
            </div>

            <asp:Panel ID="pnlLoggedOut" runat="server" Visible="true">
                <div class="workspace-layout-matrix">
                    
                    <div style="display: flex; flex-direction: column; gap: 30px;">
                        <div class="premium-ui-card">
                            <h3><i class="fa-solid fa-shield-halved"></i> Terminal Access</h3>
                            <div class="portal-stack-actions">
                                <a href="Login.aspx" class="interactive-nav-link link-primary-node">
                                    <span>Sign In to System</span><i class="fa-solid fa-arrow-right-to-bracket"></i>
                                </a>
                                <a href="Registration.aspx" class="interactive-nav-link link-secondary-node">
                                    <span>Create Account Node</span><i class="fa-solid fa-user-plus"></i>
                                </a>
                            </div>
                        </div>
                        
                        <div class="premium-ui-card">
                            <h3><i class="fa-solid fa-square-check"></i> System Architecture</h3>
                            <ul class="feature-bullet-list">
                                <li class="feature-bullet-item">
                                    <div class="icon-wrapper"><i class="fa-solid fa-chart-pie"></i></div>
                                    <span><strong>Class Library Framework:</strong> Full structural computations computed through decoupled components.</span>
                                </li>
                                <li class="feature-bullet-item">
                                    <div class="icon-wrapper"><i class="fa-solid fa-lock"></i></div>
                                    <span><strong>Cryptographic Guard:</strong> Passwords safeguarded via isolated SHA256 code hashing tools.</span>
                                </li>
                                <li class="feature-bullet-item">
                                    <div class="icon-wrapper"><i class="fa-solid fa-tags"></i></div>
                                    <span><strong>Dynamic Ruleset:</strong> System applies standard tiered discounts scaling for orders ≥ ₱10,000.00.</span>
                                </li>
                            </ul>
                        </div>
                    </div>

                    <div class="premium-ui-card">
                        <div style="margin-bottom: 25px;">
                            <h3 style="margin-bottom: 6px; border-bottom: none; padding-bottom: 0;"><i class="fa-solid fa-box-archive"></i> Live Active Stock Ledger</h3>
                            <p style="color: var(--text-muted); font-size: 0.88rem; margin: 0;">Real-time stock summaries compiled from active relational data layers.</p>
                        </div>
                        
                        <asp:GridView ID="gvSampleProducts" runat="server" AutoGenerateColumns="false" CssClass="premium-ledger-gridview" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="ProductCode" HeaderText="SKU Code" HeaderStyle-CssClass="text-muted" />
                                <asp:BoundField DataField="ProductName" HeaderText="Item Designation" />
                                <asp:TemplateField HeaderText="Base Price">
                                    <ItemTemplate>
                                        <span class="currency-text-format">₱<%# Eval("Price", "{0:N2}") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Available Stocks">
                                    <ItemTemplate>
                                        <span class="stock-pill-badge"><%# Eval("Stocks") %> Units</span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="SRP (15% Markup)">
                                    <ItemTemplate>
                                        <span class="currency-text-format" style="color: var(--accent-primary);">₱<%# Eval("SRP", "{0:N2}") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>

                </div>
            </asp:Panel>

            <asp:Panel ID="pnlLoggedIn" runat="server" Visible="false">
                <div class="premium-ui-card" style="text-align: center; padding: 60px 40px;">
                    <i class="fa-solid fa-spinner fa-spin-pulse" style="font-size: 3rem; color: var(--accent-primary); margin-bottom: 20px;"></i>
                    <h3 style="justify-content: center; border: none; margin-bottom: 10px;">Verifying Security Tokens...</h3>
                    <p style="color: var(--text-muted); margin: 0;">Rerouting session credentials to your assigned structural workflow interface workspace node.</p>
                </div>
            </asp:Panel>

        </div>
    </div>
</asp:Content>
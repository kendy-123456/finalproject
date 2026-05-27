<%@ Page Title="Hardware Shop Node" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Shop.aspx.cs" Inherits="finals.Shop" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        :root {
            --neon-cyan: #00f0ff;
            --neon-blue: #3a86ff;
            --neon-emerald: #06d6a0;
            --neon-amber: #ffb703;
            --neon-crimson: #ff007f;
            --slate-dark: #0f172a;
        }

        /* Responsive Layout Grid split into 2 Columns */
        .shop-container {
            display: grid;
            grid-template-columns: 7fr 4fr;
            gap: 30px;
            margin-top: 25px;
        }
        @media (max-width: 1024px) {
            .shop-container { grid-template-columns: 1fr; }
        }

        /* Glass-Terminal Glass Containers */
        .store-panel {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.02);
        }

        .section-title {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--slate-dark);
            margin-top: 0;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            border-bottom: 2px solid #f1f5f9;
            padding-bottom: 12px;
        }

        /* Product Cards Layout Grid */
        .catalog-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 20px;
        }

        .product-node-card {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .product-node-card:hover {
            transform: translateY(-4px);
            border-color: var(--neon-blue);
            box-shadow: 0 12px 25px rgba(59, 130, 246, 0.1);
        }

        .sku-badge {
            background: #eff6ff;
            color: #1e40af;
            font-size: 0.75rem;
            font-weight: 800;
            padding: 4px 10px;
            border-radius: 20px;
            align-self: flex-start;
            text-transform: uppercase;
        }
        .product-name { font-size: 1.15rem; font-weight: 700; color: #1e293b; margin: 12px 0 6px 0; }
        .stock-indicator { font-size: 0.85rem; color: #64748b; margin-bottom: 15px; }
        .price-tag { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 15px; }
        .price-tag span { font-size: 0.8rem; color: #94a3b8; font-weight: 400; text-decoration: line-through; margin-left: 5px; }

        /* Quantity Spinner Input Controller */
        .qty-box {
            width: 70px;
            padding: 8px;
            border-radius: 8px;
            border: 1px solid #cbd5e1;
            text-align: center;
            font-weight: 700;
        }

        /* Cyberpunk Action Buttons */
        .btn-core {
            border: none; padding: 10px 16px; border-radius: 8px; font-weight: 700; cursor: pointer;
            display: inline-flex; align-items: center; gap: 8px; font-size: 0.9rem; transition: all 0.2s;
        }
        .btn-add-cart { background: var(--neon-blue); color: #fff; width: 100%; justify-content: center; margin-top: 10px; }
        .btn-add-cart:hover { background: #2563eb; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.2); }
        
        .btn-clear { background: #f1f5f9; color: #64748b; }
        .btn-clear:hover { background: #e2e8f0; color: #334155; }
        
        .btn-checkout { background: var(--neon-emerald); color: #fff; width: 100%; justify-content: center; padding: 14px; font-size: 1.05rem; border-radius: 10px; margin-top: 15px; }
        .btn-checkout:hover { background: #05b586; box-shadow: 0 5px 15px rgba(6, 214, 160, 0.3); }

        /* Mini-Cart Row Styling */
        .cart-gridview { width: 100%; border-collapse: collapse; margin-bottom: 15px; }
        .cart-gridview th { background: #f1f5f9; color: #475569; padding: 10px; font-size: 0.8rem; text-align: left; }
        .cart-gridview td { padding: 12px 10px; border-bottom: 1px solid #f1f5f9; font-size: 0.9rem; color: #334155; }

        /* Dynamic Financial Billing Ledger Matrix */
        .billing-matrix {
            background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; padding: 18px; margin-top: 15px;
            display: flex; flex-direction: column; gap: 10px;
        }
        .billing-row { display: flex; justify-content: space-between; font-size: 0.95rem; color: #475569; }
        .billing-row.grand-total {
            font-size: 1.25rem; font-weight: 800; color: #0f172a; border-top: 2px dashed #cbd5e1; padding-top: 10px; margin-top: 5px;
        }

        /* Status & Validation Message Overlays */
        .toast-msg { padding: 12px 16px; border-radius: 8px; margin-bottom: 15px; font-weight: 600; font-size: 0.9rem; display: none; }
        .toast-success { display: block; background: #ecfdf5; color: #065f46; border: 1px solid #a7f3d0; }
        .toast-error { display: block; background: #fef2f2; color: #991b1b; border: 1px solid #fca5a5; }
        .discount-applied { color: var(--neon-emerald); font-weight: 700; }
    </style>

    <asp:Label ID="lblStatus" runat="server" CssClass="toast-msg" Visible="false"></asp:Label>

    <div class="shop-container">
        
        <div class="store-panel">
            <h3 class="section-title"><i class="fa-solid fa-store" style="color: var(--neon-blue);"></i> Active Hardware Inventory</h3>
            
            <div class="catalog-grid">
                <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                    <ItemTemplate>
                        <div class="product-node-card">
                            <div>
                                <span class="sku-badge"><%# Eval("ProductCode") %></span>
                                <div class="product-name"><%# Eval("ProductName") %></div>
                                <div class="stock-indicator">
                                    Available Units: <strong><%# Eval("Stocks") %> pcs</strong>
                                </div>
                            </div>
                            <div>
                                <div class="price-tag">
                                    <%# string.Format("{0:C}", Eval("SRP")) %>
                                    <span><%# string.Format("{0:C}", Eval("Price")) %></span>
                                </div>
                                
                                <div style="display: flex; gap: 10px; align-items: center;">
                                    <span style="font-size: 0.85rem; color: #64748b;">Qty:</span>
                                    <asp:TextBox ID="txtQty" runat="server" Text="1" TextMode="Number" CssClass="qty-box" min="1"></asp:TextBox>
                                    <asp:HiddenField ID="hfProductId" runat="server" Value='<%# Eval("ProductId") %>' />
                                </div>

                                <asp:Button ID="btnBuy" runat="server" Text="Add to Node" CommandName="AddToCart" CssClass="btn-core btn-add-cart" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <div class="store-panel" style="border-top: 4px solid var(--neon-cyan);">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h3 class="section-title" style="margin: 0; border: none; padding: 0;"><i class="fa-solid fa-basket-shopping" style="color: var(--neon-cyan);"></i> Active Terminal Cart</h3>
                <asp:LinkButton ID="lnkClearCart" runat="server" CssClass="btn-core btn-clear" OnClick="lnkClearCart_Click" Style="padding: 6px 12px; font-size: 0.8rem;">
                    <i class="fa-solid fa-trash-can"></i> Clear
                </asp:LinkButton>
            </div>

            <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="false" CssClass="cart-gridview" GridLines="None" DataKeyNames="CartId" OnRowDeleting="gvCart_RowDeleting">
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Item" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center" />
                    <asp:BoundField DataField="Subtotal" HeaderText="Total" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" HeaderStyle-HorizontalAlign="Right" />
                    <asp:CommandField ShowDeleteButton="true" DeleteText="&times;" ControlStyle-ForeColor="#ff007f" ControlStyle-Font-Bold="true" ItemStyle-HorizontalAlign="Center" />
                </Columns>
                <EmptyDataTemplate>
                    <div style="text-align: center; color: #94a3b8; padding: 30px 0; font-size: 0.95rem;">
                        <i class="fa-solid fa-box-open" style="font-size: 2rem; margin-bottom: 10px; display: block;"></i>
                        Terminal cart queue empty.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>

            <div class="billing-matrix">
                <div class="billing-row">
                    <span>Subtotal (Sum Amount):</span>
                    <asp:Label ID="lblSubtotal" runat="server" Text="₱0.00" Font-Bold="true"></asp:Label>
                </div>
                <div class="billing-row">
                    <span>VAT Standard (10%):</span>
                    <asp:Label ID="lblVat" runat="server" Text="₱0.00"></asp:Label>
                </div>
                <div class="billing-row">
                    <span>Membership Discount:</span>
                    <asp:Label ID="lblDiscount" runat="server" Text="₱0.00"></asp:Label>
                </div>
                <div class="billing-row grand-total">
                    <span>Grand Total Purchase:</span>
                    <asp:Label ID="lblGrandTotal" runat="server" Text="₱0.00"></asp:Label>
                </div>
            </div>

            <asp:Button ID="btnCheckout" runat="server" Text=" FinalizeCheckout" CssClass="btn-core btn-checkout" OnClick="btnCheckout_Click" />
        </div>

    </div>

</asp:Content>
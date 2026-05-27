<%@ Page Title="Secure Receipt Node" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="finals.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        :root {
            --neon-emerald: #06d6a0;
            --slate-dark: #0f172a;
            --slate-muted: #64748b;
        }

        .receipt-wrapper {
            max-width: 600px;
            margin: 40px auto;
            padding: 20px;
        }

        /* Thermal Invoice Card Styling */
        .receipt-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
            position: relative;
        }

        /* Visual Success Indicator Badge */
        .success-bell {
            width: 70px;
            height: 70px;
            background: #ecfdf5;
            color: var(--neon-emerald);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 20px auto;
            border: 1px solid #a7f3d0;
        }

        .receipt-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .receipt-header h2 {
            font-size: 1.6rem;
            font-weight: 800;
            color: var(--slate-dark);
            margin: 0 0 8px 0;
        }

        .receipt-header p {
            color: var(--slate-muted);
            font-size: 0.95rem;
            margin: 0;
        }

        /* Meta Details Block (ID, Date, Time) */
        .meta-ledger {
            background: #f8fafc;
            border-radius: 12px;
            padding: 16px;
            margin-bottom: 25px;
            display: flex;
            flex-direction: column;
            gap: 8px;
            border: 1px solid #f1f5f9;
        }

        .meta-row {
            display: flex;
            justify-content: space-between;
            font-size: 0.9rem;
            color: var(--slate-dark);
        }
        .meta-row span:first-child { color: var(--slate-muted); }

        /* Itemized Grid View Table Layout */
        .invoice-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
        }
        .invoice-table th {
            font-size: 0.8rem;
            text-transform: uppercase;
            color: var(--slate-muted);
            padding: 10px 0;
            border-bottom: 2px solid #e2e8f0;
            text-align: left;
        }
        .invoice-table td {
            padding: 14px 0;
            border-bottom: 1px solid #f1f5f9;
            font-size: 0.95rem;
            color: var(--slate-dark);
        }

        /* Final Ledger Pricing Matrix */
        .summary-matrix {
            border-top: 2px dashed #cbd5e1;
            padding-top: 20px;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            font-size: 0.95rem;
            color: var(--slate-muted);
        }
        .summary-row.total-bold {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--slate-dark);
            margin-top: 5px;
        }

        .btn-return {
            display: block;
            text-align: center;
            background: #0f172a;
            color: #ffffff;
            text-decoration: none;
            padding: 14px;
            border-radius: 10px;
            font-weight: 700;
            margin-top: 30px;
            transition: background 0.2s;
        }
        .btn-return:hover {
            background: #1e293b;
        }
    </style>

    <div class="receipt-wrapper">
        <div class="receipt-card">
            
            <div class="success-bell">
                <i class="fa-solid fa-circle-check"></i>
            </div>

            <div class="receipt-header">
                <h2>Transaction Finalized</h2>
                <p>Hardware storefront sale logged successfully.</p>
            </div>

            <div class="meta-ledger">
                <div class="meta-row">
                    <span>Invoice Reference ID:</span>
                    <asp:Label ID="lblTransactionId" runat="server" Font-Bold="true"></asp:Label>
                </div>
                <div class="meta-row">
                    <span>Execution Timestamp:</span>
                    <asp:Label ID="lblTimestamp" runat="server" Font-Bold="true"></asp:Label>
                </div>
            </div>

            <table class="invoice-table">
                <thead>
                    <tr>
                        <th>Product Description</th>
                        <th style="text-align: center;">Qty</th>
                        <th style="text-align: right;">Unit SRP</th>
                        <th style="text-align: right;">Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptReceiptItems" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="font-weight: 700;"><%# Eval("ProductName") %></td>
                                <td style="text-align: center;"><%# Eval("Quantity") %></td>
                                <td style="text-align: right;"><%# string.Format("{0:C}", Eval("Price")) %></td>
                                <td style="text-align: right; font-weight: 700;"><%# string.Format("{0:C}", Eval("Subtotal")) %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>

            <div class="summary-matrix">
                <div class="summary-row">
                    <span>Subtotal (Sum Base):</span>
                    <asp:Label ID="lblSubtotal" runat="server" Text="₱0.00"></asp:Label>
                </div>
                <div class="summary-row">
                    <span>VAT Standard (10%):</span>
                    <asp:Label ID="lblVat" runat="server" Text="₱0.00"></asp:Label>
                </div>
                <div class="summary-row">
                    <span>Discount Applied:</span>
                    <asp:Label ID="lblDiscount" runat="server" Text="₱0.00" ForeColor="#06d6a0" Font-Bold="true"></asp:Label>
                </div>
                <div class="summary-row total-bold">
                    <span>Grand Total:</span>
                    <asp:Label ID="lblGrandTotal" runat="server" Text="₱0.00"></asp:Label>
                </div>
            </div>

            <a href="Shop.aspx" class="btn-return"><i class="fa-solid fa-arrow-left"></i> Return to Storefront Terminal</a>
        </div>
    </div>

</asp:Content>
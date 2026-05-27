<%@ Page Title="Order History" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="OrderHistory.aspx.cs" Inherits="finals.OrderHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        .history-grid { width: 100%; border-collapse: collapse; margin-top: 20px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05); border-radius: 8px; overflow: hidden; }
        .history-grid th { background: #0f172a; padding: 14px; text-align: left; color: #ffffff; font-weight: 600; font-size: 0.9rem; }
        .history-grid td { padding: 14px; border-bottom: 1px solid #e2e8f0; color: #334155; font-size: 0.95rem; vertical-align: middle; }
        .history-icon-wrapper {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 35px;
            height: 35px;
            background: #f1f5f9;
            color: #4f46e5;
            border-radius: 8px;
            margin-right: 12px;
            font-size: 1.2rem;
        }
        .order-id-badge { background: #f1f5f9; padding: 4px 8px; border-radius: 6px; font-family: monospace; font-weight: bold; color: #475569; }
    </style>

    <h2>Kasaysayan ng Aking mga Binili (Detailed Order History)</h2>
    <p style="color:#64748b; margin-bottom:20px;">Dito nakatala ang lahat ng mga produkto at aytem na matagumpay mong na-order.</p>

    <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="False" CssClass="history-grid" ShowHeaderWhenEmpty="true">
        <Columns>
            <asp:TemplateField HeaderText="Order Ref">
                <ItemTemplate>
                    <span class="order-id-badge">#<%# Eval("TransactionId") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="TransactionDate" HeaderText="Petsa ng Pagbili" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
            
            <asp:TemplateField HeaderText="Produkto">
                <ItemTemplate>
                    <div style="display: flex; align-items: center;">
                        <div class="history-icon-wrapper">
                            <i class='<%# GetProductIcon(Eval("ProductName").ToString()) %>'></i>
                        </div>
                        <div>
                            <span style="font-weight: 700; color: #1e293b; display: block;"><%# Eval("ProductName") %></span>
                            <span style="font-size: 0.75rem; color: #94a3b8; font-family: monospace;"><%# Eval("ProductCode") %></span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="UnitPrice" HeaderText="Presyo (Bawat Isa)" DataFormatString="₱{0:N2}" />
            <asp:BoundField DataField="Quantity" HeaderText="Dami / Qty" ItemStyle-HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center" />
            <asp:BoundField DataField="ItemSubtotal" HeaderText="Kabuuan ng Aytem" DataFormatString="₱{0:N2}" />
            <asp:BoundField DataField="GrandTotal" HeaderText="Total ng Resibo" DataFormatString="₱{0:N2}" ItemStyle-Font-Bold="true" ItemStyle-ForeColor="#4f46e5" />
        </Columns>
        <EmptyDataTemplate>
            <div style="text-align:center; padding:40px; color:#94a3b8;">
                <i class="fa-solid fa-clock-rotate-left" style="font-size:2.5rem; margin-bottom:10px; display:block;"></i>
                Wala ka pang nakaraang transaksyon o biniling produkto.
            </div>
        </EmptyDataTemplate>
    </asp:GridView>
</asp:Content>
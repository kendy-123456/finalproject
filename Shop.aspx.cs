using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using datahelper; // Tinatawag ang nakahiwalay na Class Library modules mo

namespace finals
{
    public partial class Shop : System.Web.UI.Page
    {
        private int currentUserId;
        private string userMembership;

        protected void Page_Load(object sender, EventArgs e)
        {
            // GATEKEEPER NODE: Proteksyon kung walang valid user session log
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // Haluin ang mga session markers galing sa login variables
            currentUserId = Convert.ToInt32(Session["UserId"]);
            userMembership = Session["MembershipType"] != null ? Session["MembershipType"].ToString() : "Silver";

            if (!IsPostBack)
            {
                LoadCatalogStorefront();
                RefreshCartLedgerConsole();
            }
        }

        private void LoadCatalogStorefront()
        {
            DataTable dt = InventoryManager.GetAvailableProducts();
            rptProducts.DataSource = dt;
            rptProducts.DataBind();
        }

        private void RefreshCartLedgerConsole()
        {
            // 1. I-bind ang listahan ng active items ng user sa Cart area GridView
            DataTable dtCart = CartManager.GetUserCart(currentUserId);
            gvCart.DataSource = dtCart;
            gvCart.DataBind();

            // 2. Kalkulahin ang structural billing layout gamit ang Class Library Rules
            decimal subtotal = CartManager.GetCartTotal(currentUserId);

            SalesCalculator calc = new SalesCalculator();
            decimal vat = calc.CalculateVAT(subtotal);
            decimal discount = calc.CalculateDiscount(userMembership, subtotal);
            decimal grandTotal = calc.CalculateGrandTotal(subtotal, userMembership);

            // 3. Ilatag ang pinal na halaga sa UI interface monitor labels
            lblSubtotal.Text = string.Format("{0:C}", subtotal);
            lblVat.Text = string.Format("{0:C}", vat);
            lblGrandTotal.Text = string.Format("{0:C}", grandTotal);

            // Lagyan ng extra green text modifier kung umabot sa 10,000 threshold at nakakuha ng discount
            if (discount > 0)
            {
                lblDiscount.Text = string.Format("-{0:C} ({1} Applied)", discount, userMembership);
                lblDiscount.CssClass = "discount-applied";
            }
            else
            {
                lblDiscount.Text = string.Format("{0:C}", 0.00m);
                lblDiscount.CssClass = "";
            }
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                try
                {
                    // Hanapin ang control targets sa loob ng pinindot na row template card
                    HiddenField hfProductId = (HiddenField)e.Item.FindControl("hfProductId");
                    TextBox txtQty = (TextBox)e.Item.FindControl("txtQty");

                    int productId = Convert.ToInt32(hfProductId.Value);
                    int quantity = Convert.ToInt32(txtQty.Text);

                    if (quantity <= 0)
                    {
                        ShowNotification("Quantity unit must be greater than zero.", true);
                        return;
                    }

                    // Isalpak sa cart table sa pamamagitan ng Class Library node pipeline
                    CartManager.AddToCart(currentUserId, productId, quantity);

 
                    RefreshCartLedgerConsole();
                }
                catch (Exception ex)
                {
                    ShowNotification("Processing Glitch: " + ex.Message, true);
                }
            }
        }

        protected void gvCart_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int cartId = Convert.ToInt32(gvCart.DataKeys[e.RowIndex].Value);
            CartManager.RemoveFromCart(cartId);

            ShowNotification("Item removed from the terminal memory array.", false);
            RefreshCartLedgerConsole();
        }

        protected void lnkClearCart_Click(object sender, EventArgs e)
        {
            CartManager.ClearCart(currentUserId);
            ShowNotification("Terminal shopping cart buffer completely cleared.", false);
            RefreshCartLedgerConsole();
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            DataTable dtCart = CartManager.GetUserCart(currentUserId);
            if (dtCart.Rows.Count == 0)
            {
                ShowNotification("Action Aborted: Cannot checkout an empty queue array.", true);
                return;
            }

            try
            {
                // Isagawa ang atomic SQL ledger injection sa database sa tulong ng TransactionManager
                var transactionResult = TransactionManager.Checkout(currentUserId, userMembership);

                if (transactionResult != null)
                {
                    // I-save ang dynamic invoices records para basahin ng resibo o receipt success panel window
                    Session["LastTransactionId"] = transactionResult.TransactionId;
                    Session["LastGrandTotal"] = transactionResult.GrandTotal;

                    // I-wipe out ang UI catalog view data nodes para sa panibagong round ng loading
                    LoadCatalogStorefront();
                    RefreshCartLedgerConsole();

                    // I-redirect sa Output Resibo window na hinihingi sa Page 2 Rule #2 ng PDF sheet niyo
                    Response.Redirect("Checkout.aspx");
                }
                else
                {
                    ShowNotification("System Transaction Failure: Insufficient stock blocks detected.", true);
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Transaction Integrity Error: " + ex.Message, true);
            }
        }

        private void ShowNotification(string message, bool isError)
        {
            lblStatus.Text = message;
            lblStatus.Visible = true;
            if (isError)
                lblStatus.CssClass = "toast-msg toast-error";
            else
                lblStatus.CssClass = "toast-msg toast-success";
        }
    }
}
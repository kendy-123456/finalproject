using System;
using System.Data;
using datahelper; // Tinatawag ang Class Library utilities mo

namespace finals
{
    public partial class Checkout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Proteksyon kung sakaling pumasok dito ang user nang hindi dumadaan sa shop checkout node
            if (Session["UserId"] == null || Session["LastTransactionId"] == null)
            {
                Response.Redirect("Shop.aspx");
                return;
            }

            if (!IsPostBack)
            {
                RenderFinalReceiptConsole();
            }
        }

        private void RenderFinalReceiptConsole()
        {
            int transactionId = Convert.ToInt32(Session["LastTransactionId"]);
            string userMembership = Session["MembershipType"] != null ? Session["MembershipType"].ToString() : "Silver";

            // 1. Ilagay ang Transaction Reference Code ID sa screen
            lblTransactionId.Text = "#TXN-" + transactionId.ToString("D6");

            // 2. REQUIREMENT CHECK: Ipakita ang kasalukuyang Date at Time ng benta
            lblTimestamp.Text = DateTime.Now.ToString("MMMM dd, yyyy - hh:mm:ss tt");

            // 3. Kunin ang detalyadong breakdown ng items mula sa TransactionDetails Table sa Database
            DataTable dtItems = TransactionManager.GetTransactionDetails(transactionId);
            rptReceiptItems.DataSource = dtItems;
            rptReceiptItems.DataBind();

            // 4. Kalkulahin ang pinal na algebraic values para sa summary layout blocks
            decimal subtotal = 0;
            foreach (DataRow row in dtItems.Rows)
            {
                subtotal += Convert.ToDecimal(row["Subtotal"]);
            }

            SalesCalculator calc = new SalesCalculator();
            decimal vat = calc.CalculateVAT(subtotal); // VAT = 10%
            decimal discount = calc.CalculateDiscount(userMembership, subtotal); // Conditional Discount rule
            decimal grandTotal = calc.CalculateGrandTotal(subtotal, userMembership);

            // 5. Isalpak ang kalkuladong halaga sa interface terminal labels
            lblSubtotal.Text = string.Format("{0:C}", subtotal);
            lblVat.Text = string.Format("{0:C}", vat);
            lblGrandTotal.Text = string.Format("{0:C}", grandTotal);

            if (discount > 0)
            {
                lblDiscount.Text = string.Format("-{0:C} ({1})", discount, userMembership);
            }
            else
            {
                lblDiscount.Text = string.Format("{0:C}", 0.00m);
            }

            // Ligtas na linisin ang transaction session markers para sa susunod na round ng pamimili
            Session["LastTransactionId"] = null;
            Session["LastGrandTotal"] = null;
        }
    }
}
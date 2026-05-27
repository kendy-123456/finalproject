using System;
using System.Data;
using datahelper; // Tinatawag ang iyong class library

namespace finals
{
    public partial class OrderHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadHistory();
            }
        }

        private void LoadHistory()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            // Tatakbo ang bago nating INNER JOIN stored procedure
            DataTable dt = TransactionManager.GetUserTransactions(userId);
            gvHistory.DataSource = dt;
            gvHistory.DataBind();
        }

        // Shared Image/Icon Core Logic
        protected string GetProductIcon(string productName)
        {
            if (string.IsNullOrEmpty(productName)) return "fa-solid fa-box";

            string nameLower = productName.ToLower();

            if (nameLower.Contains("mouse")) return "fa-solid fa-computer-mouse";
            if (nameLower.Contains("ink") || nameLower.Contains("droplet")) return "fa-solid fa-droplet";
            if (nameLower.Contains("printer")) return "fa-solid fa-print";
            if (nameLower.Contains("monitor") || nameLower.Contains("lcd") || nameLower.Contains("led")) return "fa-solid fa-desktop";
            if (nameLower.Contains("keyboard")) return "fa-solid fa-keyboard";

            return "fa-solid fa-box-open"; // Fallback general item icon
        }
    }
}
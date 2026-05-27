using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using datahelper;

namespace finals
{
    public partial class Admin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (Session["Role"] == null || Session["Role"].ToString().ToLower() != "admin")
            {
                Response.Redirect("Login.aspx");
                return; 
            }

            if (!IsPostBack)
            {
                mvAdminConsole.ActiveViewIndex = 0;
                LoadProducts();
            }
        }

        protected void ChangeTab_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string targetTab = btn.CommandArgument;

            btnTabProducts.CssClass = "nav-tab-btn";
            btnTabMembers.CssClass = "nav-tab-btn";
            btnTabTransactions.CssClass = "nav-tab-btn";
            btnTabReports.CssClass = "nav-tab-btn";

            switch (targetTab)
            {
                case "Products":
                    btnTabProducts.CssClass = "nav-tab-btn active-tab";
                    mvAdminConsole.ActiveViewIndex = 0;
                    LoadProducts();
                    break;
                case "Members":
                    btnTabMembers.CssClass = "nav-tab-btn active-tab";
                    mvAdminConsole.ActiveViewIndex = 1;
                    LoadMembers();
                    break;
                case "Transactions":
                    btnTabTransactions.CssClass = "nav-tab-btn active-tab";
                    mvAdminConsole.ActiveViewIndex = 2;
                    LoadTransactions();
                    break;
                case "Reports":
                    btnTabReports.CssClass = "nav-tab-btn active-tab";
                    mvAdminConsole.ActiveViewIndex = 3;
                    LoadExecutiveReports();
                    break;
            }
            lblStatus.Visible = false;
        }

        private void LoadProducts()
        {
            DataTable dtProducts = InventoryManager.GetAllProducts();
            gvProducts.DataSource = dtProducts;
            gvProducts.DataBind();
        }

        private void LoadMembers()
        {
            DataTable dtMembers = Authentication.GetAllMembers();
            gvMembers.DataSource = dtMembers;
            gvMembers.DataBind();
        }

        private void LoadTransactions()
        {
            DataTable dtTransactions = TransactionManager.GetAllTransactions();
            gvTransactions.DataSource = dtTransactions;
            gvTransactions.DataBind();
        }

        private void LoadExecutiveReports()
        {
            decimal totalSales = ReportGenerator.GetTotalSales();
            lblTotalSales.Text = string.Format("{0:C}", totalSales);

            DataTable dtStockChart = ReportGenerator.GetProductStocks();
            rptStockChart.DataSource = dtStockChart;
            rptStockChart.DataBind();

            DataTable dtMembersReport = ReportGenerator.GetMembersByType();
            gvMembersPerTypeReport.DataSource = dtMembersReport;
            gvMembersPerTypeReport.DataBind();
        }

       
        protected void btnSaveProduct_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtProductCode.Text) ||
                    string.IsNullOrWhiteSpace(txtProductName.Text) ||
                    string.IsNullOrWhiteSpace(txtPrice.Text) ||
                    string.IsNullOrWhiteSpace(txtStocks.Text))
                {
                    ShowStatus("Pakiusap, punan ang lahat ng field sa taas bago magpatuloy.", "toast-warn");
                    return;
                }

                string productCode = txtProductCode.Text.Trim();
                string productName = txtProductName.Text.Trim();
                decimal costPrice = Convert.ToDecimal(txtPrice.Text);
                int stockAllocation = Convert.ToInt32(txtStocks.Text);

                int newProductId = InventoryManager.AddProduct(productCode, productName, costPrice, stockAllocation);

                if (newProductId > 0)
                {
                    ShowStatus($"Matagumpay na nairehistro ang bagong produkto! Node ID: {newProductId}", "toast-ok");
                    ClearFormFields();
                    LoadProducts();
                }
                else
                {
                    ShowStatus("Hindi nagawang mai-commit ang produkto sa database node.", "toast-warn");
                }
            }
            catch (Exception ex)
            {
                ShowStatus($"Pipeline Core System Error: {ex.Message}", "toast-warn");
            }
        }

        private void ShowStatus(string text, string cssClass)
        {
            lblStatus.Text = text;
            lblStatus.CssClass = "toast-banner " + cssClass;
            lblStatus.Visible = true;
        }

        private void ClearFormFields()
        {
            txtProductCode.Text = string.Empty;
            txtProductName.Text = string.Empty;
            txtPrice.Text = string.Empty;
            txtStocks.Text = string.Empty;
        }
    }
}
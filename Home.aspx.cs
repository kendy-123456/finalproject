using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using datahelper;

namespace finals
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // First: Route authenticated traffic safely away from the landing space
            if (Session["UserId"] != null && Session["Role"] != null)
            {
                string userRole = Session["Role"].ToString();

                if (userRole.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    // Routes an Admin strictly to the backend panel location
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
                else
                {
                    // Routes a verified customer to their customer workspace page
                    Response.Redirect("UserDashboard.aspx");
                }
            }

            // Second: If they aren't logged in, populate the display grid
            if (!IsPostBack)
            {
                LoadActiveInventoryGrid();
            }
        }

        private void LoadActiveInventoryGrid()
        {
            string connString = ConfigurationManager.ConnectionStrings["MyDatabaseConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand("sp_GetAllProducts", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvSampleProducts.DataSource = dt;
                        gvSampleProducts.DataBind();
                    }
                }
            }
        }
    }
}
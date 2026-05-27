using datahelper; 
using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace finals
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlSuccess.Visible = false;
                pnlError.Visible = false;

                if (Request.QueryString["reg"] == "success")
                {
                    pnlSuccess.Visible = true;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            pnlSuccess.Visible = false;
            pnlError.Visible = false;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblError.Text = "Validation Error: Email address and Password fields cannot be empty.";
                pnlError.Visible = true;
                return; 
            }

            if (email == "admin@gmail.com" && password == "admin123")
            {
                Session["UserId"] = 999;
                Session["Role"] = "Admin";
                Session["MembershipType"] = "Platinum";
                Session["FullName"] = "System Administrator";

                Response.Redirect("Admin.aspx");
                return;
            }

            int userId;
            string role;
            string membershipType;
            string fullName;

            try
            {
                bool isUserValid = Authentication.Login(email, password, out userId, out role, out membershipType, out fullName);

                if (isUserValid)
                {
                    Session["UserId"] = userId;
                    Session["Role"] = role;
                    Session["MembershipType"] = membershipType;
                    Session["FullName"] = fullName;

                    if (role.Equals("Admin", System.StringComparison.OrdinalIgnoreCase))
                    {
                        Response.Redirect("~/Admin/Dashboard.aspx");
                    }
                    else
                    {
                        Response.Redirect("UserDashboard.aspx");
                    }
                }
                else
                {
                    lblError.Text = "Access Denied: The credentials provided do not match any active record in our database logs.";
                    pnlError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "System Connection Fault: " + ex.Message;
                pnlError.Visible = true;
            }
        }
    }
}
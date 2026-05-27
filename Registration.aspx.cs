using datahelper; // Siguraduhing tugma sa namespace ng iyong Class Library
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace finals
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlError.Visible = false; // Itago ang error banner sa simula
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            pnlError.Visible = false; // I-reset ang error banner sa bawat click

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string membership = ddlMembership.SelectedValue;

            // RULE 1: VALIDATION KUNG MAY BLANKONG INPUTS SA REGISTRATION
            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password) || string.IsNullOrEmpty(membership))
            {
                lblError.Text = "Validation Error: All structural registration fields are mandatory. Please fill out the empty entries.";
                pnlError.Visible = true;
                return; // Hihinto ang code dito, hindi ito isasave sa database
            }

            // RULE 2: (OPTIONAL SECURITY CHECK) BAWAL GAMITIN ANG MASTER ADMIN EMAIL SA REGISTRATION
            if (email.Equals("admin@system.com", StringComparison.OrdinalIgnoreCase))
            {
                lblError.Text = "Security Restriction: The network email address 'admin@system.com' is reserved exclusively for the Master Admin Node.";
                pnlError.Visible = true;
                return;
            }

            try
            {
                // Pagpasa sa Class Library para i-save sa SQL Database sa sp_Register
                int newUserId = Authentication.Register(fullName, email, password, membership);

                if (newUserId > 0)
                {
                    // Ligtas na ire-redirect sa login bitbit ang registration success parameters
                    Response.Redirect("Login.aspx?reg=success");
                }
                else
                {
                    lblError.Text = "Structure compilation failure: Record could not be written to database lines.";
                    pnlError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                // Pag-check kung may kaparehong email na sa database para hindi mag-crash ang app
                if (ex.Message.Contains("duplicate") || ex.Message.Contains("Violation of UNIQUE KEY"))
                {
                    lblError.Text = "Conflict Node: This email network address is already active in database logs.";
                }
                else
                {
                    lblError.Text = "Database Security Fault: " + ex.Message;
                }
                pnlError.Visible = true;
            }
        }
    }
}
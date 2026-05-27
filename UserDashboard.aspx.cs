using datahelper; // Palitan ayon sa iyong Class Library namespace
using System;
using System.Data;

namespace finals
{
    public partial class UserDashboard : System.Web.UI.Page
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
                lblWelcomeName.Text = Session["FullName"]?.ToString();
                string tier = Session["MembershipType"]?.ToString() ?? "Silver";
                lblTier.Text = tier + " Tier";

                if (tier.Equals("Platinum", StringComparison.OrdinalIgnoreCase)) lblDiscount.Text = "15%";
                else if (tier.Equals("Gold", StringComparison.OrdinalIgnoreCase)) lblDiscount.Text = "10%";
                else lblDiscount.Text = "5%";
            }
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            pnlSuccess.Visible = false;
            pnlError.Visible = false;

            string current = txtCurrentPassword.Text.Trim();
            string newPass = txtNewPassword.Text.Trim();
            string confirm = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrEmpty(current) || string.IsNullOrEmpty(newPass) || string.IsNullOrEmpty(confirm))
            {
                lblError.Text = "All password fields are structural prerequisites and cannot be empty.";
                pnlError.Visible = true;
                return;
            }

            if (newPass != confirm)
            {
                lblError.Text = "Data mismatch: New target password and confirmation entry do not align.";
                pnlError.Visible = true;
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                string hashedCurrent = Encryption.HashPassword(current); 
                string hashedNew = Encryption.HashPassword(newPass);

                string checkQuery = $"SELECT COUNT(*) FROM Users WHERE UserId={userId} AND PasswordHash='{hashedCurrent}'";
                int matchCount = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkQuery));

                if (matchCount > 0)
                {
                    string updateQuery = $"UPDATE Users SET PasswordHash='{hashedNew}' WHERE UserId={userId}";
                    DatabaseHelper.ExecuteNonQuery(updateQuery);

                    pnlSuccess.Visible = true;
                    txtCurrentPassword.Text = ""; txtNewPassword.Text = ""; txtConfirmPassword.Text = "";
                }
                else
                {
                    lblError.Text = "Security Authorization Failed: Current password input is invalid.";
                    pnlError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "System Layer Interruption: " + ex.Message;
                pnlError.Visible = true;
            }
        }
    }
}
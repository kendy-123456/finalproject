using System;
using System.Web;
using System.Web.UI;

namespace finals
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Isagawa ang pagsusuri sa kasalukuyang URL path at session roles ng pahina
                CheckNavigationRules();
            }
        }

        private void CheckNavigationRules()
        {
            // 1. Alamin kung ano ang pangalan ng active file/page ngayon sa browser
            string currentPage = VirtualPathUtility.GetFileName(Request.Url.AbsolutePath).ToLower();

            // 2. Suriin kung ang binibisitang pahina ay isa sa mga pampublikong bintana
            bool isPublicPage = currentPage == "home.aspx" ||
                                currentPage == "login.aspx" ||
                                currentPage == "registration.aspx" ||
                                currentPage == "default.aspx";

            // Default State: Itago muna ang lahat ng secured panels
            pnlPublicMenu.Visible = false;
            pnlUserMenu.Visible = false;
            pnlAdminMenu.Visible = false;

            // 3. Ipatupad ang STRICT CONDITION: Kung nasa public pages o walang nakalog-in
            if (isPublicPage && Session["UserId"] == null)
            {
                pnlPublicMenu.Visible = true;
            }
            else
            {
                // Kung may active session (nakalog-in ang user o admin)
                if (Session["UserId"] != null && Session["Role"] != null)
                {
                    string role = Session["Role"].ToString().ToLower();

                    if (role == "admin")
                    {
                        // Kung ADMIN ang nakapasok, ipakita LAMANG ang admin menu options
                        pnlAdminMenu.Visible = true;

                        if (Session["FullName"] != null && lblAdminName != null)
                        {
                            lblAdminName.Text = Session["FullName"].ToString();
                        }
                        else if (Session["UserName"] != null && lblAdminName != null)
                        {
                            lblAdminName.Text = Session["UserName"].ToString();
                        }
                    }
                    else
                    {
                        // Kung REGULAR USER, ipakita ang para sa shop at profile registry
                        pnlUserMenu.Visible = true;

                        if (Session["FullName"] != null && lblUserName != null)
                        {
                            lblUserName.Text = Session["FullName"].ToString();
                        }
                        else if (Session["UserName"] != null && lblUserName != null)
                        {
                            lblUserName.Text = Session["UserName"].ToString();
                        }
                    }
                }
                else
                {
                    // Kung sakaling pumasok sa secured page pero walang session, ibalik sa public look
                    pnlPublicMenu.Visible = true;
                }
            }
        }
    }
}
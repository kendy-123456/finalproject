using System;
using datahelper;

namespace finals
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Pagwawakas sa kasalukuyang active authorization matrix sessions
            Session.Clear();
            Session.Abandon();

            // Ligtas na pagbabalik sa unauthenticated application portal core
            Response.Redirect("Login.aspx");
        }
    }
}
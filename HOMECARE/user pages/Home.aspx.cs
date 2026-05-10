using System;

namespace HOMECARE
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnBookNow_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/User Pages/Login.aspx");
            }
            else
            {
                Response.Redirect("~/User Pages/Services.aspx");
            }
        }
    }
}

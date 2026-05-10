using System;

namespace HOMECARE
{
    public partial class UserDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/User Pages/Login.aspx");
            }

            if (Convert.ToInt32(Session["Role"]) != 2)
            {
                Response.Redirect("~/User Pages/Login.aspx");
            }
        }
    }
}
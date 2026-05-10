using System;

namespace HOMECARE
{
    public partial class UserMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                lnkLogin.Visible = false;
                lnkSignUp.Visible = false;

                lnkDashboard.Visible = true;
                btnLogout.Visible = true;

                int role = Convert.ToInt32(Session["Role"]);

                if (role == 1)
                {
                    lnkHome.NavigateUrl = "~/Admin Pages/AdminHome.aspx";
                    lnkDashboard.NavigateUrl = "~/Admin Pages/AdminDashboard.aspx";
                    lnkProfile.Visible = false;
                }
                else
                {
                    lnkHome.NavigateUrl = "~/User Pages/Home.aspx";
                    lnkDashboard.NavigateUrl = "~/User Pages/UserDashboard.aspx";
                    lnkProfile.Visible = true;
                }
            }
            else
            {
                lnkLogin.Visible = true;
                lnkSignUp.Visible = true;

                lnkDashboard.Visible = false;
                lnkProfile.Visible = false;
                btnLogout.Visible = false;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/User Pages/Home.aspx");
        }
    }
}
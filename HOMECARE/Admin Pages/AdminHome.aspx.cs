using System;

namespace HOMECARE
{
    public partial class AdminHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Convert.ToInt32(Session["Role"]) != 1)
                Response.Redirect("~/User Pages/Login.aspx");
        }

        protected void btnDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/AdminDashboard.aspx");
        }

        protected void btnUsers_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/Users.aspx");
        }

        protected void btnServices_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/Services.aspx");
        }

        protected void btnBookings_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/Bookings.aspx");
        }
    }
}
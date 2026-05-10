using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace HOMECARE
{
    public partial class BookAppointment : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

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

            if (Request.QueryString["ServiceID"] == null)
            {
                Response.Redirect("~/User Pages/Services.aspx");
            }
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Appointments 
                                (UserID, ServiceID, AppointmentDate, AppointmentTime)
                                VALUES 
                                (@UserID, @ServiceID, @AppointmentDate, @AppointmentTime)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                cmd.Parameters.AddWithValue("@ServiceID", Request.QueryString["ServiceID"]);
                cmd.Parameters.AddWithValue("@AppointmentDate", Calendar1.SelectedDate);
                cmd.Parameters.AddWithValue("@AppointmentTime", DropDownList1.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("~/User Pages/MyAppointments.aspx");
        }

        private static void NewMethod(SqlCommand cmd)
        {

        }

        protected void txtDate_TextChanged(object sender, EventArgs e)
        {

        }

        protected void SqlDataSource1_Selecting(object sender, System.Web.UI.WebControls.SqlDataSourceSelectingEventArgs e)
        {

        }

        protected void Calendar1_SelectionChanged(object sender, EventArgs e)
        {
            DropDownList1.Items.Clear();
            DropDownList1.Items.Add(new ListItem("-- Choose Time --", "0"));
            DropDownList1.DataBind();
        }

        protected void Calendar1_DayRender(object sender, DayRenderEventArgs e)
        {
            if (e.Day.Date < DateTime.Today)
            {
                e.Day.IsSelectable = false;
                e.Cell.ForeColor = System.Drawing.Color.LightGray;
            }
        }
    }
}
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace HOMECARE.Admin_Pages
{
    public partial class Bookings : System.Web.UI.Page
    {
        string conn = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadBookings();
        }

        void LoadBookings()
        {
            using (SqlConnection con = new SqlConnection(conn))
            {
                string query = @"SELECT a.AppointmentID AS BookingID, u.Name AS ClientName, 
                                s.ServiceName AS Service, a.AppointmentDate AS Date, 
                                a.AppointmentTime AS Time
                                FROM Appointments a
                                JOIN Users u ON a.UserID = u.UserID
                                JOIN Services s ON a.ServiceID = s.ServiceID";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvBookings.DataSource = dt;
                gvBookings.DataBind();
            }
        }

        protected void gvBookings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteBooking")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(conn))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Appointments WHERE AppointmentID=@ID", con);
                    cmd.Parameters.AddWithValue("@ID", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadBookings();
            }
        }
    }
}
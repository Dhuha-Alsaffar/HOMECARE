using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace HOMECARE
{
    public partial class MyAppointments : System.Web.UI.Page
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

            if (!IsPostBack)
            {
                LoadAppointments();
            }
        }

        void LoadAppointments()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                    s.ServiceName,
                    FORMAT(a.AppointmentDate, 'dd MMM', 'en-US') AS AppointmentDate,
                    FORMAT(CAST(a.AppointmentTime AS datetime), 'hh:mm tt', 'en-US') AS AppointmentTime
                 FROM Appointments a
                 INNER JOIN Services s
                 ON a.ServiceID = s.ServiceID
                 WHERE a.UserID = @UserID
                 ORDER BY a.AppointmentDate, a.AppointmentTime";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvAppointments.DataSource = dt;
                gvAppointments.DataBind();
            }
        }
    }
}
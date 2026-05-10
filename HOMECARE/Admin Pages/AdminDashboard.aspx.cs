using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace HOMECARE
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string conn = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        void LoadStats()
        {
            using (SqlConnection con = new SqlConnection(conn))
            {
                con.Open();

                SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role=2", con);
                lblUsers.Text = cmd1.ExecuteScalar().ToString();

                SqlCommand cmd2 = new SqlCommand("SELECT COUNT(*) FROM Appointments", con);
                lblAppointments.Text = cmd2.ExecuteScalar().ToString();

                SqlCommand cmd3 = new SqlCommand("SELECT COUNT(*) FROM Services", con);
                lblServices.Text = cmd3.ExecuteScalar().ToString();
            }
        }
    }
}
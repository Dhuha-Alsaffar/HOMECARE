using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace HOMECARE
{
    public partial class Services : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/User Pages/Login.aspx");

            if (!IsPostBack)
                LoadServices();
        }

        void LoadServices()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT DISTINCT s.ServiceID, s.ServiceName, s.Description, s.Duration, s.Price 
                        FROM Services s
                        INNER JOIN Availability a ON s.ServiceID = a.ServiceID
                        WHERE a.AvailableDate >= GETDATE()";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvServices.DataSource = dt;
                gvServices.DataBind();
            }
        }

        protected void gvServices_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "BookService")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int serviceID = Convert.ToInt32(gvServices.DataKeys[index].Value);
                Response.Redirect("~/User Pages/BookAppointment.aspx?ServiceID=" + serviceID);
            }
        }
    }
}
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace HOMECARE.Admin_Pages
{
    public partial class Services : System.Web.UI.Page
    {
        string conn = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadServices();
        }

        void LoadServices()
        {
            using (SqlConnection con = new SqlConnection(conn))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Services", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvServices.DataSource = dt;
                gvServices.DataBind();
            }
        }

        public string GetStatus(int serviceID)
        {
            using (SqlConnection con = new SqlConnection(conn))
            {
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Availability WHERE ServiceID=@ID AND AvailableDate >= GETDATE()", con);
                cmd.Parameters.AddWithValue("@ID", serviceID);
                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0 ? "Available" : "Unavailable";
            }
        }

        public string GetStatusClass(int serviceID)
        {
            return GetStatus(serviceID) == "Available" ? "available" : "unavailable";
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/AddService.aspx");
        }

        protected void gvServices_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteService")
            {
                int serviceID = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection con = new SqlConnection(conn))
                {
                    con.Open();
                    SqlCommand cmd1 = new SqlCommand("DELETE FROM Availability WHERE ServiceID=@ID", con);
                    cmd1.Parameters.AddWithValue("@ID", serviceID);
                    cmd1.ExecuteNonQuery();

                    SqlCommand cmd2 = new SqlCommand("DELETE FROM Services WHERE ServiceID=@ID", con);
                    cmd2.Parameters.AddWithValue("@ID", serviceID);
                    cmd2.ExecuteNonQuery();
                }
                LoadServices();
            }
        }

        protected void gvServices_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvServices.EditIndex = e.NewEditIndex;
            LoadServices();
        }

        protected void gvServices_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvServices.EditIndex = -1;
            LoadServices();
        }

        protected void gvServices_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int serviceID = Convert.ToInt32(gvServices.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvServices.Rows[e.RowIndex];

            string name = ((TextBox)row.FindControl("txtName")).Text;
            string desc = ((TextBox)row.FindControl("txtDesc")).Text;
            string price = ((TextBox)row.FindControl("txtPrice")).Text;
            string duration = ((TextBox)row.FindControl("txtDuration")).Text;

            using (SqlConnection con = new SqlConnection(conn))
            {
                string query = "UPDATE Services SET ServiceName=@Name, Description=@Desc, Price=@Price, Duration=@Duration WHERE ServiceID=@ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Desc", desc);
                cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(price));
                cmd.Parameters.AddWithValue("@Duration", duration);
                cmd.Parameters.AddWithValue("@ID", serviceID);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            gvServices.EditIndex = -1;
            LoadServices();
        }
    }
}
using System;
using System.Configuration;
using System.Data.SqlClient;

namespace HOMECARE
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT UserID, Name, Role
                                 FROM Users
                                 WHERE Email = @Email AND Password = @Password";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    Session["UserID"] = reader["UserID"].ToString();
                    Session["Name"] = reader["Name"].ToString();
                    Session["Role"] = reader["Role"].ToString();

                    int role = Convert.ToInt32(reader["Role"]);

                    if (role == 1)
                    {
                        Response.Redirect("~/Admin Pages/AdminHome.aspx");
                    }
                    else
                    {
                        Response.Redirect("~/User Pages/UserDashboard.aspx");
                    }
                }
                else
                {
                    lblMessage.Text = "Invalid email or password.";
                    lblMessage.CssClass = "msg-error";
                }
            }
        }
    }
}
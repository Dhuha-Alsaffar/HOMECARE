using System;
using System.Configuration;
using System.Data.SqlClient;

namespace HOMECARE
{
    public partial class Profile : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/User Pages/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        void LoadProfile()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT Name, Email, Phone, Password FROM Users WHERE UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtName.Text = reader["Name"].ToString();
                    txtEmail.Text = reader["Email"].ToString();
                    txtPhone.Text = reader["Phone"].ToString().Trim();
                    txtPassword.Text = reader["Password"].ToString();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"UPDATE Users
                                 SET Name = @Name,
                                     Email = @Email,
                                     Phone = @Phone,
                                     Password = @Password
                                 WHERE UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                cmd.ExecuteNonQuery();

                Session["Name"] = txtName.Text.Trim();

                lblMessage.Text = "Profile updated successfully.";
                lblMessage.CssClass = "msg-success";
            }
        }
    }
}
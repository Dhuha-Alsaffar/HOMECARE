using System;
using System.Configuration;
using System.Data.SqlClient;

namespace HOMECARE
{
    public partial class SignUp : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSignUp_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            if (txtPassword.Text.Length < 5)
            {
                lblMessage.Text = "Password must be at least 5 characters.";
                lblMessage.CssClass = "msg-error";
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    lblMessage.Text = "This email is already registered.";
                    lblMessage.CssClass = "msg-error";
                    return;
                }

                string insertQuery = @"INSERT INTO Users (Name, Email, Password, Phone, Role)
                                       VALUES (@Name, @Email, @Password, @Phone, 2)";

                SqlCommand cmd = new SqlCommand(insertQuery, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());

                cmd.ExecuteNonQuery();

                lblMessage.Text = "Account created successfully. You can login now.";
                lblMessage.CssClass = "msg-success";

                txtName.Text = "";
                txtEmail.Text = "";
                txtPhone.Text = "";
                txtPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
        }
    }
}
using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HOMECARE.Admin_Pages
{
    public partial class AddUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string conn = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;
            using (SqlConnection con = new SqlConnection(conn))
            {
                string query = "INSERT INTO Users (Name, Phone, Email, Password, Role) VALUES (@Name, @Phone, @Email, @Password, 2)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                lblMsg.Text = "✅ User added successfully!";
                lblMsg.CssClass = "msg msg-success";
                txtName.Text = txtPhone.Text = txtEmail.Text = txtPassword.Text = "";
            }
        }
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/Users.aspx");
        }
    }
}
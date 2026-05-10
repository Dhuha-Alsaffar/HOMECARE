using System;
using System.Data.SqlClient;
using System.Configuration;

namespace HOMECARE.Admin_Pages
{
    public partial class AddService : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string conn = ConfigurationManager.ConnectionStrings["HomeCareConn"].ConnectionString;
            using (SqlConnection con = new SqlConnection(conn))
            {
                con.Open();

                // 1. أضيفي الخدمة
                string q1 = "INSERT INTO Services (ServiceName, Description, Price, Duration) VALUES (@Name, @Desc, @Price, @Duration); SELECT SCOPE_IDENTITY()";
                SqlCommand cmd1 = new SqlCommand(q1, con);
                cmd1.Parameters.AddWithValue("@Name", txtName.Text);
                cmd1.Parameters.AddWithValue("@Desc", txtDesc.Text);
                cmd1.Parameters.AddWithValue("@Price", txtPrice.Text);
                cmd1.Parameters.AddWithValue("@Duration", txtDuration.Text);
                int serviceID = Convert.ToInt32(cmd1.ExecuteScalar());

                // 2. أضيفي الأوقات المتاحة
                if (txtFrom.Text != "" && txtUntil.Text != "" && txtTimeFrom.Text != "")
                {
                    DateTime fromDate = DateTime.Parse(txtFrom.Text);
                    DateTime untilDate = DateTime.Parse(txtUntil.Text);

                    for (DateTime d = fromDate; d <= untilDate; d = d.AddDays(1))
                    {
                        string q2 = "INSERT INTO Availability (ServiceID, AvailableDate, AvailableTime) VALUES (@SID, @Date, @Time)";
                        SqlCommand cmd2 = new SqlCommand(q2, con);
                        cmd2.Parameters.AddWithValue("@SID", serviceID);
                        cmd2.Parameters.AddWithValue("@Date", d.ToString("yyyy-MM-dd"));
                        cmd2.Parameters.AddWithValue("@Time", txtTimeFrom.Text);
                        cmd2.ExecuteNonQuery();
                    }
                }

                lblMsg.Text = "✅ Service added successfully!";
                lblMsg.CssClass = "msg msg-success";
                txtName.Text = txtDesc.Text = txtPrice.Text = txtDuration.Text = "";
            }
        }
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin Pages/Services.aspx");
        }
    }
}
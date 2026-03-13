using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Users
{
    public partial class UserList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Users ORDER BY CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        protected void gvUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsers.PageIndex = e.NewPageIndex;
            LoadUsers();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteUser")
            {
                DeleteUser(userId);
            }
            else if (e.CommandName == "MakeAdmin")
            {
                UpdateRole(userId, "Admin");
            }
            else if (e.CommandName == "MakeCustomer")
            {
                UpdateRole(userId, "Customer");
            }
        }

        private void UpdateRole(int userId, string newRole)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Users SET Role = @Role WHERE UserId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Role", newRole);
                cmd.Parameters.AddWithValue("@Id", userId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            LoadUsers();
        }

        private void DeleteUser(int userId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Basic cleanup or check (optional: prevent self-delete)
                string sql = "DELETE FROM Users WHERE UserId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", userId);
                conn.Open();
                try {
                    cmd.ExecuteNonQuery();
                } catch (Exception) {
                    // Logic for failed delete (FKey constraints)
                }
            }
            LoadUsers();
        }
    }
}

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace SastoSaleNepal.Customer
{
    public partial class Orders : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            string email = User.Identity.Name;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT o.OrderId, o.OrderDate, o.TotalAmount, o.Status 
                               FROM Orders o 
                               JOIN Users u ON o.UserId = u.UserId 
                               WHERE u.Email = @Email 
                               ORDER BY o.OrderDate DESC";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", email);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptOrders.DataSource = dt;
                rptOrders.DataBind();

                phNoOrders.Visible = (dt.Rows.Count == 0);
            }
        }
    }
}

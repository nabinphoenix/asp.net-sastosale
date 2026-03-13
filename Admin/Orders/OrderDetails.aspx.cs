using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace SastoSaleNepal.Admin.Orders
{
    public partial class OrderDetails : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
        int orderId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
                orderId = Convert.ToInt32(Request.QueryString["id"]);

            if (orderId == 0) Response.Redirect("OrderList.aspx");

            if (!IsPostBack)
            {
                LoadOrderData();
            }
        }

        private void LoadOrderData()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Load Master Order & User Data
                string sql = @"SELECT o.*, u.FullName, u.Email, u.PhoneNumber 
                               FROM Orders o 
                               JOIN Users u ON o.UserId = u.UserId 
                               WHERE o.OrderId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", orderId);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    litOrderIdTitle.Text = dr["OrderId"].ToString();
                    litStatus.Text = dr["Status"].ToString();
                    litStatusClass.Text = GetStatusClass(dr["Status"].ToString());
                    litGrandTotal.Text = Convert.ToDecimal(dr["TotalAmount"]).ToString("N0");
                    litCustomerName.Text = dr["FullName"].ToString();
                    litCustomerEmail.Text = dr["Email"].ToString();
                    litCustomerPhone.Text = dr["PhoneNumber"] == DBNull.Value ? "N/A" : dr["PhoneNumber"].ToString();
                    litAddress.Text = dr["ShippingAddress"].ToString();
                    litLastUpdate.Text = Convert.ToDateTime(dr["OrderDate"]).ToString("MMM dd, yyyy HH:mm");
                    ddlStatus.SelectedValue = dr["Status"].ToString();
                }
                dr.Close();

                // Load Order Items
                string itemsSql = @"SELECT oi.*, p.Name, p.ImageUrl, p.CategoryId, (oi.UnitPrice * oi.Quantity) as Subtotal 
                                   FROM OrderItems oi 
                                   JOIN Products p ON oi.ProductId = p.ProductId 
                                   WHERE oi.OrderId = @Id";
                SqlDataAdapter da = new SqlDataAdapter(itemsSql, conn);
                da.SelectCommand.Parameters.AddWithValue("@Id", orderId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptItems.DataSource = dt;
                rptItems.DataBind();
            }
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Orders SET Status = @Status WHERE OrderId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                cmd.Parameters.AddWithValue("@Id", orderId);
                conn.Open();
                cmd.ExecuteNonQuery();
                LoadOrderData();
            }
        }

        protected string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Pending": return "bg-warning-subtle text-warning";
                case "Processing": return "bg-info-subtle text-info";
                case "Shipped": return "bg-primary-subtle text-primary";
                case "Delivered": return "bg-success-subtle text-success";
                case "Cancelled": return "bg-danger-subtle text-danger";
                default: return "bg-secondary-subtle text-secondary";
            }
        }
    }
}

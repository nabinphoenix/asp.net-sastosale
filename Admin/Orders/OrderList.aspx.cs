using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Orders
{
    public partial class OrderList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        protected void FilterOrders(object sender, EventArgs e)
        {
            LoadOrders();
        }

        private void LoadOrders()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT o.*, u.FullName, u.Email 
                               FROM Orders o 
                               JOIN Users u ON o.UserId = u.UserId";
                
                if (ddlStatusFilter.SelectedValue != "All")
                {
                    sql += " WHERE o.Status = @Status";
                }
                sql += " ORDER BY o.OrderDate DESC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (ddlStatusFilter.SelectedValue != "All")
                {
                    cmd.Parameters.AddWithValue("@Status", ddlStatusFilter.SelectedValue);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

        protected void gvOrders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvOrders.PageIndex = e.NewPageIndex;
            LoadOrders();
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

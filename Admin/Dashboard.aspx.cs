using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadRecentOrders();
                CheckInventory();
            }
        }

        private void LoadStats()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                    SELECT SUM(TotalAmount) FROM Orders WHERE Status != 'Cancelled';
                    SELECT COUNT(*) FROM Orders;
                    SELECT COUNT(*) FROM Users WHERE Role = 'Customer';
                    SELECT COUNT(*) FROM Products WHERE IsActive = 1;";

                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    // Revenue
                    if (dr.Read()) litRevenue.Text = (dr[0] == DBNull.Value) ? "0" : Convert.ToDecimal(dr[0]).ToString("N0");
                    
                    // Orders
                    dr.NextResult();
                    if (dr.Read()) litOrders.Text = dr[0].ToString();

                    // Users
                    dr.NextResult();
                    if (dr.Read()) litUsers.Text = dr[0].ToString();

                    // Products
                    dr.NextResult();
                    if (dr.Read()) litProducts.Text = dr[0].ToString();
                }
            }
        }

        private void LoadRecentOrders()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT o.OrderId, o.TotalAmount, o.Status, o.OrderDate, u.FullName, u.Email 
                               FROM Orders o 
                               JOIN Users u ON o.UserId = u.UserId";
                
                if (ddlDashboardStatusFilter.SelectedValue != "All")
                {
                    sql += " WHERE o.Status = @Status";
                }
                
                sql += " ORDER BY o.OrderDate DESC";
                
                SqlCommand cmd = new SqlCommand(sql, conn);
                if (ddlDashboardStatusFilter.SelectedValue != "All")
                {
                    cmd.Parameters.AddWithValue("@Status", ddlDashboardStatusFilter.SelectedValue);
                }
                
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

        protected void ddlDashboardStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            gvOrders.PageIndex = 0; // Reset to first page
            LoadRecentOrders();
        }

        private void CheckInventory()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // First check if LowStockThreshold column exists
                    conn.Open();
                    string checkColumnSql = @"SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS 
                                              WHERE TABLE_NAME = 'Products' AND COLUMN_NAME = 'LowStockThreshold'";
                    SqlCommand checkCmd = new SqlCommand(checkColumnSql, conn);
                    bool hasThresholdColumn = (int)checkCmd.ExecuteScalar() > 0;

                    string sql;
                    if (hasThresholdColumn)
                    {
                        sql = @"SELECT ProductId, Name, StockQuantity FROM Products 
                                WHERE StockQuantity <= ISNULL(LowStockThreshold, 10) AND IsActive = 1";
                    }
                    else
                    {
                        sql = "SELECT ProductId, Name, StockQuantity FROM Products WHERE StockQuantity <= 10 AND IsActive = 1";
                    }

                    SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    
                    int lowStockCount = dt.Rows.Count;
                    
                    if (lowStockCount > 0)
                    {
                        divLowStock.Visible = true;
                        litLowStockCount.Text = lowStockCount.ToString();
                        rptLowStock.DataSource = dt;
                        rptLowStock.DataBind();
                    }
                    else
                    {
                        divLowStock.Visible = false;
                    }
                }
            }
            catch (Exception ex)
            {
                // Show error panel with meaningful message instead of blank state
                divLowStock.Visible = false;
                divLowStockError.Visible = true;
                litLowStockError.Text = "Inventory check failed: " + ex.Message;
            }
        }

        protected void gvOrders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvOrders.PageIndex = e.NewPageIndex;
            LoadRecentOrders();
        }

        protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DataRowView drv = (DataRowView)e.Row.DataItem;
                string status = drv["Status"].ToString();
                DropDownList ddl = (DropDownList)e.Row.FindControl("ddlStatus");
                if (ddl != null)
                {
                    ddl.SelectedValue = status;
                    SetDropdownColor(ddl, status);
                }
            }
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddl = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddl.NamingContainer;
            HiddenField hfOrderId = (HiddenField)row.FindControl("hfOrderId");

            if (hfOrderId != null)
            {
                int orderId = Convert.ToInt32(hfOrderId.Value);
                string newStatus = ddl.SelectedValue;

                UpdateOrderStatus(orderId, newStatus);
                SetDropdownColor(ddl, newStatus);
                
                // Refresh stats as they depend on status
                LoadStats();
            }
        }

        private void UpdateOrderStatus(int orderId, string status)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Orders SET Status = @Status WHERE OrderId = @OrderId";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@OrderId", orderId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void SetDropdownColor(DropDownList ddl, string status)
        {
            ddl.CssClass = "status-badge form-select form-select-sm border-0 fw-bold ";
            switch (status)
            {
                case "Pending": ddl.CssClass += "text-warning bg-warning-subtle"; break;
                case "Processing": ddl.CssClass += "text-info bg-info-subtle"; break;
                case "Shipped": ddl.CssClass += "text-primary bg-primary-subtle"; break;
                case "Delivered": ddl.CssClass += "text-success bg-success-subtle"; break;
                case "Cancelled": ddl.CssClass += "text-danger bg-danger-subtle"; break;
                default: ddl.CssClass += "text-secondary bg-secondary-subtle"; break;
            }
        }
    }
}

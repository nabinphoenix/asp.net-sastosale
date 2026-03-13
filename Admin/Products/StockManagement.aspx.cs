using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Products
{
    public partial class StockManagement : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["filter"] != null)
                {
                    ddlStatus.SelectedValue = Request.QueryString["filter"];
                }
                LoadInventory();
                LoadStats();
            }
        }

        private void LoadStats()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                    SELECT COUNT(*) FROM Products WHERE StockQuantity <= ISNULL(LowStockThreshold, 10) AND StockQuantity > 0 AND IsActive = 1;
                    SELECT ISNULL(SUM(StockQuantity), 0) FROM Products WHERE IsActive = 1;
                    SELECT COUNT(*) FROM Products WHERE StockQuantity = 0 AND IsActive = 1;";
                
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read()) litLowStock.Text = dr[0].ToString();
                    dr.NextResult();
                    if (dr.Read()) litTotalStock.Text = dr[0].ToString();
                    dr.NextResult();
                    if (dr.Read()) litOutOfStock.Text = dr[0].ToString();
                }
            }
        }

        private void LoadInventory()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.ProductId, p.Name, p.StockQuantity, ISNULL(p.LowStockThreshold, 10) AS LowStockThreshold, c.CategoryName 
                               FROM Products p 
                               JOIN Categories c ON p.CategoryId = c.CategoryId 
                               WHERE p.IsActive = 1";

                if (ddlStatus.SelectedValue == "Low")
                    sql += " AND p.StockQuantity <= ISNULL(p.LowStockThreshold, 10) AND p.StockQuantity > 0";
                else if (ddlStatus.SelectedValue == "Out")
                    sql += " AND p.StockQuantity = 0";

                if (!string.IsNullOrEmpty(txtSearch.Text))
                    sql += " AND p.Name LIKE @Search";

                sql += " ORDER BY p.StockQuantity ASC";

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (!string.IsNullOrEmpty(txtSearch.Text))
                    cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvInventory.DataSource = dt;
                gvInventory.DataBind();
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            gvInventory.PageIndex = 0;
            LoadInventory();
        }

        protected void gvInventory_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvInventory.PageIndex = e.NewPageIndex;
            LoadInventory();
        }

        protected void gvInventory_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "AddStock" || e.CommandName == "SubStock")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                int productId = (int)gvInventory.DataKeys[rowIndex].Value;
                GridViewRow row = gvInventory.Rows[rowIndex];
                TextBox txtAdjust = (TextBox)row.FindControl("txtAdjust");

                if (int.TryParse(txtAdjust.Text, out int qty) && qty > 0)
                {
                    if (e.CommandName == "SubStock") qty = -qty;

                    if (UpdateStock(productId, qty))
                    {
                        ShowMessage("Stock updated successfully.", false);
                        LoadInventory();
                        LoadStats();
                    }
                }
                else
                {
                    ShowMessage("Please enter a valid positive number.", true);
                }
            }
        }

        private bool UpdateStock(int productId, int change)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    // Check if subtraction leads to < 0
                    if (change < 0)
                    {
                        string checkSql = "SELECT StockQuantity FROM Products WHERE ProductId = @Pid";
                        SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                        checkCmd.Parameters.AddWithValue("@Pid", productId);
                        int current = Convert.ToInt32(checkCmd.ExecuteScalar());
                        if (current + change < 0)
                        {
                            ShowMessage("Stock cannot be decreased below zero.", true);
                            return false;
                        }
                    }

                    string sql = "UPDATE Products SET StockQuantity = StockQuantity + @Change WHERE ProductId = @Pid";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Change", change);
                    cmd.Parameters.AddWithValue("@Pid", productId);
                    cmd.ExecuteNonQuery();
                    return true;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error updating stock: " + ex.Message, true);
                return false;
            }
        }

        private void ShowMessage(string msg, bool isError)
        {
            divMsg.Visible = true;
            divMsg.Attributes["class"] = isError ? "alert alert-danger py-2 small mb-3" : "alert alert-success py-2 small mb-3";
            litMsg.Text = msg;
        }

        private int SafeToInt(object val, int defaultValue)
        {
            if (val == null || val == DBNull.Value) return defaultValue;
            return Convert.ToInt32(val);
        }

        protected bool IsLowStock(object stock, object threshold)
        {
            int s = SafeToInt(stock, 0);
            int t = SafeToInt(threshold, 10);
            return s <= t && s > 0;
        }

        protected string GetStatusClass(object stock, object threshold)
        {
            int s = SafeToInt(stock, 0);
            int t = SafeToInt(threshold, 10);
            if (s == 0) return "bg-danger text-white";
            if (s <= t) return "bg-warning text-dark";
            return "bg-success text-white";
        }

        protected string GetStatusText(object stock, object threshold)
        {
            int s = SafeToInt(stock, 0);
            int t = SafeToInt(threshold, 10);
            if (s == 0) return "Out of Stock";
            if (s <= t) return "Low Stock";
            return "In Stock";
        }
    }
}


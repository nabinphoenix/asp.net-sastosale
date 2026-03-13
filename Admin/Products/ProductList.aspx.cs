using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Products
{
    public partial class ProductList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.*, c.CategoryName 
                               FROM Products p 
                               JOIN Categories c ON p.CategoryId = c.CategoryId 
                               ORDER BY p.CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        protected void gvProducts_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvProducts.PageIndex = e.NewPageIndex;
            LoadProducts();
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteProduct")
            {
                int productId = Convert.ToInt32(e.CommandArgument);
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "DELETE FROM Products WHERE ProductId = @Id";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Id", productId);
                    conn.Open();
                    try {
                        cmd.ExecuteNonQuery();
                        LoadProducts();
                    } catch (Exception) {
                        // Likely foreign key constraint if ordered
                        string deactivateSql = "UPDATE Products SET IsActive = 0 WHERE ProductId = @Id";
                        SqlCommand deactCmd = new SqlCommand(deactivateSql, conn);
                        deactCmd.Parameters.AddWithValue("@Id", productId);
                        deactCmd.ExecuteNonQuery();
                        LoadProducts();
                    }
                }
            }
        }
    }
}

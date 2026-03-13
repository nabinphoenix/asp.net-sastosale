using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Categories
{
    public partial class CategoryList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                    SELECT c1.*, ISNULL(c2.CategoryName, 'Root') as ParentCategoryName,
                    (SELECT COUNT(*) FROM Products p WHERE p.CategoryId = c1.CategoryId) as ProductCount
                    FROM Categories c1
                    LEFT JOIN Categories c2 ON c1.ParentCategoryId = c2.CategoryId
                    ORDER BY ISNULL(c1.ParentCategoryId, 0), c1.CategoryName";
                
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptCategories.DataSource = dt;
                rptCategories.DataBind();
            }
        }

        protected void DeleteCategory(object sender, CommandEventArgs e)
        {
            int categoryId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM Categories WHERE CategoryId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", categoryId);
                conn.Open();
                try {
                    cmd.ExecuteNonQuery();
                    LoadCategories();
                } catch (Exception) {
                    // Handle error if products exist
                }
            }
        }
    }
}

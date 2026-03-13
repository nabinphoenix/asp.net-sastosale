using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace SastoSaleNepal.Admin.Categories
{
    public partial class AddEditCategory : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
        int categoryId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
                categoryId = Convert.ToInt32(Request.QueryString["id"]);

            if (!IsPostBack)
            {
                LoadParentCategories();
                if (categoryId > 0)
                {
                    LoadCategory();
                    litPageTitle.Text = "Edit Category";
                }
            }
        }

        private void LoadParentCategories()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT CategoryId, CategoryName FROM Categories WHERE ParentCategoryId IS NULL";
                if (categoryId > 0) sql += " AND CategoryId != @Id"; // Prevent auto-parenting

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (categoryId > 0) cmd.Parameters.AddWithValue("@Id", categoryId);
                
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlParent.DataSource = dt;
                ddlParent.DataTextField = "CategoryName";
                ddlParent.DataValueField = "CategoryId";
                ddlParent.DataBind();
                ddlParent.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Root --", "0"));
            }
        }

        private void LoadCategory()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Categories WHERE CategoryId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", categoryId);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["CategoryName"].ToString();
                    txtDescription.Text = dr["Description"].ToString();
                    if (dr["ParentCategoryId"] != DBNull.Value)
                        ddlParent.SelectedValue = dr["ParentCategoryId"].ToString();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "";
                    if (categoryId == 0)
                    {
                        sql = "INSERT INTO Categories (CategoryName, ParentCategoryId, Description) VALUES (@Name, @Parent, @Desc)";
                    }
                    else
                    {
                        sql = "UPDATE Categories SET CategoryName=@Name, ParentCategoryId=@Parent, Description=@Desc WHERE CategoryId=@Id";
                    }

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Parent", ddlParent.SelectedValue == "0" ? (object)DBNull.Value : ddlParent.SelectedValue);
                    cmd.Parameters.AddWithValue("@Desc", txtDescription.Text.Trim());
                    if (categoryId > 0) cmd.Parameters.AddWithValue("@Id", categoryId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    Response.Redirect("CategoryList.aspx");
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<div class='alert alert-danger mt-3'>Error: " + ex.Message + "</div>";
            }
        }
    }
}

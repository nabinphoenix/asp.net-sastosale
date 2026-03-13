using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace SastoSaleNepal.Admin.Products
{
    public partial class AddEditProduct : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
        int productId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
                productId = Convert.ToInt32(Request.QueryString["id"]);

            if (!IsPostBack)
            {
                LoadCategories();
                if (productId > 0)
                {
                    LoadProduct();
                    litPageTitle.Text = "Edit Product";
                    btnSave.Text = "Update Product";
                }
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryId";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Category --", "0"));
            }
        }

        private void LoadProduct()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Products WHERE ProductId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", productId);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["Name"].ToString();
                    txtDescription.Text = dr["Description"].ToString();
                    txtPrice.Text = dr["Price"].ToString();
                    txtStock.Text = dr["StockQuantity"].ToString();
                    txtThreshold.Text = dr["LowStockThreshold"].ToString();
                    chkActive.Checked = Convert.ToBoolean(dr["IsActive"]);
                    ddlCategory.SelectedValue = dr["CategoryId"].ToString();
                    imgPreview.ImageUrl = ResolveUrl(dr["ImageUrl"].ToString());
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string imgUrl = imgPreview.ImageUrl; // Keep old image if not uploading new

                if (fuProduct.HasFile)
                {
                    string ext = Path.GetExtension(fuProduct.FileName).ToLower();
                    if (ext == ".jpg" || ext == ".png" || ext == ".jpeg" || ext == ".jfif" || ext == ".webp" || ext == ".avif")
                    {
                        string fileName = Guid.NewGuid().ToString() + ext;
                        string folderPath = Server.MapPath("~/Assets/uploads/products/");
                        if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);
                        
                        fuProduct.SaveAs(folderPath + fileName);
                        imgUrl = "~/Assets/uploads/products/" + fileName;
                    }
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "";
                    if (productId == 0)
                    {
                        sql = @"INSERT INTO Products (Name, Description, Price, CategoryId, ImageUrl, StockQuantity, LowStockThreshold, IsActive) 
                                VALUES (@Name, @Desc, @Price, @Cat, @Img, @Stock, @Thresh, @Active)";
                    }
                    else
                    {
                        sql = @"UPDATE Products SET Name=@Name, Description=@Desc, Price=@Price, CategoryId=@Cat, 
                                ImageUrl=@Img, StockQuantity=@Stock, LowStockThreshold=@Thresh, IsActive=@Active 
                                WHERE ProductId = @Id";
                    }

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Desc", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));
                    cmd.Parameters.AddWithValue("@Cat", ddlCategory.SelectedValue);
                    cmd.Parameters.AddWithValue("@Img", imgUrl);
                    cmd.Parameters.AddWithValue("@Stock", Convert.ToInt32(txtStock.Text));
                    cmd.Parameters.AddWithValue("@Thresh", Convert.ToInt32(txtThreshold.Text));
                    cmd.Parameters.AddWithValue("@Active", chkActive.Checked);
                    if (productId > 0) cmd.Parameters.AddWithValue("@Id", productId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    Response.Redirect("ProductList.aspx");
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<div class='alert alert-danger mt-3'>Error: " + ex.Message + "</div>";
            }
        }
    }
}

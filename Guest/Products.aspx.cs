using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Guest
{
    public partial class Products : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadProducts();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Categories ORDER BY CategoryName";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptCategories.DataSource = dt;
                rptCategories.DataBind();
            }
        }

        private void LoadProducts()
        {
            string catId = Request.QueryString["cat"];
            string search = Request.QueryString["q"];

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.*, c.CategoryName,
                               ISNULL((SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews WHERE ProductId = p.ProductId), 0) as AvgRating,
                               ISNULL((SELECT COUNT(*) FROM Reviews WHERE ProductId = p.ProductId), 0) as ReviewCount
                               FROM Products p 
                               JOIN Categories c ON p.CategoryId = c.CategoryId 
                               WHERE p.IsActive = 1";

                if (!string.IsNullOrEmpty(catId))
                    sql += " AND p.CategoryId = @CatId";
                if (!string.IsNullOrEmpty(search))
                    sql += " AND (p.Name LIKE @Search OR p.Description LIKE @Search)";

                // Price Filter
                string[] prices = ddlPrice.SelectedValue.Split('-');
                sql += " AND p.Price BETWEEN " + prices[0] + " AND " + prices[1];

                // Sorting
                switch (ddlSort.SelectedValue)
                {
                    case "PriceAsc": sql += " ORDER BY p.Price ASC"; break;
                    case "PriceDesc": sql += " ORDER BY p.Price DESC"; break;
                    default: sql += " ORDER BY p.CreatedAt DESC"; break;
                }

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (!string.IsNullOrEmpty(catId)) cmd.Parameters.AddWithValue("@CatId", catId);
                if (!string.IsNullOrEmpty(search)) cmd.Parameters.AddWithValue("@Search", "%" + search + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptProducts.DataSource = dt;
                rptProducts.DataBind();

                phEmpty.Visible = (dt.Rows.Count == 0);
                
                if (!string.IsNullOrEmpty(catId) && dt.Rows.Count > 0)
                    litTitle.Text = dt.Rows[0]["CategoryName"].ToString();
                else if (!string.IsNullOrEmpty(search))
                    litTitle.Text = "Results for '" + search + "'";
                else
                    litTitle.Text = "All Products";
            }
        }

        public string SafeAttribute(object val)
        {
            if (val == null || string.IsNullOrWhiteSpace(val.ToString())) return "";
            string value = val.ToString();
            if (value.StartsWith("~")) return ResolveUrl(value);
            return value.Replace("'", "&apos;");
        }

        protected string GetStars(object rating)
        {
            int r = Convert.ToInt32(Math.Round(Convert.ToDouble(rating)));
            string stars = "";
            for (int i = 1; i <= 5; i++)
            {
                if (i <= r) stars += "<i class='bi bi-star-fill text-warning'></i>";
                else stars += "<i class='bi bi-star text-muted'></i>";
            }
            return stars;
        }

        [System.Web.Services.WebMethod]
        public static object AddToCart(int productId, int qty, string size)
        {
            try
            {
                var context = System.Web.HttpContext.Current;
                if (!context.User.Identity.IsAuthenticated)
                {
                    return new { success = false, message = "Please login to add items to cart", requireLogin = true };
                }

                if (qty < 1) qty = 1;

                string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
                string email = context.User.Identity.Name;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    
                    // Get UserId
                    string userSql = "SELECT UserId FROM Users WHERE Email = @Email";
                    SqlCommand userCmd = new SqlCommand(userSql, conn);
                    userCmd.Parameters.AddWithValue("@Email", email);
                    object userIdObj = userCmd.ExecuteScalar();
                    
                    if (userIdObj == null)
                    {
                        return new { success = false, message = "User not found" };
                    }
                    
                    int userId = (int)userIdObj;

                    // Check if product with same size already in cart
                    string checkSql = "SELECT CartId FROM Cart WHERE UserId = @UserId AND ProductId = @ProductId AND (Size = @Size OR (Size IS NULL AND @Size IS NULL))";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);
                    checkCmd.Parameters.AddWithValue("@Size", (object)size ?? DBNull.Value);
                    object cartIdObj = checkCmd.ExecuteScalar();

                    if (cartIdObj != null)
                    {
                        // Update quantity
                        string updateSql = "UPDATE Cart SET Quantity = Quantity + @Qty WHERE CartId = @CartId";
                        SqlCommand updateCmd = new SqlCommand(updateSql, conn);
                        updateCmd.Parameters.AddWithValue("@Qty", qty);
                        updateCmd.Parameters.AddWithValue("@CartId", (int)cartIdObj);
                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        // Insert new cart item
                        string insertSql = "INSERT INTO Cart (UserId, ProductId, Quantity, Size) VALUES (@UserId, @ProductId, @Qty, @Size)";
                        SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                        insertCmd.Parameters.AddWithValue("@UserId", userId);
                        insertCmd.Parameters.AddWithValue("@ProductId", productId);
                        insertCmd.Parameters.AddWithValue("@Qty", qty);
                        insertCmd.Parameters.AddWithValue("@Size", (object)size ?? DBNull.Value);
                        insertCmd.ExecuteNonQuery();
                    }

                    // Get updated cart count and total
                    string countSql = "SELECT SUM(Quantity) FROM Cart WHERE UserId = @UserId";
                    SqlCommand countCmd = new SqlCommand(countSql, conn);
                    countCmd.Parameters.AddWithValue("@UserId", userId);
                    object countObj = countCmd.ExecuteScalar();
                    int cartCount = (countObj == null || countObj == DBNull.Value) ? 0 : Convert.ToInt32(countObj);

                    string totalSql = "SELECT SUM(c.Quantity * p.Price) FROM Cart c JOIN Products p ON c.ProductId = p.ProductId WHERE c.UserId = @UserId";
                    SqlCommand totalCmd = new SqlCommand(totalSql, conn);
                    totalCmd.Parameters.AddWithValue("@UserId", userId);
                    object totalObj = totalCmd.ExecuteScalar();
                    decimal cartTotal = (totalObj == null || totalObj == DBNull.Value) ? 0 : Convert.ToDecimal(totalObj);

                    // Get the product's CategoryId for recommendations
                    string catSql = "SELECT CategoryId FROM Products WHERE ProductId = @Pid";
                    SqlCommand catCmd = new SqlCommand(catSql, conn);
                    catCmd.Parameters.AddWithValue("@Pid", productId);
                    object catObj = catCmd.ExecuteScalar();
                    int categoryId = (catObj == null) ? 0 : Convert.ToInt32(catObj);

                    return new { success = true, message = "Added to cart successfully!", cartCount = cartCount, cartTotal = cartTotal, categoryId = categoryId };
                }
            }
            catch (Exception ex)
            {
                return new { success = false, message = "Error: " + ex.Message };
            }
        }

        [System.Web.Services.WebMethod]
        public static object GetRecommendations(int productId, int categoryId)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // Get top 4 products from same category ordered by Price DESC (highest price first), exclude current product
                    string sql = @"SELECT TOP 4 ProductId, Name, Price, ImageUrl
                                   FROM Products 
                                   WHERE CategoryId = @CatId AND ProductId <> @ProdId AND IsActive = 1
                                   ORDER BY Price DESC";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@CatId", categoryId);
                    cmd.Parameters.AddWithValue("@ProdId", productId);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    var list = new System.Collections.Generic.List<object>();
                    while (dr.Read())
                    {
                        list.Add(new {
                            productId = (int)dr["ProductId"],
                            name = dr["Name"].ToString(),
                            price = Convert.ToDecimal(dr["Price"]),
                            imageUrl = dr["ImageUrl"].ToString(),
                            oldPrice = (decimal?)null
                        });
                    }
                    return new { success = true, products = list };
                }
            }
            catch (Exception ex)
            {
                return new { success = false, message = ex.Message };
            }
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void btnQuickAdd_Click(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx?ReturnUrl=" + Request.RawUrl);
                return;
            }

            LinkButton btn = (LinkButton)sender;
            int productId = Convert.ToInt32(btn.CommandArgument);
            string email = User.Identity.Name;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                // Get UserId
                string userSql = "SELECT UserId FROM Users WHERE Email = @Email";
                SqlCommand userCmd = new SqlCommand(userSql, conn);
                userCmd.Parameters.AddWithValue("@Email", email);
                object userIdObj = userCmd.ExecuteScalar();
                
                if (userIdObj == null) return;
                int userId = (int)userIdObj;

                // Add to Cart
                string checkSql = "SELECT CartId FROM Cart WHERE UserId = @UserId AND ProductId = @ProductId";
                SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                checkCmd.Parameters.AddWithValue("@UserId", userId);
                checkCmd.Parameters.AddWithValue("@ProductId", productId);
                object cartIdObj = checkCmd.ExecuteScalar();

                if (cartIdObj != null)
                {
                    string updateSql = "UPDATE Cart SET Quantity = Quantity + 1 WHERE CartId = @CartId";
                    SqlCommand updateCmd = new SqlCommand(updateSql, conn);
                    updateCmd.Parameters.AddWithValue("@CartId", (int)cartIdObj);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    string insertSql = "INSERT INTO Cart (UserId, ProductId, Quantity) VALUES (@UserId, @ProductId, 1)";
                    SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                    insertCmd.Parameters.AddWithValue("@UserId", userId);
                    insertCmd.Parameters.AddWithValue("@ProductId", productId);
                    insertCmd.ExecuteNonQuery();
                }
            }
            
            // Refresh cart count in header without a full page redirect
            var master = Master as SastoSaleNepal.MasterPages.CustomerMasterPage;
            if (master != null) master.LoadHeaderData();
        }

        [System.Web.Services.WebMethod]
        public static object AddToWishlist(int productId)
        {
            try
            {
                var context = System.Web.HttpContext.Current;
                if (!context.User.Identity.IsAuthenticated)
                {
                    return new { success = false, message = "Please login to add items to wishlist", requireLogin = true };
                }

                string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
                string email = context.User.Identity.Name;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    // Get UserId
                    string userSql = "SELECT UserId FROM Users WHERE Email = @Email";
                    SqlCommand userCmd = new SqlCommand(userSql, conn);
                    userCmd.Parameters.AddWithValue("@Email", email);
                    object userIdObj = userCmd.ExecuteScalar();
                    if (userIdObj == null) return new { success = false, message = "User not found" };
                    int userId = (int)userIdObj;

                    // Check if already in wishlist
                    string checkSql = "SELECT WishlistId FROM Wishlist WHERE UserId = @UserId AND ProductId = @ProductId";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);

                    if (checkCmd.ExecuteScalar() == null)
                    {
                        string insertSql = "INSERT INTO Wishlist (UserId, ProductId) VALUES (@UserId, @ProductId)";
                        SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                        insertCmd.Parameters.AddWithValue("@UserId", userId);
                        insertCmd.Parameters.AddWithValue("@ProductId", productId);
                        insertCmd.ExecuteNonQuery();
                    }

                    // Get updated count
                    string countSql = "SELECT COUNT(*) FROM Wishlist WHERE UserId = @UserId";
                    SqlCommand countCmd = new SqlCommand(countSql, conn);
                    countCmd.Parameters.AddWithValue("@UserId", userId);
                    int wishlistCount = Convert.ToInt32(countCmd.ExecuteScalar());

                    return new { success = true, message = "Added to wishlist!", wishlistCount = wishlistCount };
                }
            }
            catch (Exception ex)
            {
                return new { success = false, message = "Error: " + ex.Message };
            }
        }

        protected void btnAddToWishlist_Click(object sender, EventArgs e)
        {
            // Handled via AJAX toggleWishlist
        }
    }
}

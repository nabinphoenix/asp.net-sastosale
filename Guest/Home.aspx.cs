using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Guest
{
    public partial class Home : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // If admin is authenticated and NOT explicitly viewing as customer,
            // redirect them to the Admin Dashboard
            if (User.Identity.IsAuthenticated && User.IsInRole("Admin")
                && Request.QueryString["viewas"] != "guest")
            {
                Response.Redirect("~/Admin/Dashboard.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadTrending();
                LoadNewArrivals();
                LoadCategories();
                
                // Use exact names to ensure correct mapping
                int womenCatId = GetCategoryIdByName("Women's Fashion");
                int menCatId = GetCategoryIdByName("Men's Fashion");
                
                // Fallback to IDs only if name lookup fails
                LoadCategoryProducts(womenCatId > 0 ? womenCatId : 2, rptWomenFashion);
                LoadCategoryProducts(menCatId > 0 ? menCatId : 3, rptMenFashion);
            }
        }

        private int GetCategoryIdByName(string exactName)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Use exact match for core categories to avoid "Women" matching "Men" incorrectly
                string sql = "SELECT TOP 1 CategoryId FROM Categories WHERE CategoryName = @Name AND ParentCategoryId IS NULL";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Name", exactName);
                conn.Open();
                object id = cmd.ExecuteScalar();
                
                // Fallback to LIKE only if exact fails (for robustness)
                if (id == null)
                {
                    cmd.CommandText = "SELECT TOP 1 CategoryId FROM Categories WHERE CategoryName LIKE @PartName AND ParentCategoryId IS NULL";
                    cmd.Parameters.Clear();
                    cmd.Parameters.AddWithValue("@PartName", "%" + exactName + "%");
                    id = cmd.ExecuteScalar();
                }

                return (id != null && id != DBNull.Value) ? (int)id : 0;
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Categories WHERE ParentCategoryId IS NULL";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptCategoryGrid.DataSource = dt;
                rptCategoryGrid.DataBind();
            }
        }

        private void LoadCategoryProducts(int catId, Repeater rpt)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT TOP 4 p.*,
                               ISNULL((SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews WHERE ProductId = p.ProductId), 0) as AvgRating,
                               ISNULL((SELECT COUNT(*) FROM Reviews WHERE ProductId = p.ProductId), 0) as ReviewCount
                               FROM Products p WHERE CategoryId = @CatId AND IsActive = 1 ORDER BY CreatedAt DESC";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@CatId", catId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rpt.DataSource = dt;
                rpt.DataBind();
            }
        }

        private void LoadTrending()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Align with the "Tech Trend" banner - show Electronics here
                int catId = GetCategoryIdByName("Electronics");
                string sql = @"SELECT TOP 3 p.*,
                               ISNULL((SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews WHERE ProductId = p.ProductId), 0) as AvgRating,
                               ISNULL((SELECT COUNT(*) FROM Reviews WHERE ProductId = p.ProductId), 0) as ReviewCount
                               FROM Products p WHERE IsActive = 1 AND CategoryId = @CatId ORDER BY CreatedAt DESC";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@CatId", catId > 0 ? catId : 1);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptTrending.DataSource = dt;
                rptTrending.DataBind();
            }
        }

        private void LoadNewArrivals()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Get CatIds to exclude
                int womenId = GetCategoryIdByName("Women's Fashion");
                int menId = GetCategoryIdByName("Men's Fashion");

                // Select top 4 products for new arrivals, but avoid duplicating items 
                // that already have dedicated sections below (Women/Men)
                string sql = @"SELECT TOP 4 p.*,
                             ISNULL((SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews WHERE ProductId = p.ProductId), 0) as AvgRating,
                             ISNULL((SELECT COUNT(*) FROM Reviews WHERE ProductId = p.ProductId), 0) as ReviewCount
                             FROM Products p 
                             WHERE p.IsActive = 1 
                             AND p.CategoryId NOT IN (@WomenId, @MenId) 
                             ORDER BY p.CreatedAt DESC";
                
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@WomenId", womenId > 0 ? womenId : 2);
                cmd.Parameters.AddWithValue("@MenId", menId > 0 ? menId : 3);
                
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptNewArrivals.DataSource = dt;
                rptNewArrivals.DataBind();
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
            double val = 0;
            if (rating != null && rating != DBNull.Value)
            {
                double.TryParse(Convert.ToString(rating), out val);
            }
            int r = Convert.ToInt32(Math.Round(val));
            var sb = new System.Text.StringBuilder();
            for (int i = 1; i <= 5; i++)
            {
                if (i <= r) sb.Append("<i class='bi bi-star-fill text-warning'></i>");
                else sb.Append("<i class='bi bi-star text-muted'></i>");
            }
            return sb.ToString();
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

        protected void btnQuickAdd_Click(object sender, EventArgs e)
        {
            // This method is now handled by JavaScript/AJAX
            // But we keep it for backward compatibility
            LinkButton btn = (LinkButton)sender;
            int productId = Convert.ToInt32(btn.CommandArgument);
            
            // Register script to call AJAX method
            string script = $@"
                <script type='text/javascript'>
                    (function() {{
                        var card = document.querySelector('.product-card-rich [data-product-id=""{productId}""]').closest('.product-card-rich');
                        var size = card ? card.getAttribute('data-selected-size') : null;
                        
                        // If size is required but not selected
                        var sizeSwatches = card ? card.querySelector('.swatches-size') : null;
                        if (sizeSwatches && !size) {{
                            showToast('Please select a size first', true);
                            return;
                        }}

                        PageMethods.AddToCart({productId}, size, function(result) {{
                            if (result.success) {{
                                showToast(result.message, false);
                                updateCartCount(result.cartCount);
                            }} else {{
                                if (result.requireLogin) {{
                                    window.location.href = '/Account/Login.aspx?ReturnUrl=' + encodeURIComponent(window.location.pathname);
                                }} else {{
                                    showToast(result.message, true);
                                }}
                            }}
                        }});
                    }})();
                </script>";
            
            ClientScript.RegisterStartupScript(this.GetType(), "AddToCartScript", script, false);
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
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace SastoSaleNepal.Guest
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        protected global::System.Web.UI.HtmlControls.HtmlGenericControl sizeSelectorArea;
        protected global::System.Web.UI.WebControls.Panel pnlPurchaseRequired;
        protected global::System.Web.UI.WebControls.HiddenField hfSelectedSize;
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string productId = Request.QueryString["id"];
                if (string.IsNullOrEmpty(productId))
                {
                    Response.Redirect("Products.aspx");
                    return;
                }
                LoadProductDetails(productId);
                LoadReviews(productId);
            }
        }

        private void LoadProductDetails(string id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.*, c.CategoryName 
                               FROM Products p 
                               JOIN Categories c ON p.CategoryId = c.CategoryId 
                               WHERE p.ProductId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", id);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    litName.Text = dr["Name"].ToString();
                    litBreadcrumbName.Text = dr["Name"].ToString();
                    litCategory.Text = dr["CategoryName"].ToString();
                    litPrice.Text = Convert.ToDecimal(dr["Price"]).ToString("N0");
                    litDescription.Text = dr["Description"].ToString();
                    try 
                    {
                        litSpecs.Text = dr["Specifications"] != DBNull.Value ? dr["Specifications"].ToString() : "Standard premium quality and fit.";
                    }
                    catch (IndexOutOfRangeException)
                    {
                        // Fallback if 'Specifications' column doesn't exist in the database table
                        litSpecs.Text = "Standard premium quality and fit.";
                    }
                    imgProduct.ImageUrl = ResolveUrl(dr["ImageUrl"].ToString());
                    
                    litReviewProductName.Text = dr["Name"].ToString();
                    litReviewProductPrice.Text = Convert.ToDecimal(dr["Price"]).ToString("N0");
                    imgReviewProduct.ImageUrl = ResolveUrl(dr["ImageUrl"].ToString());

                    // Title tag update
                    Title = dr["Name"].ToString() + " - SastoSale";

                    // Show/Hide size selector and shopping controls based on context
                    bool isReviewMode = Request.QueryString["mode"] == "review";
                    if (isReviewMode)
                    {
                        mainContainer.Attributes["class"] = "container is-review-mode";
                    }
                    shoppingControlsArea.Visible = !isReviewMode;
                    sizeSelectorArea.Visible = !isReviewMode && (dr["CategoryId"].ToString() != "1");
                }
                else
                {
                    Response.Redirect("Products.aspx");
                }
            }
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

                string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
                string email = context.User.Identity.Name;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    // Get UserId
                    string userSql = "SELECT UserId FROM Users WHERE Email = @Email";
                    SqlCommand userCmd = new SqlCommand(userSql, conn);
                    userCmd.Parameters.AddWithValue("@Email", email);
                    int userId = (int)userCmd.ExecuteScalar();

                    // Check if already in cart
                    string checkSql = "SELECT CartId FROM Cart WHERE UserId = @UserId AND ProductId = @ProductId AND (Size = @Size OR (Size IS NULL AND @Size IS NULL))";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@ProductId", productId);
                    checkCmd.Parameters.AddWithValue("@Size", (object)size ?? DBNull.Value);
                    object cartIdObj = checkCmd.ExecuteScalar();

                    if (cartIdObj != null)
                    {
                        string updateSql = "UPDATE Cart SET Quantity = Quantity + @Qty WHERE CartId = @CartId";
                        SqlCommand updateCmd = new SqlCommand(updateSql, conn);
                        updateCmd.Parameters.AddWithValue("@Qty", qty);
                        updateCmd.Parameters.AddWithValue("@CartId", (int)cartIdObj);
                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        string insertSql = "INSERT INTO Cart (UserId, ProductId, Quantity, Size) VALUES (@UserId, @ProductId, @Qty, @Size)";
                        SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                        insertCmd.Parameters.AddWithValue("@UserId", userId);
                        insertCmd.Parameters.AddWithValue("@ProductId", productId);
                        insertCmd.Parameters.AddWithValue("@Qty", qty);
                        insertCmd.Parameters.AddWithValue("@Size", (object)size ?? DBNull.Value);
                        insertCmd.ExecuteNonQuery();
                    }

                    // Get updated count and total
                    string countSql = "SELECT SUM(Quantity) FROM Cart WHERE UserId = @UserId";
                    SqlCommand countCmd = new SqlCommand(countSql, conn);
                    countCmd.Parameters.AddWithValue("@UserId", userId);
                    int cartCount = Convert.ToInt32(countCmd.ExecuteScalar());

                    string totalSql = "SELECT SUM(c.Quantity * p.Price) FROM Cart c JOIN Products p ON c.ProductId = p.ProductId WHERE c.UserId = @UserId";
                    SqlCommand totalCmd = new SqlCommand(totalSql, conn);
                    totalCmd.Parameters.AddWithValue("@UserId", userId);
                    decimal cartTotal = Convert.ToDecimal(totalCmd.ExecuteScalar());

                    // Get the product's CategoryId for recommendations
                    string catSql = "SELECT CategoryId FROM Products WHERE ProductId = @Pid";
                    SqlCommand catCmd = new SqlCommand(catSql, conn);
                    catCmd.Parameters.AddWithValue("@Pid", productId);
                    int categoryId = Convert.ToInt32(catCmd.ExecuteScalar());

                    return new { success = true, message = "Added to shopping bag!", cartCount = cartCount, cartTotal = cartTotal, categoryId = categoryId };

                }
            }
            catch (Exception ex)
            {
                return new { success = false, message = "Error: " + ex.Message };
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            // Handled via AJAX
        }

        [System.Web.Services.WebMethod]
        public static object GetRecommendations(int productId, int categoryId)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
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

        private void LoadReviews(string pid)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT r.*, u.FullName 
                               FROM Reviews r 
                               JOIN Users u ON r.UserId = u.UserId 
                               WHERE r.ProductId = @Pid 
                               ORDER BY r.CreatedAt DESC";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Pid", pid);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptReviews.DataSource = dt;
                rptReviews.DataBind();

                pnlNoReviews.Visible = (dt.Rows.Count == 0);
                litReviewCount.Text = dt.Rows.Count.ToString();

                if (dt.Rows.Count > 0)
                {
                    double avg = Convert.ToDouble(dt.Compute("AVG(Rating)", ""));
                    litAvgRating.Text = avg.ToString("F1");
                }
            }

            if (User.Identity.IsAuthenticated)
            {
                if (CanUserReview(pid))
                {
                    pnlAddReview.Visible = true;
                    pnlLoginToReview.Visible = false;
                    pnlPurchaseRequired.Visible = false;
                }
                else
                {
                    pnlAddReview.Visible = false;
                    pnlLoginToReview.Visible = false;
                    pnlPurchaseRequired.Visible = true;
                }
            }
            else
            {
                pnlAddReview.Visible = false;
                pnlLoginToReview.Visible = true;
                pnlPurchaseRequired.Visible = false;
            }
        }

        private bool CanUserReview(string pid)
        {
            string email = User.Identity.Name;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                    SELECT COUNT(*)
                    FROM Orders o
                    JOIN OrderItems oi ON o.OrderId = oi.OrderId
                    JOIN Users u ON o.UserId = u.UserId
                    WHERE u.Email = @Email 
                    AND oi.ProductId = @Pid 
                    AND o.Status = 'Delivered'";
                
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Pid", pid);
                
                conn.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }

        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated) return;

            string pid = Request.QueryString["id"];
            if (string.IsNullOrEmpty(pid) || !int.TryParse(pid, out int productId)) return;
            if (!CanUserReview(pid)) return;

            string email = User.Identity.Name;
            int rating = Convert.ToInt32(ddlRating.SelectedValue);
            string comment = txtComment.Text.Trim();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    // Get UserId
                    string getUserIdSql = "SELECT UserId FROM Users WHERE Email = @Email";
                    SqlCommand userCmd = new SqlCommand(getUserIdSql, conn);
                    userCmd.Parameters.AddWithValue("@Email", email);
                    object userObj = userCmd.ExecuteScalar();
                    if (userObj == null) return;
                    int userId = (int)userObj;

                    // Check if a review already exists
                    string checkSql = "SELECT ReviewId FROM Reviews WHERE ProductId = @Pid AND UserId = @Uid";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@Pid", productId);
                    checkCmd.Parameters.AddWithValue("@Uid", userId);
                    object reviewIdObj = checkCmd.ExecuteScalar();

                    if (reviewIdObj != null)
                    {
                        // Update existing
                        string updateSql = "UPDATE Reviews SET Rating = @Rating, Comment = @Comment WHERE ReviewId = @ReviewId";
                        SqlCommand updateCmd = new SqlCommand(updateSql, conn);
                        updateCmd.Parameters.AddWithValue("@Rating", rating);
                        updateCmd.Parameters.AddWithValue("@Comment", comment);
                        updateCmd.Parameters.AddWithValue("@ReviewId", reviewIdObj);
                        updateCmd.ExecuteNonQuery();
                    }
                    else
                    {
                        // Insert new
                        string insertSql = "INSERT INTO Reviews (ProductId, UserId, Rating, Comment, CreatedAt) VALUES (@Pid, @Uid, @Rating, @Comment, GETDATE())";
                        SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                        insertCmd.Parameters.AddWithValue("@Pid", productId);
                        insertCmd.Parameters.AddWithValue("@Uid", userId);
                        insertCmd.Parameters.AddWithValue("@Rating", rating);
                        insertCmd.Parameters.AddWithValue("@Comment", comment);
                        insertCmd.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                // Optional: Save error somewhere or display failure state
            }

            Response.Redirect(Request.RawUrl.Split('#')[0] + "#reviews");
        }

        protected string GetStars(object rating)
        {
            int r = Convert.ToInt32(rating);
            string stars = "";
            for (int i = 1; i <= 5; i++)
            {
                if (i <= r) stars += "<i class='bi bi-star-fill'></i>";
                else stars += "<i class='bi bi-star'></i>";
            }
            return stars;
        }
    }
}

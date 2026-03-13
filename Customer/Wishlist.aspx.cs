using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Customer
{
    public partial class Wishlist : System.Web.UI.Page
    {
        protected global::System.Web.UI.WebControls.Repeater rptWishlist;
        protected global::System.Web.UI.WebControls.Panel pnlNoItems;

        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx");
            }
            
            if (!IsPostBack)
            {
                LoadWishlist();
            }
        }

        private void LoadWishlist()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"
                        SELECT w.WishlistId, p.ProductId, p.Name, p.Price, p.ImageUrl
                        FROM Wishlist w
                        JOIN Products p ON w.ProductId = p.ProductId
                        WHERE w.UserId = @UserId";
                    
                    int userId = GetUserIdByEmail(User.Identity.Name);
                    
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptWishlist.DataSource = dt;
                        rptWishlist.DataBind();
                        pnlNoItems.Visible = false;
                    }
                    else
                    {
                        rptWishlist.DataSource = null;
                        rptWishlist.DataBind();
                        pnlNoItems.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                // Simple error handling
            }
        }

        private int GetUserIdByEmail(string email)
        {
            int id = 0;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT UserId FROM Users WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                object result = cmd.ExecuteScalar();
                if (result != null) id = Convert.ToInt32(result);
            }
            return id;
        }

        protected void AddToCart(object sender, CommandEventArgs e)
        {
            // Logic to add to cart... reusing existing Cart logic ideally, 
            // but for now redirecting to product page is safer or direct insert if cart logic is simple
            string productId = e.CommandArgument.ToString();
            // TODO: Implement direct AddToCart or redirect
            Response.Redirect("~/Guest/ProductDetails.aspx?id=" + productId);
        }

        protected void RemoveFromWishlist(object sender, CommandEventArgs e)
        {
            int wishlistId = Convert.ToInt32(e.CommandArgument);
            try {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "DELETE FROM Wishlist WHERE WishlistId = @Id";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Id", wishlistId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadWishlist(); // Refresh wishlist display

                // Refresh header badge counts after wishlist change
                var master = this.Master as SastoSaleNepal.MasterPages.CustomerMasterPage;
                if (master != null) master.LoadHeaderData();
            }
            catch { }
        }
    }
}

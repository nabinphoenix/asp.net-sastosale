using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.MasterPages
{
    public partial class CustomerMasterPage : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Context.User.Identity.IsAuthenticated)
            {
                LoadHeaderData();

                // Check role to show Admin Dashboard link (Desktop)
                var phAdmin = (PlaceHolder)LogView.FindControl("phAdminLink");
                if (phAdmin != null)
                {
                    phAdmin.Visible = Context.User.IsInRole("Admin");
                }

                // Check role to show Admin Dashboard link (Mobile)
                var phAdminMobile = (PlaceHolder)LogViewMobile.FindControl("phAdminLinkMobile");
                if (phAdminMobile != null)
                {
                    phAdminMobile.Visible = Context.User.IsInRole("Admin");
                }
            }
        }

        public void LoadHeaderData()
        {
            try
            {
                string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
                string email = Context.User.Identity.Name;

                using (System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(connStr))
                {
                    string sql = @"
                        SELECT FullName, Role, ProfileImage FROM Users WHERE Email = @Email;
                        SELECT SUM(Quantity) FROM Cart c
                        JOIN Users u ON c.UserId = u.UserId
                        JOIN Products p ON c.ProductId = p.ProductId
                        WHERE u.Email = @Email;
                        SELECT COUNT(*) FROM Wishlist w
                        JOIN Users u ON w.UserId = u.UserId
                        WHERE u.Email = @Email;";

                    System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    using (System.Data.SqlClient.SqlDataReader dr = cmd.ExecuteReader())
                    {
                        // 1. Get Name, Role and Image (Desktop and Mobile)
                        if (dr.Read())
                        {
                            string fullName = dr["FullName"].ToString();
                            string profileImg = dr["ProfileImage"] != DBNull.Value ? dr["ProfileImage"].ToString() : "";
                            string role = dr["Role"] != DBNull.Value ? dr["Role"].ToString() : "";

                            // Desktop controls
                            var litName = (Literal)LogView.FindControl("litUserFullName");
                            if (litName != null) litName.Text = fullName;

                            var imgHeader = (Image)LogView.FindControl("imgHeaderProfile");
                            if (imgHeader != null && !string.IsNullOrEmpty(profileImg))
                            {
                                imgHeader.ImageUrl = ResolveUrl(profileImg);
                            }

                            var phAdmin = (PlaceHolder)LogView.FindControl("phAdminLink");
                            if (phAdmin != null) phAdmin.Visible = (role == "Admin");

                            // Mobile controls
                            var imgHeaderMobile = (Image)LogViewMobile.FindControl("imgHeaderProfileMobile");
                            if (imgHeaderMobile != null && !string.IsNullOrEmpty(profileImg))
                            {
                                imgHeaderMobile.ImageUrl = ResolveUrl(profileImg);
                            }

                            var phAdminMobile = (PlaceHolder)LogViewMobile.FindControl("phAdminLinkMobile");
                            if (phAdminMobile != null) phAdminMobile.Visible = (role == "Admin");
                        }

                        // 2. Get Cart Count (Desktop and Mobile)
                        if (dr.NextResult() && dr.Read())
                        {
                            object count = dr[0];
                            string cartCount = (count == DBNull.Value) ? "0" : count.ToString();

                            // Desktop cart count
                            var litCart = (Literal)RecursiveFindControl(this, "litCartCount");
                            if (litCart != null) litCart.Text = cartCount;

                            // Mobile cart count
                            var litCartMobile = (Literal)RecursiveFindControl(this, "litCartCountMobile");
                            if (litCartMobile != null) litCartMobile.Text = cartCount;
                        }

                        // 3. Get Wishlist Count (Desktop and Mobile)
                        if (dr.NextResult() && dr.Read())
                        {
                            object count = dr[0];
                            string wishlistCount = (count == DBNull.Value) ? "0" : count.ToString();

                            // Desktop wishlist count
                            var litWishlist = (Literal)RecursiveFindControl(this, "litWishlistCount");
                            if (litWishlist != null) litWishlist.Text = wishlistCount;

                            // Mobile wishlist count
                            var litWishlistMobile = (Literal)RecursiveFindControl(this, "litWishlistCountMobile");
                            if (litWishlistMobile != null) litWishlistMobile.Text = wishlistCount;
                        }
                    }
                }
            }
            catch { /* Silent fail for header */ }
        }

        private Control RecursiveFindControl(Control root, string id)
        {
            if (root.ID == id) return root;
            foreach (Control c in root.Controls)
            {
                Control found = RecursiveFindControl(c, id);
                if (found != null) return found;
            }
            return null;
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtSearch.Text))
            {
                Response.Redirect("~/Guest/Products.aspx?q=" + Server.UrlEncode(txtSearch.Text.Trim()));
            }
        }
    }
}
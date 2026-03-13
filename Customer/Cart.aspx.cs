using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Customer
{
    public partial class Cart : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
        
        public string SafeAttribute(object val)
        {
            if (val == null || string.IsNullOrWhiteSpace(val.ToString())) return "";
            string value = val.ToString();
            if (value.StartsWith("~")) return ResolveUrl(value);
            return value.Replace("'", "&apos;");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx?ReturnUrl=" + Request.RawUrl);
                return;
            }

            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            string email = User.Identity.Name;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Get UserId first
                string getUserIdSql = "SELECT UserId FROM Users WHERE Email = @Email";
                SqlCommand userCmd = new SqlCommand(getUserIdSql, conn);
                userCmd.Parameters.AddWithValue("@Email", email);
                
                conn.Open();
                object userIdObj = userCmd.ExecuteScalar();
                if (userIdObj == null) return;
                int userId = (int)userIdObj;

                string sql = @"SELECT c.CartId, c.Quantity, c.Size, p.ProductId, p.CategoryId, p.Name, p.Price, p.ImageUrl, cat.CategoryName,
                               ISNULL((SELECT AVG(CAST(Rating AS FLOAT)) FROM Reviews WHERE ProductId = p.ProductId), 0) as AvgRating,
                               ISNULL((SELECT COUNT(*) FROM Reviews WHERE ProductId = p.ProductId), 0) as ReviewCount
                               FROM Cart c 
                               JOIN Products p ON c.ProductId = p.ProductId 
                               JOIN Categories cat ON p.CategoryId = cat.CategoryId
                               WHERE c.UserId = @UserId";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptCartItems.DataSource = dt;
                rptCartItems.DataBind();

                if (dt.Rows.Count > 0)
                {
                    decimal subtotal = 0;
                    foreach (DataRow row in dt.Rows)
                    {
                        subtotal += Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);
                    }
                    litSubtotal.Text = subtotal.ToString("N0");
                    litTotal.Text = subtotal.ToString("N0");
                    phEmptyCart.Visible = false;
                    btnCheckout.Enabled = true;
                }
                else
                {
                    phEmptyCart.Visible = true;
                    btnCheckout.Enabled = false;
                    litSubtotal.Text = "0";
                    litTotal.Text = "0";
                }
            }
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateQty")
            {
                string[] args = e.CommandArgument.ToString().Split('|');
                int cartId = Convert.ToInt32(args[0]);
                int change = Convert.ToInt32(args[1]);

                UpdateQuantity(cartId, change);
            }
            else if (e.CommandName == "Remove")
            {
                int cartId = Convert.ToInt32(e.CommandArgument);
                RemoveItem(cartId);
            }
            LoadCart();

            // Refresh header badge counts after cart change
            var master = this.Master as SastoSaleNepal.MasterPages.CustomerMasterPage;
            if (master != null) master.LoadHeaderData();
        }

        private void UpdateQuantity(int cartId, int change)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Cart SET Quantity = Quantity + @Change WHERE CartId = @Id AND Quantity + @Change > 0";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Change", change);
                cmd.Parameters.AddWithValue("@Id", cartId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void RemoveItem(int cartId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM Cart WHERE CartId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", cartId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Customer/Checkout.aspx");
        }
    }
}

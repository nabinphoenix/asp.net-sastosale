using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Customer
{
    public partial class OrderDetails : System.Web.UI.Page
    {
        protected global::System.Web.UI.WebControls.Panel pnlOrderFeedback;
        protected global::System.Web.UI.WebControls.Panel pnlFeedbackSubmitted;
        protected global::System.Web.UI.WebControls.DropDownList ddlOrderRating;
        protected global::System.Web.UI.WebControls.TextBox txtOrderComment;

        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string orderId = Request.QueryString["id"];
                if (string.IsNullOrEmpty(orderId))
                {
                    Response.Redirect("Orders.aspx");
                    return;
                }
                LoadOrderDetails(orderId);
            }
        }

        private void LoadOrderDetails(string id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Load Master Order Data
                string orderSql = @"SELECT Status, TotalAmount, ShippingAddress, PaymentMethod FROM Orders WHERE OrderId = @Id";
                SqlCommand cmd = new SqlCommand(orderSql, conn);
                cmd.Parameters.AddWithValue("@Id", id);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string status = dr["Status"].ToString();
                    lblStatus.Text = status;
                    lblStatus.CssClass = "badge fs-6 px-3 py-2 rounded-pill " + (status == "Pending" ? "bg-warning-subtle text-warning" : (status == "Delivered" ? "bg-success-subtle text-success" : "bg-dark"));
                    litSubtotal.Text = Convert.ToDecimal(dr["TotalAmount"]).ToString("N0");
                    litTotal.Text = Convert.ToDecimal(dr["TotalAmount"]).ToString("N0");
                    litAddress.Text = dr["ShippingAddress"].ToString();
                    litPaymentMethod.Text = dr["PaymentMethod"].ToString();

                    // Show feedback panel if delivered
                    if (status == "Delivered")
                    {
                        pnlOrderFeedback.Visible = true;
                    }
                }
                dr.Close();

                // Load Item Details
                string itemsSql = @"SELECT oi.*, p.Name, p.ImageUrl, o.Status 
                                   FROM OrderItems oi 
                                   JOIN Products p ON oi.ProductId = p.ProductId 
                                   JOIN Orders o ON oi.OrderId = o.OrderId
                                   WHERE oi.OrderId = @Id";
                SqlDataAdapter da = new SqlDataAdapter(itemsSql, conn);
                da.SelectCommand.Parameters.AddWithValue("@Id", id);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptOrderItems.DataSource = dt;
                rptOrderItems.DataBind();
            }
        }

        protected void btnSubmitOrderFeedback_Click(object sender, EventArgs e)
        {
            string orderId = Request.QueryString["id"];
            int rating = Convert.ToInt32(ddlOrderRating.SelectedValue);
            string comment = txtOrderComment.Text.Trim();

            // Typically you would save this to an OrderFeedback table
            // For now, we will simulate success and hide the panel
            pnlOrderFeedback.Visible = false;
            pnlFeedbackSubmitted.Visible = true;
            
            // In a real scenario, use:
            // string sql = "INSERT INTO OrderFeedback (OrderId, UserId, Rating, Comment) VALUES (@Oid, @Uid, @Rating, @Comment)";
            // ...
        }
    }
}

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Web.Script.Serialization;
using System.Web.UI;
using SastoSaleNepal.Models;

namespace SastoSaleNepal.Customer
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx?ReturnUrl=" + Request.RawUrl);
                return;
            }

            if (!IsPostBack)
            {
                LoadUserAndCart();
            }
        }

        private void LoadUserAndCart()
        {
            string email = User.Identity.Name;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Load User Info
                string userSql = "SELECT UserId, FullName, PhoneNumber, Address FROM Users WHERE Email = @Email";
                SqlCommand userCmd = new SqlCommand(userSql, conn);
                userCmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                SqlDataReader dr = userCmd.ExecuteReader();
                int userId = 0;
                if (dr.Read())
                {
                    userId = (int)dr["UserId"];
                    txtFullName.Text = dr["FullName"].ToString();
                    txtPhone.Text = dr["PhoneNumber"].ToString();
                    txtAddress.Text = dr["Address"].ToString();
                }
                dr.Close();

                // Load Cart for Review
                string cartSql = @"SELECT p.Name, p.Price, c.Quantity, c.ProductId 
                                  FROM Cart c 
                                  JOIN Products p ON c.ProductId = p.ProductId 
                                  WHERE c.UserId = @UserId";
                SqlCommand cartCmd = new SqlCommand(cartSql, conn);
                cartCmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataAdapter da = new SqlDataAdapter(cartCmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count == 0)
                {
                    Response.Redirect("~/Customer/Cart.aspx");
                    return;
                }

                rptReviewItems.DataSource = dt;
                rptReviewItems.DataBind();

                decimal subtotal = 0;
                foreach (DataRow row in dt.Rows)
                {
                    subtotal += Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);
                }
                litSubtotal.Text = subtotal.ToString("N0");
                litTotal.Text = subtotal.ToString("N0");
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string city = ddlCity.SelectedValue;
            string addressPart = txtAddress.Text.Trim();
            string paymentMethod = hfPaymentMethod.Value;

            // Simple Server-side Validation
            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(phone) || 
                string.IsNullOrEmpty(city) || string.IsNullOrEmpty(addressPart) || 
                string.IsNullOrEmpty(paymentMethod))
            {
                litError.Text = "<div class='alert alert-danger py-2 small tracking-widest text-uppercase fw-bold mb-4'>" +
                                "<i class='bi bi-exclamation-circle me-2'></i> Please fill all shipping details and select a payment method.</div>";
                return;
            }

            string email = User.Identity.Name;
            string address = addressPart + ", " + city;
            int orderId = 0;
            bool success = false;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    // 1. Get UserId
                    string userIdSql = "SELECT UserId FROM Users WHERE Email = @Email";
                    SqlCommand userCmd = new SqlCommand(userIdSql, conn, trans);
                    userCmd.Parameters.AddWithValue("@Email", email);
                    object userIdObj = userCmd.ExecuteScalar();
                    if (userIdObj == null) throw new Exception("User not found.");
                    int userId = (int)userIdObj;

                    // 2. Insert Order
                    decimal total = 0;
                    if (!string.IsNullOrEmpty(litTotal.Text))
                    {
                        total = Convert.ToDecimal(litTotal.Text.Replace(",", ""));
                    }
                    else
                    {
                        // Fallback: Re-calculate total from Cart items
                        string sumSql = @"SELECT SUM(c.Quantity * p.Price) FROM Cart c 
                                          JOIN Products p ON c.ProductId = p.ProductId 
                                          WHERE c.UserId = @UserId";
                        SqlCommand sumCmd = new SqlCommand(sumSql, conn, trans);
                        sumCmd.Parameters.AddWithValue("@UserId", userId);
                        object sumObj = sumCmd.ExecuteScalar();
                        total = (sumObj == DBNull.Value) ? 0 : Convert.ToDecimal(sumObj);
                    }

                    string orderSql = @"INSERT INTO Orders (UserId, TotalAmount, ShippingAddress, PaymentMethod, Status) 
                                       OUTPUT INSERTED.OrderId
                                       VALUES (@UserId, @Total, @Address, @Method, 'Pending')";
                    SqlCommand orderCmd = new SqlCommand(orderSql, conn, trans);
                    orderCmd.Parameters.AddWithValue("@UserId", userId);
                    orderCmd.Parameters.AddWithValue("@Total", total);
                    orderCmd.Parameters.AddWithValue("@Address", address);
                    orderCmd.Parameters.AddWithValue("@Method", paymentMethod);
                    orderId = (int)orderCmd.ExecuteScalar();

                    // 3. Move items from Cart to OrderItems
                    string moveSql = @"INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice, Size)
                                      SELECT @OrderId, c.ProductId, c.Quantity, p.Price, c.Size
                                      FROM Cart c
                                      JOIN Products p ON c.ProductId = p.ProductId
                                      WHERE c.UserId = @UserId";
                    SqlCommand moveCmd = new SqlCommand(moveSql, conn, trans);
                    moveCmd.Parameters.AddWithValue("@OrderId", orderId);
                    moveCmd.Parameters.AddWithValue("@UserId", userId);
                    moveCmd.ExecuteNonQuery();

                    // 4. Clear Cart
                    string clearSql = "DELETE FROM Cart WHERE UserId = @UserId";
                    SqlCommand clearCmd = new SqlCommand(clearSql, conn, trans);
                    clearCmd.Parameters.AddWithValue("@UserId", userId);
                    clearCmd.ExecuteNonQuery();

                    trans.Commit();
                    success = true;

                    // Send Confirmation Email
                    EmailHelper.SendOrderConfirmation(email, orderId);
                }
                catch (System.Threading.ThreadAbortException)
                {
                    // This is expected during Response.Redirect
                }
                catch (Exception ex)
                {
                    if (trans.Connection != null) trans.Rollback();
                    Response.Write("<div class='alert alert-danger'>Error: " + ex.Message + "</div>");
                }
            }

            if (success)
            {
                string method = (paymentMethod ?? "").Trim();

                if (string.Equals(method, "eSewa", StringComparison.OrdinalIgnoreCase))
                {
                    RedirectToeSewa(orderId, Convert.ToDecimal(litTotal.Text.Replace(",", "")));
                }
                else if (string.Equals(method, "Khalti", StringComparison.OrdinalIgnoreCase))
                {
                    RedirectToKhalti(orderId, Convert.ToDecimal(litTotal.Text.Replace(",", "")));
                }
                else
                {
                    // For Cash on Delivery or other methods
                    Response.Redirect("~/Customer/OrderSuccess.aspx?oid=" + orderId);
                }
            }
        }

        private void RedirectToKhalti(int orderId, decimal amount)
        {
            string env = ConfigurationManager.AppSettings["KhaltiEnvironment"] ?? "Sandbox";
            string secretKey = (env == "Live") 
                ? ConfigurationManager.AppSettings["KhaltiLiveSecretKey"] 
                : ConfigurationManager.AppSettings["KhaltiTestSecretKey"];
            
            // Initiation URL
            string khaltiUrl = "https://a.khalti.com/api/v2/epayment/initiate/";
            
            // Khalti accepts amount in Paisa (1 NPR = 100 Paisa)
            long amountInPaisa = (long)(amount * 100);

            string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority) + ResolveUrl("~/Customer/");
            string returnUrl = baseUrl + "OrderSuccess.aspx?oid=" + orderId + "&status=success&via=khalti";

            try {
                using (var client = new System.Net.WebClient())
                {
                    client.Headers.Add("Authorization", "Key " + secretKey);
                    client.Headers.Add("Content-Type", "application/json");

                    var payload = new 
                    {
                        return_url = returnUrl,
                        website_url = baseUrl,
                        amount = amountInPaisa,
                        purchase_order_id = "Order_" + orderId,
                        purchase_order_name = "SastoSale Order #" + orderId,
                        customer_info = new {
                            name = txtFullName.Text.Trim(),
                            email = User.Identity.Name,
                            phone = txtPhone.Text.Trim()
                        }
                    };

                    string json = new JavaScriptSerializer().Serialize(payload);
                    string result = client.UploadString(khaltiUrl, "POST", json);

                    var data = new JavaScriptSerializer().Deserialize<dynamic>(result);
                    string paymentUrl = data["payment_url"];
                    Response.Redirect(paymentUrl);
                }
            }
            catch (Exception ex)
            {
                // Better to show error than silent success
                Response.Write("<div style='padding:50px; text-align:center;'><h4>Khalti Connection Error</h4><p>" + ex.Message + "</p><a href='Checkout.aspx'>Go Back</a></div>");
                Response.End();
            }
        }

        private void RedirectToeSewa(int orderId, decimal amount)
        {
            string merchantCode = "EPAYTEST";
            string secretKey = "8gBm/:&EnhH.1/q";
            string transactionUuid = orderId.ToString() + "-" + DateTime.Now.Ticks; // Unique per attempt
            
            // Ensure 0.00 format without commas using InvariantCulture
            string amountStr = amount.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture);
            
            // Signature data: total_amount=110,transaction_uuid=11-001-2222,product_code=EPAYTEST
            string signatureData = $"total_amount={amountStr},transaction_uuid={transactionUuid},product_code={merchantCode}";
            
            string signature = "";
            using (var hmac = new System.Security.Cryptography.HMACSHA256(System.Text.Encoding.UTF8.GetBytes(secretKey)))
            {
                byte[] hashValue = hmac.ComputeHash(System.Text.Encoding.UTF8.GetBytes(signatureData));
                signature = Convert.ToBase64String(hashValue);
            }

            // Generate auto-submitting form
            string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority) + ResolveUrl("~/Customer/");
            string successUrl = baseUrl + "OrderSuccess.aspx?oid=" + orderId + "&status=success";
            string failureUrl = baseUrl + "OrderSuccess.aspx?oid=" + orderId + "&status=failed";

            string esewaUrl = "https://rc-epay.esewa.com.np/api/epay/main/v2/form";

            System.Text.StringBuilder sb = new System.Text.StringBuilder();
            sb.Append("<html><head><title>Redirecting to eSewa...</title></head>");
            sb.Append("<body onload='document.forms[\"esewaForm\"].submit()'>");
            sb.AppendFormat("<form name='esewaForm' action='{0}' method='POST'>", esewaUrl);
            sb.AppendFormat("<input type='hidden' name='amount' value='{0}'>", amountStr);
            sb.AppendFormat("<input type='hidden' name='tax_amount' value='0'>");
            sb.AppendFormat("<input type='hidden' name='total_amount' value='{0}'>", amountStr);
            sb.AppendFormat("<input type='hidden' name='transaction_uuid' value='{0}'>", transactionUuid);
            sb.AppendFormat("<input type='hidden' name='product_code' value='{0}'>", merchantCode);
            sb.AppendFormat("<input type='hidden' name='product_service_charge' value='0'>");
            sb.AppendFormat("<input type='hidden' name='product_delivery_charge' value='0'>");
            sb.AppendFormat("<input type='hidden' name='success_url' value='{0}'>", successUrl);
            sb.AppendFormat("<input type='hidden' name='failure_url' value='{0}'>", failureUrl);
            sb.AppendFormat("<input type='hidden' name='signed_field_names' value='total_amount,transaction_uuid,product_code'>");
            sb.AppendFormat("<input type='hidden' name='signature' value='{0}'>", signature);
            sb.Append("</form></body></html>");

            Response.Clear();
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}

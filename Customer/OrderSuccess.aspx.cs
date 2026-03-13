using System;

namespace SastoSaleNepal.Customer
{
    public partial class OrderSuccess : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx");
            }

            if (!IsPostBack)
            {
                CheckeSewaResponse();
            }
        }

        private void CheckeSewaResponse()
        {
            string encodedData = Request.QueryString["data"];
            if (!string.IsNullOrEmpty(encodedData))
            {
                try
                {
                    // Decode Base64 data from eSewa
                    byte[] dataBytes = Convert.FromBase64String(encodedData);
                    string decodedJson = System.Text.Encoding.UTF8.GetString(dataBytes);
                    
                    // Simple parsing (you might want to use a JSON library like Newtonsoft.Json)
                    // We'll look for "status":"COMPLETE"
                    if (decodedJson.Contains("\"status\":\"COMPLETE\""))
                    {
                        UpdateOrderStatus("Paid");
                    }
                }
                catch { }
            }
        }

        private void UpdateOrderStatus(string status)
        {
            string oid = Request.QueryString["oid"];
            if (string.IsNullOrEmpty(oid)) return;

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;
            using (System.Data.SqlClient.SqlConnection conn = new System.Data.SqlClient.SqlConnection(connStr))
            {
                string sql = "UPDATE Orders SET Status = @Status WHERE OrderId = @Oid";
                System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@Oid", oid);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}

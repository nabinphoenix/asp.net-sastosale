using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace SastoSaleNepal.Customer
{
    public partial class TrackOrder : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["oid"];
                if (!string.IsNullOrEmpty(id))
                {
                    txtOrderId.Text = id;
                    Track(id);
                }
            }
        }

        protected void btnTrack_Click(object sender, EventArgs e)
        {
            Track(txtOrderId.Text.Trim());
        }

        private void Track(string orderId)
        {
            pnlResults.Visible = false;
            pnlNotFound.Visible = false;

            if (string.IsNullOrEmpty(orderId)) return;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT OrderId, Status, OrderDate FROM Orders WHERE OrderId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", orderId);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    pnlResults.Visible = true;
                    string status = dr["Status"].ToString();
                    litOrderId.Text = dr["OrderId"].ToString();
                    litStatus.Text = status;
                    litDate.Text = Convert.ToDateTime(dr["OrderDate"]).AddDays(5).ToString("MMM dd, yyyy");

                    UpdateFlow(status);
                }
                else
                {
                    pnlNotFound.Visible = true;
                }
            }
        }

        private void UpdateFlow(string status)
        {
            // Reset all
            stepPending.Attributes["class"] = "status-item";
            stepProcessing.Attributes["class"] = "status-item";
            stepShipped.Attributes["class"] = "status-item";
            stepDelivered.Attributes["class"] = "status-item";
            lineProgress.Style["width"] = "0%";

            switch (status)
            {
                case "Pending":
                    stepPending.Attributes["class"] = "status-item active";
                    break;
                case "Processing":
                    stepPending.Attributes["class"] = "status-item completed";
                    stepProcessing.Attributes["class"] = "status-item active";
                    lineProgress.Style["width"] = "33%";
                    break;
                case "Shipped":
                    stepPending.Attributes["class"] = "status-item completed";
                    stepProcessing.Attributes["class"] = "status-item completed";
                    stepShipped.Attributes["class"] = "status-item active";
                    lineProgress.Style["width"] = "66%";
                    break;
                case "Delivered":
                    stepPending.Attributes["class"] = "status-item completed";
                    stepProcessing.Attributes["class"] = "status-item completed";
                    stepShipped.Attributes["class"] = "status-item completed";
                    stepDelivered.Attributes["class"] = "status-item active d-completed"; // added a custom completed look
                    stepDelivered.Attributes["class"] = "status-item completed";
                    lineProgress.Style["width"] = "100%";
                    break;
                case "Cancelled":
                    litStatus.Text = "Cancelled (Stopped)";
                    break;
            }
        }
    }
}

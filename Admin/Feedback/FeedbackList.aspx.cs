using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Feedback
{
    public partial class FeedbackList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeedback();
            }
        }

        private void LoadFeedback()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM SiteFeedback ORDER BY SubmittedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptFeedback.DataSource = dt;
                    rptFeedback.DataBind();
                    phNoData.Visible = false;
                }
                else
                {
                    rptFeedback.DataSource = null;
                    rptFeedback.DataBind();
                    phNoData.Visible = true;
                }
            }
        }

        protected void DeleteFeedback(object sender, CommandEventArgs e)
        {
            if (e.CommandName == "DeleteFeedback")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        string sql = "DELETE FROM SiteFeedback WHERE FeedbackId = @Id";
                        SqlCommand cmd = new SqlCommand(sql, conn);
                        cmd.Parameters.AddWithValue("@Id", id);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                    LoadFeedback();
                }
                catch (Exception ex)
                {
                    // Log error or show message (simple for now)
                    Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                }
            }
        }
    }
}

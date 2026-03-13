using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Feedback
{
    public partial class Reviews : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadReviews();
            }
        }

        private void LoadReviews()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT r.*, u.FullName, u.ProfileImage, p.Name as ProductName 
                               FROM Reviews r 
                               JOIN Users u ON r.UserId = u.UserId 
                               JOIN Products p ON r.ProductId = p.ProductId 
                               ORDER BY r.CreatedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptReviews.DataSource = dt;
                rptReviews.DataBind();
            }
        }

        protected void btnSubmitResponse_Click(object sender, EventArgs e)
        {
            int reviewId = Convert.ToInt32(hdnReviewId.Value);
            string response = txtResponse.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Reviews SET AdminResponse = @Resp WHERE ReviewId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Resp", response);
                cmd.Parameters.AddWithValue("@Id", reviewId);
                conn.Open();
                cmd.ExecuteNonQuery();
                LoadReviews();
                txtResponse.Text = "";
            }
        }

        protected void DeleteReview(object sender, CommandEventArgs e)
        {
            int reviewId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM Reviews WHERE ReviewId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", reviewId);
                conn.Open();
                cmd.ExecuteNonQuery();
                LoadReviews();
            }
        }

        protected string GetStars(int rating)
        {
            string stars = "";
            for (int i = 0; i < 5; i++)
            {
                if (i < rating) stars += "<i class='bi bi-star-fill'></i>";
                else stars += "<i class='bi bi-star'></i>";
            }
            return stars;
        }
    }
}

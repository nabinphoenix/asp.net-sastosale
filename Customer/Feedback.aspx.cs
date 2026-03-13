using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace SastoSaleNepal.Customer
{
    public partial class Feedback : System.Web.UI.Page
    {
        protected global::System.Web.UI.WebControls.TextBox txtName;
        protected global::System.Web.UI.WebControls.TextBox txtEmail;
        protected global::System.Web.UI.WebControls.DropDownList ddlSubject;
        protected global::System.Web.UI.WebControls.TextBox txtMessage;
        protected global::System.Web.UI.WebControls.Panel pnlMessage;
        protected global::System.Web.UI.WebControls.Literal litMessage;

        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && User.Identity.IsAuthenticated)
            {
                // Auto-fill user data if logged in
                LoadUserInfo();
            }
        }

        private void LoadUserInfo()
        {
            string email = User.Identity.Name;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT FullName, Email FROM Users WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtName.Text = dr["FullName"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    // Keep fields editable but filled
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"INSERT INTO SiteFeedback (UserId, Name, Email, Subject, Message) 
                                   VALUES (@UserId, @Name, @Email, @Subject, @Message)";
                    
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    
                    // Handle UserId
                    object userId = DBNull.Value;
                    if (User.Identity.IsAuthenticated)
                    {
                        // Get UserId from Email
                        userId = GetUserIdByEmail(User.Identity.Name);
                    }
                    
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Subject", ddlSubject.SelectedValue);
                    cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    pnlMessage.Visible = true;
                    pnlMessage.CssClass = "alert alert-success rounded-0 mb-4 text-center";
                    litMessage.Text = "Thank you! Your feedback has been submitted successfully.";
                    
                    // Clear form
                    if (!User.Identity.IsAuthenticated)
                    {
                        txtName.Text = "";
                        txtEmail.Text = "";
                    }
                    ddlSubject.SelectedIndex = 0;
                    txtMessage.Text = "";
                }
            }
            catch (Exception ex)
            {
                pnlMessage.Visible = true;
                pnlMessage.CssClass = "alert alert-danger rounded-0 mb-4 text-center";
                litMessage.Text = "Error submitting feedback: " + ex.Message;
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
    }
}

using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Admin.Users
{
    public partial class AddEditUser : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    LoadUser(Convert.ToInt32(Request.QueryString["id"]));
                    litTitle.Text = "Edit User Account";
                    btnSave.Text = "Update User";
                    litPassNote.Visible = true;
                    // Disable password validation in edit mode (password is optional)
                    rfvPassword.Enabled = false;
                }
                else
                {
                    litTitle.Text = "Create New User";
                    btnSave.Text = "Create User";
                    litPassNote.Visible = false;
                    // Enable password validation in create mode (password is required)
                    rfvPassword.Enabled = true;
                }
            }
        }

        private void LoadUser(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Users WHERE UserId = @Id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Id", id);
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtFullName.Text = dr["FullName"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    ddlRole.SelectedValue = dr["Role"].ToString();
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Server-side validation
            if (!Page.IsValid) return;

            try
            {
                bool isEdit = Request.QueryString["id"] != null;
                bool updatePass = !string.IsNullOrEmpty(txtPassword.Text);

                // Server-side check: password is required for new users
                if (!isEdit && string.IsNullOrWhiteSpace(txtPassword.Text))
                {
                    lblMessage.Text = "<div class='alert alert-danger mt-3'><i class='bi bi-exclamation-triangle me-2'></i>Password is required when creating a new user.</div>";
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "";

                    if (isEdit)
                    {
                        sql = "UPDATE Users SET FullName = @Name, Email = @Email, Role = @Role";
                        if (updatePass) sql += ", Password = @Pass";
                        sql += " WHERE UserId = @Id";
                    }
                    else
                    {
                        sql = "INSERT INTO Users (FullName, Email, Password, Role) VALUES (@Name, @Email, @Pass, @Role)";
                    }

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Name", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                    
                    if (isEdit) cmd.Parameters.AddWithValue("@Id", Request.QueryString["id"]);
                    if (!isEdit || updatePass) cmd.Parameters.AddWithValue("@Pass", txtPassword.Text);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    Response.Redirect("UserList.aspx");
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<div class='alert alert-danger mt-3'>Error: " + ex.Message + "</div>";
            }
        }
    }
}

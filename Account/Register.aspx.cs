using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Security;

namespace SastoSaleNepal.Account
{
    public partial class Register : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Guest/Home.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            bool registrationSuccess = false;

            try
            {
                string profilePath = "~/Assets/images/default-user.png";
                if (fuProfile.HasFile)
                {
                    string ext = System.IO.Path.GetExtension(fuProfile.FileName).ToLower();
                    if (ext == ".jpg" || ext == ".png" || ext == ".jpeg" || ext == ".webp")
                    {
                        string fileName = Guid.NewGuid().ToString() + ext;
                        string folderPath = Server.MapPath("~/Assets/uploads/users/");
                        if (!System.IO.Directory.Exists(folderPath))
                            System.IO.Directory.CreateDirectory(folderPath);

                        fuProfile.SaveAs(folderPath + fileName);
                        profilePath = "~/Assets/uploads/users/" + fileName;
                    }
                    else
                    {
                        lblMessage.Text = "<div class='alert alert-danger mt-3 py-2 small fw-bold text-uppercase'>Only Image files (JPG, PNG, WEBP) are allowed.</div>";
                        return;
                    }
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "INSERT INTO Users (FullName, Email, Password, Role, ProfileImage) VALUES (@Name, @Email, @Pass, @Role, @Image)";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Name", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", txtPassword.Text);
                    cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                    cmd.Parameters.AddWithValue("@Image", profilePath);

                    conn.Open();
                    int rows = cmd.ExecuteNonQuery();
                    if (rows > 0)
                    {
                        registrationSuccess = true;
                    }
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627 || ex.Number == 2601) // Unique constraint / Duplicate key
                {
                    lblMessage.Text = "<div class='alert alert-warning mt-3 py-2 small fw-bold text-uppercase'><i class='bi bi-exclamation-triangle me-2'></i> This email is already registered. Please login instead.</div>";
                }
                else
                {
                    lblMessage.Text = "<div class='alert alert-danger mt-3 py-2 small fw-bold text-uppercase'>Database Error: " + ex.Message + "</div>";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<div class='alert alert-danger mt-3 py-2 small fw-bold text-uppercase'>Unexpected Error: " + ex.Message + "</div>";
            }

            if (registrationSuccess)
            {
                FormsAuthentication.SetAuthCookie(email, true);
                Response.Redirect("~/Customer/Profile.aspx");
            }
        }
    }
}

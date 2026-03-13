using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SastoSaleNepal.Customer
{
    public partial class Profile : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadUserData();
            }
        }

        private void LoadUserData()
        {
            string email = User.Identity.Name;
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "SELECT FullName, Email, PhoneNumber, Address, ProfileImage FROM Users WHERE Email = @Email";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        txtFullName.Text = dr["FullName"].ToString();
                        txtPhone.Text = dr["PhoneNumber"] != DBNull.Value ? dr["PhoneNumber"].ToString() : "";
                        txtAddress.Text = dr["Address"] != DBNull.Value ? dr["Address"].ToString() : "";
                        txtEmail.Text = dr["Email"].ToString();
                        txtUsername.Text = email; // Using email as username display

                        string imgUrl = dr["ProfileImage"].ToString();
                        if (!string.IsNullOrEmpty(imgUrl))
                        {
                            imgProfile.ImageUrl = ResolveUrl(imgUrl);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading data: " + ex.Message, false);
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string email = User.Identity.Name;
            string imagePath = "";

            try
            {
                // Handle Image Upload
                if (fuProfile.HasFile)
                {
                    string ext = System.IO.Path.GetExtension(fuProfile.FileName).ToLower();
                    if (ext == ".jpg" || ext == ".png" || ext == ".jpeg" || ext == ".webp")
                    {
                        string fileName = Guid.NewGuid().ToString() + ext;
                        string folderPath = Server.MapPath("~/Assets/uploads/users/");
                        
                        // Ensure directory exists
                        if (!System.IO.Directory.Exists(folderPath))
                        {
                            System.IO.Directory.CreateDirectory(folderPath);
                        }

                        fuProfile.SaveAs(folderPath + fileName);
                        imagePath = "~/Assets/uploads/users/" + fileName;
                    }
                    else
                    {
                        ShowMessage("Invalid file type. Please upload a JPG, PNG, or WEBP image.", false);
                        return;
                    }
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // Construct Dynamic SQL
                    string sql = "UPDATE Users SET FullName = @Name, PhoneNumber = @Phone, Address = @Address";
                    
                    if (!string.IsNullOrEmpty(imagePath)) { sql += ", ProfileImage = @Img"; }
                    if (!string.IsNullOrEmpty(txtPassword.Text.Trim())) { sql += ", Password = @Pass"; }
                    
                    sql += " WHERE Email = @Email";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Name", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", email);
                    
                    if (!string.IsNullOrEmpty(imagePath)) { cmd.Parameters.AddWithValue("@Img", imagePath); }
                    if (!string.IsNullOrEmpty(txtPassword.Text.Trim())) { cmd.Parameters.AddWithValue("@Pass", txtPassword.Text.Trim()); }

                    conn.Open();
                    int rows = cmd.ExecuteNonQuery();
                    
                    if (rows > 0)
                    {
                        if (!string.IsNullOrEmpty(imagePath))
                        {
                            string finalUrl = ResolveUrl(imagePath);
                            imgProfile.ImageUrl = finalUrl;
                            
                            // Try to update header image instantly
                            var masterImg = (Image)Master.FindControl("LogView").FindControl("imgHeaderProfile");
                            if (masterImg != null) masterImg.ImageUrl = finalUrl;
                        }
                        ShowMessage("Profile updated successfully in our database!", true);
                    }
                    else
                    {
                        ShowMessage("No changes were saved. User not found.", false);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("System Error: " + ex.Message, false);
            }
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            pnlMessage.Visible = true;
            litMsg.Text = message;
            pnlMessage.CssClass = isSuccess ? "status-notification bg-success-subtle text-success border border-success-subtle" 
                                           : "status-notification bg-danger-subtle text-danger border border-danger-subtle";
        }
    }
}

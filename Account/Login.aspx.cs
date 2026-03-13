using System;
using System.Web;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Security;

namespace SastoSaleNepal.Account
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["SastoSaleDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (User.Identity.IsAuthenticated)
            {
                RedirectUserByRole(User.Identity.Name);
            }
        }

        private void RedirectUserByRole(string email)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT Role FROM Users WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                object role = cmd.ExecuteScalar();

                if (role != null && role.ToString() == "Admin")
                    Response.Redirect("~/Admin/Dashboard.aspx");
                else
                    Response.Redirect("~/Guest/Home.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "SELECT Role FROM Users WHERE Email = @Email AND Password = @Pass";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Pass", txtPassword.Text);

                    conn.Open();
                    object role = cmd.ExecuteScalar();

                    if (role != null)
                    {
                        string userRole = role.ToString();
                        
                        // Create a custom authentication ticket that includes roles
                        FormsAuthenticationTicket ticket = new FormsAuthenticationTicket(
                            1,                                     // Ticket version
                            txtEmail.Text.Trim(),                  // Username (email)
                            DateTime.Now,                          // Issue date
                            DateTime.Now.AddMinutes(30),           // Expiration
                            chkRemember.Checked,                   // Persistent
                            userRole,                              // User data (this stores the role)
                            FormsAuthentication.FormsCookiePath    // Cookie path
                        );

                        // Encrypt the ticket
                        string hash = FormsAuthentication.Encrypt(ticket);
                        HttpCookie cookie = new HttpCookie(FormsAuthentication.FormsCookieName, hash);

                        if (ticket.IsPersistent) cookie.Expires = ticket.Expiration;
                        Response.Cookies.Add(cookie);

                        // If ReturnUrl exists, use it
                        string returnUrl = Request.QueryString["ReturnUrl"];
                        if (!string.IsNullOrEmpty(returnUrl))
                        {
                            Response.Redirect(returnUrl);
                        }
                        else
                        {
                            if (userRole == "Admin")
                                Response.Redirect("~/Admin/Dashboard.aspx");
                            else
                                Response.Redirect("~/Guest/Home.aspx");
                        }
                    }
                    else
                    {
                        lblMessage.Text = "<div class='alert alert-danger mt-3'>Invalid email or password.</div>";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<div class='alert alert-danger mt-3'>Error: " + ex.Message + "</div>";
            }
        }
    }
}

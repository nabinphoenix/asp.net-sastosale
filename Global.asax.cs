using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;

namespace SastoSaleNepal
{
    public class Global : System.Web.HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
        }

        protected void Application_PostAuthenticateRequest(object sender, EventArgs e)
        {
            HttpCookie authCookie = Request.Cookies[FormsAuthentication.FormsCookieName];
            if (authCookie != null)
            {
                try
                {
                    FormsAuthenticationTicket authTicket = FormsAuthentication.Decrypt(authCookie.Value);
                    if (authTicket != null && !authTicket.Expired)
                    {
                        string[] roles = authTicket.UserData.Split(',');
                        System.Security.Principal.GenericIdentity id = new System.Security.Principal.GenericIdentity(authTicket.Name, "Forms");
                        System.Security.Principal.GenericPrincipal principal = new System.Security.Principal.GenericPrincipal(id, roles);
                        Context.User = principal;
                    }
                }
                catch
                {
                    // Fail silently
                }
            }
        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {
            // After authentication is set up, redirect admins away from Guest pages
            // unless they explicitly chose "View Shop as Customer"
        }

        protected void Application_PreRequestHandlerExecute(object sender, EventArgs e)
        {
            // Check if admin is trying to access the default Guest page on app reopen
            if (Context.User != null && Context.User.Identity.IsAuthenticated && Context.User.IsInRole("Admin"))
            {
                string path = Request.Path.ToLower();
                // Only redirect from Guest pages (not Account, Admin, Customer, or static resources)
                if (path.Contains("/guest/") && Request.QueryString["viewas"] != "guest")
                {
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
            }
        }
    }
}
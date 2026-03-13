using System;
using System.Configuration;
using System.Web.Configuration;
using System.Web.UI;

namespace SastoSaleNepal.Admin
{
    public partial class Settings : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        private void LoadSettings()
        {
            ddlEnvironment.SelectedValue = ConfigurationManager.AppSettings["KhaltiEnvironment"] ?? "Sandbox";
            txtLivePublicKey.Text = ConfigurationManager.AppSettings["KhaltiLivePublicKey"];
            txtLiveSecretKey.Text = ConfigurationManager.AppSettings["KhaltiLiveSecretKey"];
            txtTestPublicKey.Text = ConfigurationManager.AppSettings["KhaltiTestPublicKey"];
            txtTestSecretKey.Text = ConfigurationManager.AppSettings["KhaltiTestSecretKey"];

            UpdateEnvBadge();
        }

        private void UpdateEnvBadge()
        {
            string env = ddlEnvironment.SelectedValue;
            if (env == "Live")
            {
                litEnvStatus.Text = "<span class='env-badge env-live'><i class='bi bi-lightning-fill me-1'></i> Live Mode</span>";
            }
            else
            {
                litEnvStatus.Text = "<span class='env-badge env-sandbox'><i class='bi bi-bug-fill me-1'></i> Sandbox Mode</span>";
            }
        }

        protected void ddlEnvironment_SelectedIndexChanged(object sender, EventArgs e)
        {
            UpdateEnvBadge();
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            try
            {
                Configuration config = WebConfigurationManager.OpenWebConfiguration("~");
                
                config.AppSettings.Settings["KhaltiEnvironment"].Value = ddlEnvironment.SelectedValue;
                config.AppSettings.Settings["KhaltiLivePublicKey"].Value = txtLivePublicKey.Text.Trim();
                config.AppSettings.Settings["KhaltiLiveSecretKey"].Value = txtLiveSecretKey.Text.Trim();
                config.AppSettings.Settings["KhaltiTestPublicKey"].Value = txtTestPublicKey.Text.Trim();
                config.AppSettings.Settings["KhaltiTestSecretKey"].Value = txtTestSecretKey.Text.Trim();

                config.Save(ConfigurationSaveMode.Modified);
                ConfigurationManager.RefreshSection("appSettings");

                litMessage.Text = "<div class='alert alert-success mt-3 py-2 small fw-bold'><i class='bi bi-check-circle me-2'></i> API Keys updated successfully!</div>";
                UpdateEnvBadge();
            }
            catch (Exception ex)
            {
                litMessage.Text = "<div class='alert alert-danger mt-3 py-2 small fw-bold'><i class='bi bi-exclamation-triangle me-2'></i> Error: " + ex.Message + "</div>";
            }
        }
    }
}

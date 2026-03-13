using System;
using System.Web.UI;

namespace SastoSaleNepal.Admin
{
    public partial class AdminProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Loading default data if needed
            }
        }
    }
}

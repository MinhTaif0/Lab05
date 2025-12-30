using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebBanSach
{
    public partial class Customer : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Update cart count display
            UpdateCartCount();
        }

        private void UpdateCartCount()
        {
            int cartCount = 0;
            
            if (Session["Cart"] != null)
            {
                DataTable cart = (DataTable)Session["Cart"];
                cartCount = cart.Rows.Count;
            }
            
            if (cartCount > 0)
            {
                lblCartCount.Text = cartCount.ToString();
                lblCartCount.Visible = true;
            }
            else
            {
                lblCartCount.Visible = false;
            }
        }
    }
}
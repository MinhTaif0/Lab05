using System;
using System.Data;
using System.Web.UI;

namespace WebBanSach
{
    public partial class Test : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTestInfo();
            }
        }

        private void LoadTestInfo()
        {
            // Check login status
            if (Session["IsLoggedIn"] != null && (bool)Session["IsLoggedIn"])
            {
                lblLoginStatus.Text = "Đã đăng nhập";
                lblUserName.Text = Session["HoTen"]?.ToString() ?? "Không rõ";
            }
            else
            {
                lblLoginStatus.Text = "Chưa đăng nhập";
                lblUserName.Text = "N/A";
            }

            // Check cart count
            int cartCount = 0;
            if (Session["Cart"] != null)
            {
                DataTable cart = (DataTable)Session["Cart"];
                cartCount = cart.Rows.Count;
            }
            lblCartCount.Text = cartCount.ToString();
        }
    }
}
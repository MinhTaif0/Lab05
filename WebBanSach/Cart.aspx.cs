using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebBanSach
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCartItems();
            }
        }

        private void LoadCartItems()
        {
            DataTable cart = GetCartFromSession();
            
            if (cart == null || cart.Rows.Count == 0)
            {
                ShowEmptyCart();
                return;
            }

            ShowCartItems(cart);
            CalculateCartSummary(cart);
        }

        private DataTable GetCartFromSession()
        {
            if (Session["Cart"] != null)
            {
                return (DataTable)Session["Cart"];
            }
            return null;
        }

        private void ShowEmptyCart()
        {
            pnlEmptyCart.Visible = true;
            pnlCartItems.Visible = false;
        }

        private void ShowCartItems(DataTable cart)
        {
            pnlEmptyCart.Visible = false;
            pnlCartItems.Visible = true;
            
            rptCartItems.DataSource = cart;
            rptCartItems.DataBind();
        }

        private void CalculateCartSummary(DataTable cart)
        {
            int totalQuantity = 0;
            decimal totalAmount = 0;

            foreach (DataRow row in cart.Rows)
            {
                int quantity = Convert.ToInt32(row["SoLuong"]);
                decimal price = Convert.ToDecimal(row["DonGia"]);
                
                totalQuantity += quantity;
                totalAmount += quantity * price;
            }

            lblTotalQuantity.Text = totalQuantity.ToString();
            lblSubTotal.Text = String.Format("{0:N0} VNĐ", totalAmount);
            lblTotal.Text = String.Format("{0:N0} VNĐ", totalAmount);
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string maSach = e.CommandArgument.ToString();
            
            if (e.CommandName == "Update")
            {
                UpdateCartItem(e.Item, maSach);
            }
            else if (e.CommandName == "Remove")
            {
                RemoveCartItem(maSach);
            }
        }

        private void UpdateCartItem(RepeaterItem item, string maSach)
        {
            TextBox txtQuantity = (TextBox)item.FindControl("txtQuantity");
            int newQuantity;
            
            if (!int.TryParse(txtQuantity.Text, out newQuantity) || newQuantity <= 0)
            {
                ShowMessage("Số lượng không hợp lệ!", "alert-danger");
                LoadCartItems();
                return;
            }

            DataTable cart = GetCartFromSession();
            if (cart != null)
            {
                foreach (DataRow row in cart.Rows)
                {
                    if (row["MaSach"].ToString() == maSach)
                    {
                        row["SoLuong"] = newQuantity;
                        break;
                    }
                }
                
                Session["Cart"] = cart;
                LoadCartItems();
                ShowMessage("Cập nhật số lượng thành công!", "alert-success");
            }
        }

        private void RemoveCartItem(string maSach)
        {
            DataTable cart = GetCartFromSession();
            if (cart != null)
            {
                for (int i = cart.Rows.Count - 1; i >= 0; i--)
                {
                    if (cart.Rows[i]["MaSach"].ToString() == maSach)
                    {
                        cart.Rows.RemoveAt(i);
                        break;
                    }
                }
                
                Session["Cart"] = cart;
                LoadCartItems();
                ShowMessage("Đã xóa sản phẩm khỏi giỏ hàng!", "alert-info");
            }
        }

        protected void btnClearCart_Click(object sender, EventArgs e)
        {
            Session["Cart"] = null;
            LoadCartItems();
            ShowMessage("Đã xóa toàn bộ giỏ hàng!", "alert-info");
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
            {
                Response.Redirect("Login.aspx?ReturnUrl=Cart.aspx");
                return;
            }

            // Check if cart is not empty
            DataTable cart = GetCartFromSession();
            if (cart == null || cart.Rows.Count == 0)
            {
                ShowMessage("Giỏ hàng trống!", "alert-warning");
                return;
            }

            // Redirect to checkout page
            Response.Redirect("Checkout.aspx");
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert " + cssClass;
            lblMessage.Visible = true;
        }
    }
}
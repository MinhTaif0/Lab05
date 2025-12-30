using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebBanSach
{
    public partial class Checkout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
            {
                Response.Redirect("Login.aspx?ReturnUrl=Checkout.aspx");
                return;
            }

            // Check if cart is not empty
            DataTable cart = GetCartFromSession();
            if (cart == null || cart.Rows.Count == 0)
            {
                Response.Redirect("Cart.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCustomerInfo();
                LoadOrderSummary();
            }
        }

        private DataTable GetCartFromSession()
        {
            if (Session["Cart"] != null)
            {
                return (DataTable)Session["Cart"];
            }
            return null;
        }

        private void LoadCustomerInfo()
        {
            // Pre-fill customer information from session
            if (Session["HoTen"] != null)
            {
                txtHoTenNguoiNhan.Text = Session["HoTen"].ToString();
            }
            
            if (Session["DienThoai"] != null)
            {
                txtDienThoaiNguoiNhan.Text = Session["DienThoai"].ToString();
            }
            
            if (Session["DiaChi"] != null)
            {
                txtDiaChiGiaoHang.Text = Session["DiaChi"].ToString();
            }
        }

        private void LoadOrderSummary()
        {
            DataTable cart = GetCartFromSession();
            if (cart != null)
            {
                rptOrderItems.DataSource = cart;
                rptOrderItems.DataBind();
                
                CalculateTotal(cart);
            }
        }

        private void CalculateTotal(DataTable cart)
        {
            decimal totalAmount = 0;

            foreach (DataRow row in cart.Rows)
            {
                int quantity = Convert.ToInt32(row["SoLuong"]);
                decimal price = Convert.ToDecimal(row["DonGia"]);
                totalAmount += quantity * price;
            }

            lblSubTotal.Text = String.Format("{0:N0} VNĐ", totalAmount);
            lblTotal.Text = String.Format("{0:N0} VNĐ", totalAmount);
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    int orderId = CreateOrder();
                    if (orderId > 0)
                    {
                        // Clear cart after successful order
                        Session["Cart"] = null;
                        
                        // Redirect to order confirmation page
                        Response.Redirect("OrderConfirmation.aspx?orderid=" + orderId);
                    }
                    else
                    {
                        ShowMessage("Có lỗi xảy ra khi đặt hàng. Vui lòng thử lại!", "alert-danger");
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Có lỗi xảy ra: " + ex.Message, "alert-danger");
                }
            }
        }

        private int CreateOrder()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            DataTable cart = GetCartFromSession();
            
            if (cart == null || cart.Rows.Count == 0)
            {
                return 0;
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlTransaction transaction = con.BeginTransaction();
                
                try
                {
                    // Calculate total amount
                    decimal totalAmount = 0;
                    foreach (DataRow row in cart.Rows)
                    {
                        int quantity = Convert.ToInt32(row["SoLuong"]);
                        decimal price = Convert.ToDecimal(row["DonGia"]);
                        totalAmount += quantity * price;
                    }

                    // Insert order
                    SqlCommand orderCmd = new SqlCommand(@"INSERT INTO DonHang 
                        (MaKH, TongTien, HoTenNguoiNhan, DiaChiGiaoHang, DienThoaiNguoiNhan, GhiChu) 
                        VALUES (@MaKH, @TongTien, @HoTenNguoiNhan, @DiaChiGiaoHang, @DienThoaiNguoiNhan, @GhiChu);
                        SELECT SCOPE_IDENTITY();", con, transaction);

                    orderCmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                    orderCmd.Parameters.AddWithValue("@TongTien", totalAmount);
                    orderCmd.Parameters.AddWithValue("@HoTenNguoiNhan", txtHoTenNguoiNhan.Text.Trim());
                    orderCmd.Parameters.AddWithValue("@DiaChiGiaoHang", txtDiaChiGiaoHang.Text.Trim());
                    orderCmd.Parameters.AddWithValue("@DienThoaiNguoiNhan", txtDienThoaiNguoiNhan.Text.Trim());
                    orderCmd.Parameters.AddWithValue("@GhiChu", txtGhiChu.Text.Trim());

                    int orderId = Convert.ToInt32(orderCmd.ExecuteScalar());

                    // Insert order details
                    foreach (DataRow row in cart.Rows)
                    {
                        int maSach = Convert.ToInt32(row["MaSach"]);
                        int quantity = Convert.ToInt32(row["SoLuong"]);
                        decimal price = Convert.ToDecimal(row["DonGia"]);
                        decimal thanhTien = quantity * price;

                        SqlCommand detailCmd = new SqlCommand(@"INSERT INTO ChiTietDonHang 
                            (MaDonHang, MaSach, SoLuong, DonGia, ThanhTien) 
                            VALUES (@MaDonHang, @MaSach, @SoLuong, @DonGia, @ThanhTien)", con, transaction);

                        detailCmd.Parameters.AddWithValue("@MaDonHang", orderId);
                        detailCmd.Parameters.AddWithValue("@MaSach", maSach);
                        detailCmd.Parameters.AddWithValue("@SoLuong", quantity);
                        detailCmd.Parameters.AddWithValue("@DonGia", price);
                        detailCmd.Parameters.AddWithValue("@ThanhTien", thanhTien);

                        detailCmd.ExecuteNonQuery();

                        // Update book stock
                        SqlCommand updateStockCmd = new SqlCommand(@"UPDATE Sach 
                            SET SoLuongTon = SoLuongTon - @SoLuong 
                            WHERE MaSach = @MaSach", con, transaction);

                        updateStockCmd.Parameters.AddWithValue("@SoLuong", quantity);
                        updateStockCmd.Parameters.AddWithValue("@MaSach", maSach);
                        updateStockCmd.ExecuteNonQuery();
                    }

                    transaction.Commit();
                    return orderId;
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert " + cssClass;
            lblMessage.Visible = true;
        }
    }
}
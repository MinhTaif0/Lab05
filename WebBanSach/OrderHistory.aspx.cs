using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebBanSach
{
    public partial class OrderHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
            {
                Response.Redirect("Login.aspx?ReturnUrl=OrderHistory.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrderHistory();
            }
        }

        private void LoadOrderHistory()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"SELECT MaDonHang, NgayDat, TongTien, TrangThai, 
                                                     HoTenNguoiNhan, DiaChiGiaoHang, DienThoaiNguoiNhan, GhiChu
                                                     FROM DonHang 
                                                     WHERE MaKH = @MaKH 
                                                     ORDER BY NgayDat DESC", con);
                    
                    cmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                    
                    con.Open();
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable orders = new DataTable();
                    adapter.Fill(orders);
                    
                    if (orders.Rows.Count == 0)
                    {
                        ShowEmptyOrders();
                    }
                    else
                    {
                        ShowOrderList(orders);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Có lỗi xảy ra khi tải lịch sử đơn hàng: " + ex.Message, "alert-danger");
            }
        }

        private void ShowEmptyOrders()
        {
            pnlEmptyOrders.Visible = true;
            pnlOrderList.Visible = false;
        }

        private void ShowOrderList(DataTable orders)
        {
            pnlEmptyOrders.Visible = false;
            pnlOrderList.Visible = true;
            
            rptOrders.DataSource = orders;
            rptOrders.DataBind();
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;
                int orderId = Convert.ToInt32(row["MaDonHang"]);
                
                // Find the nested repeater for order details
                Repeater rptOrderDetails = (Repeater)e.Item.FindControl("rptOrderDetails");
                
                if (rptOrderDetails != null)
                {
                    LoadOrderDetails(orderId, rptOrderDetails);
                }
            }
        }

        private void LoadOrderDetails(int orderId, Repeater rptOrderDetails)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"SELECT ct.SoLuong, ct.DonGia, ct.ThanhTien,
                                                     s.TenSach, s.AnhBia
                                                     FROM ChiTietDonHang ct
                                                     INNER JOIN Sach s ON ct.MaSach = s.MaSach
                                                     WHERE ct.MaDonHang = @MaDonHang
                                                     ORDER BY s.TenSach", con);
                    
                    cmd.Parameters.AddWithValue("@MaDonHang", orderId);
                    
                    con.Open();
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable orderDetails = new DataTable();
                    adapter.Fill(orderDetails);
                    
                    rptOrderDetails.DataSource = orderDetails;
                    rptOrderDetails.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Log error but don't show to user in nested repeater
                System.Diagnostics.Debug.WriteLine("Error loading order details: " + ex.Message);
            }
        }

        protected string GetStatusClass(string status)
        {
            switch (status?.ToLower())
            {
                case "chờ xử lý":
                    return "status-pending";
                case "đã xác nhận":
                    return "status-confirmed";
                case "đang giao hàng":
                    return "status-shipping";
                case "đã giao hàng":
                    return "status-delivered";
                case "đã hủy":
                    return "status-cancelled";
                default:
                    return "status-pending";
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
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebBanSach
{
    public partial class OrderConfirmation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string orderIdParam = Request.QueryString["orderid"];
            if (string.IsNullOrEmpty(orderIdParam))
            {
                Response.Redirect("Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int orderId;
                if (int.TryParse(orderIdParam, out orderId))
                {
                    LoadOrderDetails(orderId);
                }
                else
                {
                    Response.Redirect("Default.aspx");
                }
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Load order information
                    SqlCommand orderCmd = new SqlCommand(@"SELECT dh.MaDonHang, dh.NgayDat, dh.TongTien, dh.TrangThai,
                                                         dh.HoTenNguoiNhan, dh.DiaChiGiaoHang, dh.DienThoaiNguoiNhan, dh.GhiChu
                                                         FROM DonHang dh
                                                         WHERE dh.MaDonHang = @MaDonHang AND dh.MaKH = @MaKH", con);
                    
                    orderCmd.Parameters.AddWithValue("@MaDonHang", orderId);
                    orderCmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                    
                    con.Open();
                    SqlDataReader orderReader = orderCmd.ExecuteReader();
                    
                    if (orderReader.Read())
                    {
                        // Display order information
                        lblOrderId.Text = "#" + orderReader["MaDonHang"].ToString();
                        lblOrderDate.Text = Convert.ToDateTime(orderReader["NgayDat"]).ToString("dd/MM/yyyy HH:mm");
                        lblOrderStatus.Text = orderReader["TrangThai"].ToString();
                        lblTotalAmount.Text = String.Format("{0:N0} VNĐ", orderReader["TongTien"]);
                        
                        // Display delivery information
                        lblReceiverName.Text = orderReader["HoTenNguoiNhan"].ToString();
                        lblReceiverPhone.Text = orderReader["DienThoaiNguoiNhan"].ToString();
                        lblDeliveryAddress.Text = orderReader["DiaChiGiaoHang"].ToString();
                        
                        string note = orderReader["GhiChu"]?.ToString();
                        if (!string.IsNullOrEmpty(note))
                        {
                            lblNote.Text = note;
                            pnlNote.Visible = true;
                        }
                        
                        orderReader.Close();
                        
                        // Load order details
                        LoadOrderItems(orderId, con);
                    }
                    else
                    {
                        orderReader.Close();
                        Response.Redirect("Default.aspx");
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error and redirect
                Response.Redirect("Default.aspx");
            }
        }

        private void LoadOrderItems(int orderId, SqlConnection con)
        {
            SqlCommand detailCmd = new SqlCommand(@"SELECT ct.SoLuong, ct.DonGia, ct.ThanhTien,
                                                   s.MaSach, s.TenSach, s.AnhBia
                                                   FROM ChiTietDonHang ct
                                                   INNER JOIN Sach s ON ct.MaSach = s.MaSach
                                                   WHERE ct.MaDonHang = @MaDonHang
                                                   ORDER BY s.TenSach", con);
            
            detailCmd.Parameters.AddWithValue("@MaDonHang", orderId);
            
            SqlDataAdapter adapter = new SqlDataAdapter(detailCmd);
            DataTable orderDetails = new DataTable();
            adapter.Fill(orderDetails);
            
            rptOrderDetails.DataSource = orderDetails;
            rptOrderDetails.DataBind();
            
            // Calculate totals
            decimal totalAmount = 0;
            foreach (DataRow row in orderDetails.Rows)
            {
                totalAmount += Convert.ToDecimal(row["ThanhTien"]);
            }
            
            lblSubTotal.Text = String.Format("{0:N0} VNĐ", totalAmount);
            lblFinalTotal.Text = String.Format("{0:N0} VNĐ", totalAmount);
        }
    }
}
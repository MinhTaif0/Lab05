using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using WebBanSach.Helpers;

namespace WebBanSach
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
            }
        }

        protected void btnDangKy_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
                
                try
                {
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        // Check if username already exists
                        SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM KhachHang WHERE TenDangNhap = @TenDangNhap OR Email = @Email", con);
                        checkCmd.Parameters.AddWithValue("@TenDangNhap", txtTenDangNhap.Text.Trim());
                        checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        
                        con.Open();
                        int count = (int)checkCmd.ExecuteScalar();
                        
                        if (count > 0)
                        {
                            lblMessage.Text = "<span class='error-message'>Tên đăng nhập hoặc email đã tồn tại!</span>";
                            return;
                        }
                        
                        // Insert new customer
                        SqlCommand insertCmd = new SqlCommand(@"INSERT INTO KhachHang (HoTen, TenDangNhap, MatKhau, NgaySinh, Email, DiaChi, DienThoai) 
                                                            VALUES (@HoTen, @TenDangNhap, @MatKhau, @NgaySinh, @Email, @DiaChi, @DienThoai)", con);
                        
                        insertCmd.Parameters.AddWithValue("@HoTen", txtHoTen.Text.Trim());
                        insertCmd.Parameters.AddWithValue("@TenDangNhap", txtTenDangNhap.Text.Trim());
                        insertCmd.Parameters.AddWithValue("@MatKhau", PasswordHelper.HashPassword(txtMatKhau.Text));
                        insertCmd.Parameters.AddWithValue("@NgaySinh", string.IsNullOrEmpty(txtNgaySinh.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtNgaySinh.Text));
                        insertCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        insertCmd.Parameters.AddWithValue("@DiaChi", string.IsNullOrEmpty(txtDiaChi.Text) ? (object)DBNull.Value : txtDiaChi.Text.Trim());
                        insertCmd.Parameters.AddWithValue("@DienThoai", string.IsNullOrEmpty(txtDienThoai.Text) ? (object)DBNull.Value : txtDienThoai.Text.Trim());
                        
                        int result = insertCmd.ExecuteNonQuery();
                        
                        if (result > 0)
                        {
                            lblMessage.Text = "<span class='success-message'>Đăng ký thành công! Vui lòng đăng nhập.</span>";
                            ClearForm();
                            
                            // Redirect to login page after 2 seconds
                            ClientScript.RegisterStartupScript(this.GetType(), "redirect", "setTimeout(function(){ window.location.href='Login.aspx'; }, 2000);", true);
                        }
                        else
                        {
                            lblMessage.Text = "<span class='error-message'>Đăng ký không thành công. Vui lòng thử lại!</span>";
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "<span class='error-message'>Lỗi: " + ex.Message + "</span>";
                }
            }
        }
        
        private void ClearForm()
        {
            txtHoTen.Text = "";
            txtTenDangNhap.Text = "";
            txtMatKhau.Text = "";
            txtXacNhanMatKhau.Text = "";
            txtNgaySinh.Text = "";
            txtEmail.Text = "";
            txtDiaChi.Text = "";
            txtDienThoai.Text = "";
        }
    }
}

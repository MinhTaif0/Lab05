using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace WebBanSach
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
                
                try
                {
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        // Check if email exists in database
                        SqlCommand checkCmd = new SqlCommand("SELECT MaKH, HoTen, TenDangNhap FROM KhachHang WHERE Email = @Email AND TrangThai = 1", con);
                        checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        
                        con.Open();
                        SqlDataReader reader = checkCmd.ExecuteReader();
                        
                        if (reader.Read())
                        {
                            // Generate new temporary password
                            string tempPassword = GenerateRandomPassword();
                            
                            reader.Close();
                            
                            // Update password in database
                            SqlCommand updateCmd = new SqlCommand("UPDATE KhachHang SET MatKhau = @MatKhau WHERE MaKH = @MaKH", con);
                            updateCmd.Parameters.AddWithValue("@MatKhau", tempPassword);
                            updateCmd.Parameters.AddWithValue("@MaKH", reader["MaKH"]);
                            
                            int result = updateCmd.ExecuteNonQuery();
                            
                            if (result > 0)
                            {
                                // In a real application, you would send this password via email
                                // For demo purposes, we'll display it on screen
                                lblMessage.Text = $"<div class='success-message'>" +
                                    $"Mật khẩu mới của bạn đã được tạo.<br/>" +
                                    $"Mật khẩu tạm thời: <strong>{tempPassword}</strong><br/>" +
                                    $"Vui lòng đăng nhập và đổi mật khẩu ngay lập tức.</div>";
                                
                                // Clear the form
                                txtEmail.Text = "";
                            }
                            else
                            {
                                lblMessage.Text = "<span class='error-message'>Không thể đặt lại mật khẩu. Vui lòng thử lại!</span>";
                            }
                        }
                        else
                        {
                            lblMessage.Text = "<span class='error-message'>Email không tồn tại trong hệ thống!</span>";
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "<span class='error-message'>Lỗi: " + ex.Message + "</span>";
                }
            }
        }
        
        private string GenerateRandomPassword()
        {
            // Generate a random 8-character password
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
            var random = new Random();
            string password = "";
            
            for (int i = 0; i < 8; i++)
            {
                password += chars[random.Next(chars.Length)];
            }
            
            return password;
        }
    }
}

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace WebBanSach
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
            {
                Response.Redirect("Login.aspx?ReturnUrl=Profile.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserProfile();
                lblMessage.Text = "";
            }
        }

        private void LoadUserProfile()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"SELECT HoTen, TenDangNhap, Email, NgaySinh, DiaChi, DienThoai 
                                                  FROM KhachHang 
                                                  WHERE MaKH = @MaKH", con);
                    
                    cmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                    
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    
                    if (reader.Read())
                    {
                        txtHoTen.Text = reader["HoTen"].ToString();
                        txtTenDangNhap.Text = reader["TenDangNhap"].ToString();
                        txtEmail.Text = reader["Email"].ToString();
                        
                        if (reader["NgaySinh"] != DBNull.Value)
                        {
                            txtNgaySinh.Text = Convert.ToDateTime(reader["NgaySinh"]).ToString("yyyy-MM-dd");
                        }
                        
                        txtDiaChi.Text = reader["DiaChi"]?.ToString() ?? "";
                        txtDienThoai.Text = reader["DienThoai"]?.ToString() ?? "";
                    }
                    
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<span class='error-message'>Lỗi khi tải thông tin: " + ex.Message + "</span>";
            }
        }

        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            // Enable editing
            txtHoTen.ReadOnly = false;
            txtEmail.ReadOnly = false;
            txtNgaySinh.ReadOnly = false;
            txtDiaChi.ReadOnly = false;
            txtDienThoai.ReadOnly = false;
            
            // Show/hide buttons
            btnEditProfile.Visible = false;
            btnSaveProfile.Visible = true;
            btnCancelEdit.Visible = true;
            
            lblMessage.Text = "";
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Check if email is already used by another user
                    SqlCommand checkEmailCmd = new SqlCommand("SELECT COUNT(*) FROM KhachHang WHERE Email = @Email AND MaKH != @MaKH", con);
                    checkEmailCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    checkEmailCmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                    
                    con.Open();
                    int emailCount = (int)checkEmailCmd.ExecuteScalar();
                    
                    if (emailCount > 0)
                    {
                        lblMessage.Text = "<span class='error-message'>Email đã được sử dụng bởi tài khoản khác!</span>";
                        return;
                    }
                    
                    // Update user profile
                    SqlCommand updateCmd = new SqlCommand(@"UPDATE KhachHang 
                                                        SET HoTen = @HoTen, Email = @Email, NgaySinh = @NgaySinh, 
                                                            DiaChi = @DiaChi, DienThoai = @DienThoai 
                                                        WHERE MaKH = @MaKH", con);
                    
                    updateCmd.Parameters.AddWithValue("@HoTen", txtHoTen.Text.Trim());
                    updateCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    updateCmd.Parameters.AddWithValue("@NgaySinh", string.IsNullOrEmpty(txtNgaySinh.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtNgaySinh.Text));
                    updateCmd.Parameters.AddWithValue("@DiaChi", string.IsNullOrEmpty(txtDiaChi.Text) ? (object)DBNull.Value : txtDiaChi.Text.Trim());
                    updateCmd.Parameters.AddWithValue("@DienThoai", string.IsNullOrEmpty(txtDienThoai.Text) ? (object)DBNull.Value : txtDienThoai.Text.Trim());
                    updateCmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                    
                    int result = updateCmd.ExecuteNonQuery();
                    
                    if (result > 0)
                    {
                        // Update session
                        Session["HoTen"] = txtHoTen.Text.Trim();
                        Session["Email"] = txtEmail.Text.Trim();
                        Session["DiaChi"] = txtDiaChi.Text.Trim();
                        Session["DienThoai"] = txtDienThoai.Text.Trim();
                        
                        lblMessage.Text = "<span class='success-message'>Cập nhật thông tin thành công!</span>";
                        
                        // Disable editing
                        SetReadOnlyMode(true);
                    }
                    else
                    {
                        lblMessage.Text = "<span class='error-message'>Cập nhật không thành công. Vui lòng thử lại!</span>";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<span class='error-message'>Lỗi: " + ex.Message + "</span>";
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            // Reload original data
            LoadUserProfile();
            
            // Disable editing
            SetReadOnlyMode(true);
            
            lblMessage.Text = "";
        }

        private void SetReadOnlyMode(bool isReadOnly)
        {
            txtHoTen.ReadOnly = isReadOnly;
            txtEmail.ReadOnly = isReadOnly;
            txtNgaySinh.ReadOnly = isReadOnly;
            txtDiaChi.ReadOnly = isReadOnly;
            txtDienThoai.ReadOnly = isReadOnly;
            
            btnEditProfile.Visible = isReadOnly;
            btnSaveProfile.Visible = !isReadOnly;
            btnCancelEdit.Visible = !isReadOnly;
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
                
                try
                {
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        // Verify current password
                        SqlCommand verifyCmd = new SqlCommand("SELECT COUNT(*) FROM KhachHang WHERE MaKH = @MaKH AND MatKhau = @MatKhau", con);
                        verifyCmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                        verifyCmd.Parameters.AddWithValue("@MatKhau", txtCurrentPassword.Text);
                        
                        con.Open();
                        int count = (int)verifyCmd.ExecuteScalar();
                        
                        if (count == 0)
                        {
                            lblMessage.Text = "<span class='error-message'>Mật khẩu hiện tại không đúng!</span>";
                            return;
                        }
                        
                        // Update password
                        SqlCommand updateCmd = new SqlCommand("UPDATE KhachHang SET MatKhau = @MatKhau WHERE MaKH = @MaKH", con);
                        updateCmd.Parameters.AddWithValue("@MatKhau", txtNewPassword.Text);
                        updateCmd.Parameters.AddWithValue("@MaKH", Session["MaKH"]);
                        
                        int result = updateCmd.ExecuteNonQuery();
                        
                        if (result > 0)
                        {
                            lblMessage.Text = "<span class='success-message'>Đổi mật khẩu thành công!</span>";
                            
                            // Clear password fields
                            txtCurrentPassword.Text = "";
                            txtNewPassword.Text = "";
                            txtConfirmNewPassword.Text = "";
                        }
                        else
                        {
                            lblMessage.Text = "<span class='error-message'>Đổi mật khẩu không thành công. Vui lòng thử lại!</span>";
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "<span class='error-message'>Lỗi: " + ex.Message + "</span>";
                }
            }
        }
    }
}

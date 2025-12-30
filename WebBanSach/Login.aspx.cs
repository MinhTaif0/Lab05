using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using WebBanSach.Helpers;

namespace WebBanSach
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is already logged in
            if (Session["MaKH"] != null)
            {
                Response.Redirect("Default.aspx");
            }
            
            if (!IsPostBack)
            {
                lblMessage.Text = "";
                
                // Load username and password from cookies if remember me was checked
                if (Request.Cookies["Username"] != null && Request.Cookies["Password"] != null)
                {
                    txtTenDangNhap.Text = Request.Cookies["Username"].Value;
                    txtMatKhau.Text = Request.Cookies["Password"].Value;
                    chkRememberMe.Checked = true;
                }
            }
        }

        protected void btnDangNhap_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
                string username = txtTenDangNhap.Text.Trim();
                string password = txtMatKhau.Text;
                string ipAddress = Request.UserHostAddress;
                
                try
                {
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        // First check if account is locked
                        SqlCommand checkLockCmd = new SqlCommand(@"SELECT AccountLocked, FailedLoginAttempts, LastFailedLogin 
                                                                 FROM KhachHang 
                                                                 WHERE TenDangNhap = @TenDangNhap", con);
                        checkLockCmd.Parameters.AddWithValue("@TenDangNhap", username);
                        
                        con.Open();
                        SqlDataReader lockReader = checkLockCmd.ExecuteReader();
                        
                        if (lockReader.Read())
                        {
                            bool accountLocked = Convert.ToBoolean(lockReader["AccountLocked"]);
                            int failedAttempts = Convert.ToInt32(lockReader["FailedLoginAttempts"]);
                            DateTime? lastFailedLogin = lockReader["LastFailedLogin"] as DateTime?;
                            
                            lockReader.Close();
                            
                            // Check if account is locked and lockout period hasn't expired
                            if (accountLocked && lastFailedLogin.HasValue && 
                                DateTime.Now.Subtract(lastFailedLogin.Value).TotalMinutes < 30)
                            {
                                LogLoginAttempt(username, ipAddress, false, "Tài khoản đã bị khóa");
                                lblMessage.Text = "<span class='error-message'>Tài khoản đã bị khóa. Vui lòng thử lại sau 30 phút.</span>";
                                return;
                            }
                            
                            // Reset failed attempts if lockout period has expired
                            if (accountLocked && lastFailedLogin.HasValue && 
                                DateTime.Now.Subtract(lastFailedLogin.Value).TotalMinutes >= 30)
                            {
                                SqlCommand resetCmd = new SqlCommand(@"UPDATE KhachHang 
                                                                     SET FailedLoginAttempts = 0, AccountLocked = 0, LastFailedLogin = NULL 
                                                                     WHERE TenDangNhap = @TenDangNhap", con);
                                resetCmd.Parameters.AddWithValue("@TenDangNhap", username);
                                resetCmd.ExecuteNonQuery();
                            }
                        }
                        else
                        {
                            lockReader.Close();
                            
                            // Username doesn't exist
                            LogLoginAttempt(username, ipAddress, false, "Username không tồn tại");
                            lblMessage.Text = "<span class='error-message'>Tên đăng nhập hoặc mật khẩu không đúng!</span>";
                            return;
                        }
                        
                        // Now attempt authentication - get user data first
                        SqlCommand cmd = new SqlCommand(@"SELECT MaKH, HoTen, TenDangNhap, Email, DiaChi, DienThoai, FailedLoginAttempts, MatKhau 
                                                      FROM KhachHang 
                                                      WHERE TenDangNhap = @TenDangNhap AND TrangThai = 1", con);
                        
                        cmd.Parameters.AddWithValue("@TenDangNhap", username);
                        
                        SqlDataReader reader = cmd.ExecuteReader();
                        
                        if (reader.Read())
                        {
                            // Verify password hash
                            string storedHash = reader["MatKhau"].ToString();
                            bool passwordValid = PasswordHelper.CheckPassword(storedHash, password);
                            
                            if (!passwordValid)
                            {
                                reader.Close();
                                
                                // Failed login - increment failed attempts
                                SqlCommand updateCmd = new SqlCommand(@"UPDATE KhachHang 
                                                                     SET FailedLoginAttempts = FailedLoginAttempts + 1, 
                                                                         LastFailedLogin = GETDATE() 
                                                                     WHERE TenDangNhap = @TenDangNhap", con);
                                updateCmd.Parameters.AddWithValue("@TenDangNhap", username);
                                updateCmd.ExecuteNonQuery();
                                
                                // Check if account should be locked (5 failed attempts)
                                SqlCommand checkAttemptsCmd = new SqlCommand(@"SELECT FailedLoginAttempts FROM KhachHang WHERE TenDangNhap = @TenDangNhap", con);
                                checkAttemptsCmd.Parameters.AddWithValue("@TenDangNhap", username);
                                int currentAttempts = Convert.ToInt32(checkAttemptsCmd.ExecuteScalar());
                                
                                if (currentAttempts >= 5)
                                {
                                    // Lock the account
                                    SqlCommand lockCmd = new SqlCommand(@"UPDATE KhachHang SET AccountLocked = 1 WHERE TenDangNhap = @TenDangNhap", con);
                                    lockCmd.Parameters.AddWithValue("@TenDangNhap", username);
                                    lockCmd.ExecuteNonQuery();
                                    
                                    LogLoginAttempt(username, ipAddress, false, "Tài khoản bị khóa sau 5 lần đăng nhập thất bại");
                                    lblMessage.Text = "<span class='error-message'>Tài khoản đã bị khóa do 5 lần đăng nhập thất bại. Vui lòng thử lại sau 30 phút.</span>";
                                }
                                else
                                {
                                    LogLoginAttempt(username, ipAddress, false, "Mật khẩu không đúng");
                                    lblMessage.Text = $"<span class='error-message'>Tên đăng nhập hoặc mật khẩu không đúng! (Còn {5 - currentAttempts} lần thử)</span>";
                                }
                                return;
                            }
                            
                            // Password is correct - proceed with login
                            // Successful login - reset failed attempts
                            SqlCommand resetCmd = new SqlCommand(@"UPDATE KhachHang 
                                                                 SET FailedLoginAttempts = 0, AccountLocked = 0, LastFailedLogin = NULL 
                                                                 WHERE MaKH = @MaKH", con);
                            resetCmd.Parameters.AddWithValue("@MaKH", reader["MaKH"]);
                            resetCmd.ExecuteNonQuery();
                            
                            // Log successful login attempt
                            LogLoginAttempt(username, ipAddress, true, null);
                            
                            // Store user information in session
                            Session["MaKH"] = reader["MaKH"];
                            Session["HoTen"] = reader["HoTen"];
                            Session["TenDangNhap"] = reader["TenDangNhap"];
                            Session["Email"] = reader["Email"];
                            Session["DiaChi"] = reader["DiaChi"];
                            Session["DienThoai"] = reader["DienThoai"];
                            Session["IsLoggedIn"] = true;
                            
                            // Handle remember me functionality
                            if (chkRememberMe.Checked)
                            {
                                // Create persistent cookies
                                HttpCookie usernameCookie = new HttpCookie("Username", username);
                                usernameCookie.Expires = DateTime.Now.AddDays(30);
                                Response.Cookies.Add(usernameCookie);
                                
                                HttpCookie passwordCookie = new HttpCookie("Password", password);
                                passwordCookie.Expires = DateTime.Now.AddDays(30);
                                Response.Cookies.Add(passwordCookie);
                            }
                            else
                            {
                                // Clear cookies if not remember me
                                if (Request.Cookies["Username"] != null)
                                {
                                    Response.Cookies["Username"].Expires = DateTime.Now.AddDays(-1);
                                }
                                if (Request.Cookies["Password"] != null)
                                {
                                    Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);
                                }
                            }
                            
                            // Redirect to home page or previous page
                            string returnUrl = Request.QueryString["ReturnUrl"];
                            if (!string.IsNullOrEmpty(returnUrl))
                            {
                                Response.Redirect(returnUrl);
                            }
                            else
                            {
                                Response.Redirect("Default.aspx");
                            }
                        }
                        else
                        {
                            // Failed login - increment failed attempts
                            reader.Close();
                            
                            SqlCommand updateCmd = new SqlCommand(@"UPDATE KhachHang 
                                                                 SET FailedLoginAttempts = FailedLoginAttempts + 1, 
                                                                     LastFailedLogin = GETDATE() 
                                                                 WHERE TenDangNhap = @TenDangNhap", con);
                            updateCmd.Parameters.AddWithValue("@TenDangNhap", username);
                            updateCmd.ExecuteNonQuery();
                            
                            // Check if account should be locked (5 failed attempts)
                            SqlCommand checkAttemptsCmd = new SqlCommand(@"SELECT FailedLoginAttempts FROM KhachHang WHERE TenDangNhap = @TenDangNhap", con);
                            checkAttemptsCmd.Parameters.AddWithValue("@TenDangNhap", username);
                            int currentAttempts = Convert.ToInt32(checkAttemptsCmd.ExecuteScalar());
                            
                            if (currentAttempts >= 5)
                            {
                                // Lock the account
                                SqlCommand lockCmd = new SqlCommand(@"UPDATE KhachHang SET AccountLocked = 1 WHERE TenDangNhap = @TenDangNhap", con);
                                lockCmd.Parameters.AddWithValue("@TenDangNhap", username);
                                lockCmd.ExecuteNonQuery();
                                
                                LogLoginAttempt(username, ipAddress, false, "Tài khoản bị khóa sau 5 lần đăng nhập thất bại");
                                lblMessage.Text = "<span class='error-message'>Tài khoản đã bị khóa do 5 lần đăng nhập thất bại. Vui lòng thử lại sau 30 phút.</span>";
                            }
                            else
                            {
                                LogLoginAttempt(username, ipAddress, false, "Mật khẩu không đúng");
                                lblMessage.Text = $"<span class='error-message'>Tên đăng nhập hoặc mật khẩu không đúng! (Còn {5 - currentAttempts} lần thử)</span>";
                            }
                        }
                        
                        reader.Close();
                    }
                }
                catch (Exception ex)
                {
                    LogLoginAttempt(username, ipAddress, false, "Lỗi hệ thống: " + ex.Message);
                    lblMessage.Text = "<span class='error-message'>Lỗi: " + ex.Message + "</span>";
                }
            }
        }
        
        private void LogLoginAttempt(string username, string ipAddress, bool success, string failureReason)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"INSERT INTO LoginAttempts (Username, AttemptTime, IPAddress, Success, FailureReason) 
                                                    VALUES (@Username, @AttemptTime, @IPAddress, @Success, @FailureReason)", con);
                    
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@AttemptTime", DateTime.Now);
                    cmd.Parameters.AddWithValue("@IPAddress", ipAddress);
                    cmd.Parameters.AddWithValue("@Success", success);
                    cmd.Parameters.AddWithValue("@FailureReason", failureReason ?? (object)DBNull.Value);
                    
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                // Log error but don't show to user
                System.Diagnostics.Debug.WriteLine("Error logging login attempt: " + ex.Message);
            }
        }
    }
}

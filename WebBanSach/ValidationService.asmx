<%@ WebService Language="C#" Class="WebBanSach.ValidationService" %>

using System;
using System.Web.Services;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.Script.Services;
using WebBanSach.Helpers;

namespace WebBanSach
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [ScriptService]
    public class ValidationService : System.Web.Services.WebService
    {
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool ValidateUsername(string username)
        {
            if (string.IsNullOrEmpty(username) || username.Length < 5)
                return false;

            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM KhachHang WHERE TenDangNhap = @TenDangNhap", con);
                    cmd.Parameters.AddWithValue("@TenDangNhap", username.Trim());
                    
                    con.Open();
                    int count = (int)cmd.ExecuteScalar();
                    
                    return count == 0; // Return true if username is available
                }
            }
            catch
            {
                return false;
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool ValidateEmail(string email)
        {
            if (string.IsNullOrEmpty(email))
                return false;

            // Basic email format validation
            var emailRegex = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";
            if (!System.Text.RegularExpressions.Regex.IsMatch(email, emailRegex))
                return false;

            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM KhachHang WHERE Email = @Email", con);
                    cmd.Parameters.AddWithValue("@Email", email.Trim());
                    
                    con.Open();
                    int count = (int)cmd.ExecuteScalar();
                    
                    return count == 0; // Return true if email is available
                }
            }
            catch
            {
                return false;
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public int GetPasswordStrength(string password)
        {
            return PasswordHelper.GetPasswordStrength(password);
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string GenerateSecurePassword()
        {
            return PasswordHelper.GenerateRandomPassword(8);
        }
    }
}

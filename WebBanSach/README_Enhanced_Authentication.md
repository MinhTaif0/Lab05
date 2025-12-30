# Hướng dẫn cài đặt và sử dụng Chức năng Đăng ký/Đăng nhập Nâng cao

## Các tính năng mới đã được thêm vào

### 1. Tính năng Đăng nhập nâng cao
- **Ghi nhớ đăng nhập**: Lưu cookie username/password trong 30 ngày
- **Quên mật khẩu**: Tự động tạo mật khẩu tạm thời và gửi cho user
- **Theo dõi đăng nhập**: Ghi lại tất cả lần đăng nhập thành công/thất bại
- **Khóa tài khoản**: Tự động khóa sau 5 lần đăng nhập thất bại (30 phút)

### 2. Tính năng Đăng ký nâng cao
- **Độ mạnh mật khẩu**: Hiển thị thanh progress màu sắc theo độ mạnh
- **AJAX validation**: Kiểm tra username/email có sẵn real-time
- **Password hashing**: Sử dụng PBKDF2 với salt để bảo mật mật khẩu

### 3. Quản lý tài khoản
- **Profile page**: Chỉnh sửa thông tin cá nhân
- **Đổi mật khẩu**: Xác nhận mật khẩu cũ trước khi đổi
- **Session management**: Quản lý trạng thái đăng nhập

## Cài đặt cơ sở dữ liệu

Chạy các file SQL sau để cập nhật database:

1. **Tạo bảng khách hàng**:
   ```
   Database/CreateKhachHangTable.sql
   ```

2. **Thêm theo dõi đăng nhập**:
   ```
   Database/LoginAttempts.sql
   ```

## Các file mới được tạo

### Authentication Pages
- `Login.aspx` - Trang đăng nhập (đã nâng cao)
- `Registration.aspx` - Trang đăng ký (đã nâng cao)
- `Logout.aspx` - Trang đăng xuất
- `ForgotPassword.aspx` - Trang quên mật khẩu
- `Profile.aspx` - Trang quản lý tài khoản

### Security & Validation
- `Helpers/PasswordHelper.cs` - Helper cho password hashing
- `ValidationService.asmx` - Web service cho AJAX validation

### Database Scripts
- `Database/CreateKhachHangTable.sql` - Tạo bảng KhachHang
- `Database/LoginAttempts.sql` - Tạo bảng theo dõi đăng nhập

## Cấu trúc database

### Bảng KhachHang (đã cập nhật)
```sql
CREATE TABLE [dbo].[KhachHang](
	[MaKH] [int] IDENTITY(1,1) NOT NULL,
	[HoTen] [nvarchar](100) NOT NULL,
	[TenDangNhap] [nvarchar](50) NOT NULL,
	[MatKhau] [nvarchar](100) NOT NULL, -- Đã hash
	[NgaySinh] [date] NULL,
	[Email] [nvarchar](100) NOT NULL,
	[DiaChi] [nvarchar](200) NULL,
	[DienThoai] [nvarchar](20) NULL,
	[NgayDangKy] [datetime] DEFAULT GETDATE() NOT NULL,
	[TrangThai] [bit] DEFAULT 1 NOT NULL,
	[FailedLoginAttempts] [int] DEFAULT 0 NOT NULL, -- Thêm
	[LastFailedLogin] [datetime] NULL, -- Thêm
	[AccountLocked] [bit] DEFAULT 0 NOT NULL -- Thêm
)
```

### Bảng LoginAttempts (mới)
```sql
CREATE TABLE [dbo].[LoginAttempts](
	[AttemptID] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[AttemptTime] [datetime] DEFAULT GETDATE() NOT NULL,
	[IPAddress] [nvarchar](45) NULL,
	[Success] [bit] NOT NULL,
	[FailureReason] [nvarchar](200) NULL
)
```

## Security Features

### Password Hashing
- Sử dụng PBKDF2 với 10,000 iterations
- Salt ngẫu nhiên 128-bit cho mỗi password
- Backward compatible với plain text passwords cũ

### Account Lockout
- 5 lần đăng nhập thất bại → khóa tài khoản 30 phút
- Tự động mở khóa sau 30 phút
- Ghi lại IP address và lý do thất bại

### Session Management
- Session variables cho user info
- Cookie persistent cho "Remember Me"
- Clear session và cookies khi logout

## AJAX Validation

### Real-time Username Check
- Kiểm tra username có sẵn khi user blur khỏi textbox
- Hiển thị "Tên đăng nhập có sẵn" (xanh) hoặc "đã tồn tại" (đỏ)

### Real-time Email Check
- Kiểm tra email có sẵn khi user blur khỏi textbox
- Hiển thị "Email có sẵn" (xanh) hoặc "đã tồn tại" (đỏ)

### Password Strength Indicator
- Thanh progress màu sắc:
  - Đỏ: Yếu (< 25%)
  - Vàng: Trung bình (25-50%)
  - Xanh dương: Khá (50-75%)
  - Xanh lá: Mạnh (> 75%)

## Cách sử dụng

### Đăng ký tài khoản mới
1. Truy cập `Registration.aspx`
2. Điền thông tin với validation real-time
3. Mật khẩu sẽ được tự động hash
4. Redirect đến trang đăng nhập sau khi thành công

### Đăng nhập
1. Truy cập `Login.aspx`
2. Nhập username/password
3. Check "Ghi nhớ đăng nhập" nếu muốn
4. 5 lần thất bại sẽ bị khóa 30 phút

### Quên mật khẩu
1. Click "Quên mật khẩu?" ở trang đăng nhập
2. Nhập email đã đăng ký
3. Nhận mật khẩu tạm thời (hiển thị trên screen)
4. Đăng nhập và đổi mật khẩu ngay

### Quản lý tài khoản
1. Đăng nhập thành công
2. Click vào tên user ở navigation bar
3. Chọn "Thông tin tài khoản"
4. Chỉnh sửa thông tin hoặc đổi mật khẩu

## Tích hợp với giỏ hàng

Để kiểm tra user đã đăng nhập trong các trang khác:
```csharp
if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
{
    Response.Redirect("Login.aspx?ReturnUrl=" + Request.Url.AbsolutePath);
}
```

## Lưu ý bảo mật

1. **Production**: Cần implement email service để gửi mật khẩu
2. **HTTPS**: Bắt buộc sử dụng SSL/TLS
3. **Rate Limiting**: Cân nhắc thêm rate limiting cho API calls
4. **Logging**: Monitor login attempts cho suspicious activity
5. **Password Policy**: Enforce minimum password complexity

## Troubleshooting

### AJAX không hoạt động
- Kiểm tra ScriptManager đã được thêm vào page
- Đảm bảo ValidationService.asmx accessible

### Password hash không match
- Check PasswordHelper.cs đã được import
- Verify database column size đủ cho hash string

### Account không unlock sau 30 phút
- Kiểm tra LastFailedLogin timestamp
- Verify account lockout logic trong Login.aspx.cs

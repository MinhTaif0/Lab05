# Hướng dẫn cài đặt và sử dụng chức năng Đăng ký/Đăng nhập

## 1. Cài đặt cơ sở dữ liệu

Chạy file SQL sau để tạo bảng KhachHang:
```
WebBanSach/Database/CreateKhachHangTable.sql
```

## 2. Các file đã được tạo

### Trang Đăng ký
- `Registration.aspx` - Form đăng ký thành viên
- `Registration.aspx.cs` - Code-behind xử lý đăng ký
- `Registration.aspx.designer.cs` - File designer

### Trang Đăng nhập
- `Login.aspx` - Form đăng nhập
- `Login.aspx.cs` - Code-behind xử lý đăng nhập
- `Login.aspx.designer.cs` - File designer

### Trang Đăng xuất
- `Logout.aspx` - Trang đăng xuất
- `Logout.aspx.cs` - Code-behind xử lý đăng xuất
- `Logout.aspx.designer.cs` - File designer

### Navigation
- `Customer.Master` - Đã cập nhật để hiển thị menu đăng nhập/đăng ký hoặc thông tin user

## 3. Cấu trúc bảng KhachHang

```sql
CREATE TABLE [dbo].[KhachHang](
	[MaKH] [int] IDENTITY(1,1) NOT NULL,
	[HoTen] [nvarchar](100) NOT NULL,
	[TenDangNhap] [nvarchar](50) NOT NULL,
	[MatKhau] [nvarchar](100) NOT NULL,
	[NgaySinh] [date] NULL,
	[Email] [nvarchar](100) NOT NULL,
	[DiaChi] [nvarchar](200) NULL,
	[DienThoai] [nvarchar](20) NULL,
	[NgayDangKy] [datetime] DEFAULT GETDATE() NOT NULL,
	[TrangThai] [bit] DEFAULT 1 NOT NULL,
 CONSTRAINT [PK_KhachHang] PRIMARY KEY CLUSTERED ([MaKH] ASC),
 CONSTRAINT [UK_KhachHang_TenDangNhap] UNIQUE NONCLUSTERED ([TenDangNhap] ASC),
 CONSTRAINT [UK_KhachHang_Email] UNIQUE NONCLUSTERED ([Email] ASC)
)
```

## 4. Session Management

Khi user đăng nhập thành công, các session sau được lưu:
- `Session["MaKH"]` - Mã khách hàng
- `Session["HoTen"]` - Họ tên khách hàng
- `Session["TenDangNhap"]` - Tên đăng nhập
- `Session["Email"]` - Email
- `Session["DiaChi"]` - Địa chỉ
- `Session["DienThoai"]` - Điện thoại
- `Session["IsLoggedIn"]` - Trạng thái đăng nhập (true/false)

## 5. Tài khoản mẫu

Sau khi chạy SQL, sẽ có 2 tài khoản mẫu:
- Username: `admin`, Password: `admin123`
- Username: `customer1`, Password: `123456`

## 6. Lưu ý bảo mật

- Trong môi trường production, nên hash mật khẩu trước khi lưu vào database
- Cân nhắc sử dụng Forms Authentication của ASP.NET
- Thêm các biện pháp bảo mật như CAPTCHA cho form đăng ký

## 7. Cách sử dụng

1. Truy cập `Registration.aspx` để đăng ký tài khoản mới
2. Truy cập `Login.aspx` để đăng nhập
3. Sau khi đăng nhập, navigation bar sẽ hiển thị tên user và menu dropdown
4. Click "Đăng xuất" để thoát khỏi hệ thống

## 8. Tích hợp với giỏ hàng

Để tích hợp với giỏ hàng, cần kiểm tra session `Session["MaKH"]` để biết user đã đăng nhập hay chưa trước khi cho phép đặt hàng.

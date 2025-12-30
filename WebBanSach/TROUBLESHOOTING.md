# Hướng dẫn khắc phục lỗi

## Lỗi đã sửa: ContentPlaceHolder 'Noidung' not found

### Nguyên nhân:
- Master page Customer.Master đã được cập nhật để sử dụng `ContentPlaceHolder1`
- Nhưng các trang con vẫn tham chiếu đến `ContentPlaceHolderID="Noidung"`

### Giải pháp đã áp dụng:
✅ Đã cập nhật tất cả các trang .aspx để sử dụng `ContentPlaceHolderID="ContentPlaceHolder1"`

## Các bước để chạy dự án:

### 1. Chuẩn bị Database
```sql
-- Bước 1: Tạo database
CREATE DATABASE BookStoreDB;
GO

-- Bước 2: Chạy script tạo bảng cơ bản
-- Chạy file: Database/CreateBasicTables.sql

-- Bước 3: Chạy script tạo bảng khách hàng
-- Chạy file: Database/CreateKhachHangTable.sql

-- Bước 4: Chạy script tạo bảng đăng nhập
-- Chạy file: Database/LoginAttempts.sql

-- Bước 5: Chạy script tạo bảng giỏ hàng và đơn hàng
-- Chạy file: Database/CreateCartAndOrderTables.sql
```

### 2. Cấu hình Connection String
Kiểm tra file `Web.config`:
```xml
<connectionStrings>
    <add name="BookStoreDBConStr" 
         connectionString="Data Source=(local);Initial Catalog=BookStoreDB;User ID=sa;Password=sa"
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

### 3. Test hệ thống
1. Truy cập `Test.aspx` để kiểm tra hệ thống hoạt động
2. Nếu thành công, truy cập `Default.aspx`

### 4. Các trang chính:
- `Default.aspx` - Trang chủ
- `Product.aspx` - Danh mục sách
- `Detail.aspx?masach=1` - Chi tiết sách
- `Login.aspx` - Đăng nhập
- `Registration.aspx` - Đăng ký
- `Cart.aspx` - Giỏ hàng
- `Checkout.aspx` - Đặt hàng
- `OrderHistory.aspx` - Lịch sử đơn hàng

## Lỗi có thể gặp và cách khắc phục:

### Lỗi 1: Database connection failed
**Nguyên nhân:** Connection string không đúng
**Giải pháp:** 
- Kiểm tra SQL Server đã chạy chưa
- Cập nhật connection string trong Web.config
- Đảm bảo database BookStoreDB đã được tạo

### Lỗi 2: Table 'Sach' doesn't exist
**Nguyên nhân:** Chưa chạy script tạo bảng
**Giải pháp:** Chạy file `Database/CreateBasicTables.sql`

### Lỗi 3: Table 'KhachHang' doesn't exist
**Nguyên nhân:** Chưa chạy script tạo bảng khách hàng
**Giải pháp:** Chạy file `Database/CreateKhachHangTable.sql`

### Lỗi 4: Foreign key constraint failed
**Nguyên nhân:** Thứ tự tạo bảng không đúng
**Giải pháp:** Chạy các script theo thứ tự:
1. CreateBasicTables.sql
2. CreateKhachHangTable.sql
3. LoginAttempts.sql
4. CreateCartAndOrderTables.sql

### Lỗi 5: ValidationService.asmx not found
**Nguyên nhân:** File ValidationService.asmx bị lỗi
**Giải pháp:** Kiểm tra file ValidationService.asmx có tồn tại và cú pháp đúng

### Lỗi 6: Session timeout
**Nguyên nhân:** Session hết hạn
**Giải pháp:** Thêm vào Web.config:
```xml
<system.web>
    <sessionState timeout="60" />
</system.web>
```

## Debug Tips:

### 1. Kiểm tra Session
Truy cập `Test.aspx` để xem thông tin session hiện tại

### 2. Kiểm tra Database
```sql
-- Kiểm tra các bảng đã tạo
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE'

-- Kiểm tra dữ liệu mẫu
SELECT * FROM Sach
SELECT * FROM KhachHang
SELECT * FROM DonHang
```

### 3. Kiểm tra Log
- Mở Developer Tools (F12) trong browser
- Xem Console tab để kiểm tra lỗi JavaScript
- Xem Network tab để kiểm tra request/response

### 4. Test từng chức năng:
1. ✅ Đăng ký tài khoản mới
2. ✅ Đăng nhập
3. ✅ Xem danh sách sách
4. ✅ Xem chi tiết sách
5. ✅ Thêm vào giỏ hàng
6. ✅ Đặt hàng
7. ✅ Xem lịch sử đơn hàng

## Liên hệ hỗ trợ:
Nếu vẫn gặp lỗi, vui lòng cung cấp:
1. Screenshot lỗi
2. Thông tin SQL Server version
3. Thông tin Visual Studio version
4. Log chi tiết từ browser console
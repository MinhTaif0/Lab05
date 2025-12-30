# Hướng dẫn Chức năng Giỏ hàng và Đặt hàng

## Tổng quan các chức năng đã thêm

### 1. **Hệ thống Giỏ hàng**
- **Trang giỏ hàng** (`Cart.aspx`): Hiển thị danh sách sản phẩm trong giỏ
- **Cập nhật số lượng**: Thay đổi số lượng sản phẩm trực tiếp
- **Xóa sản phẩm**: Xóa từng sản phẩm hoặc xóa toàn bộ giỏ hàng
- **Tính tổng tiền**: Tự động tính tổng tiền và hiển thị

### 2. **Chức năng Đặt hàng**
- **Trang đặt hàng** (`Checkout.aspx`): Form nhập thông tin giao hàng
- **Xác nhận đơn hàng** (`OrderConfirmation.aspx`): Hiển thị thông tin đơn hàng đã đặt
- **Lịch sử đơn hàng** (`OrderHistory.aspx`): Xem lại các đơn hàng đã đặt

### 3. **Cải tiến trang Chi tiết sản phẩm**
- **Thêm vào giỏ hàng**: Nút thêm sản phẩm vào giỏ
- **Mua ngay**: Thêm vào giỏ và chuyển đến trang thanh toán
- **Kiểm tra tồn kho**: Không cho phép thêm quá số lượng tồn kho

### 4. **Cập nhật Navigation**
- **Icon giỏ hàng**: Hiển thị số lượng sản phẩm trong giỏ
- **Menu người dùng**: Dropdown với các tùy chọn tài khoản
- **Liên kết nhanh**: Truy cập nhanh đến giỏ hàng và lịch sử đơn hàng

## Cấu trúc Database

### Bảng mới được tạo:

#### **DonHang** (Đơn hàng)
```sql
- MaDonHang (int, PK, Identity): Mã đơn hàng
- MaKH (int, FK): Mã khách hàng
- NgayDat (datetime): Ngày đặt hàng
- TongTien (decimal): Tổng tiền đơn hàng
- TrangThai (nvarchar): Trạng thái đơn hàng
- HoTenNguoiNhan (nvarchar): Tên người nhận
- DiaChiGiaoHang (nvarchar): Địa chỉ giao hàng
- DienThoaiNguoiNhan (nvarchar): Số điện thoại người nhận
- GhiChu (nvarchar): Ghi chú đơn hàng
- NgayGiao (datetime): Ngày giao hàng
- NgayCapNhat (datetime): Ngày cập nhật cuối
```

#### **ChiTietDonHang** (Chi tiết đơn hàng)
```sql
- MaChiTiet (int, PK, Identity): Mã chi tiết
- MaDonHang (int, FK): Mã đơn hàng
- MaSach (int, FK): Mã sách
- SoLuong (int): Số lượng
- DonGia (decimal): Đơn giá
- ThanhTien (decimal): Thành tiền
```

## Quy trình sử dụng

### **1. Thêm sản phẩm vào giỏ hàng**
1. Truy cập trang chi tiết sản phẩm (`Detail.aspx?masach=X`)
2. Chọn số lượng muốn mua
3. Click "Thêm vào giỏ hàng" hoặc "Mua ngay"
4. Hệ thống kiểm tra đăng nhập và tồn kho
5. Sản phẩm được thêm vào Session["Cart"]

### **2. Quản lý giỏ hàng**
1. Click icon giỏ hàng trên navigation
2. Xem danh sách sản phẩm đã thêm
3. Cập nhật số lượng hoặc xóa sản phẩm
4. Xem tổng tiền và click "Đặt hàng"

### **3. Đặt hàng**
1. Từ giỏ hàng, click "Đặt hàng"
2. Điền thông tin giao hàng (tự động điền từ profile)
3. Xem lại đơn hàng và click "Đặt hàng"
4. Hệ thống tạo đơn hàng và cập nhật tồn kho
5. Chuyển đến trang xác nhận đơn hàng

### **4. Theo dõi đơn hàng**
1. Từ menu người dùng, chọn "Lịch sử đơn hàng"
2. Xem danh sách các đơn hàng đã đặt
3. Click "Xem chi tiết" để xem thông tin đầy đủ

## Tính năng bảo mật

### **Kiểm tra đăng nhập**
- Tất cả chức năng giỏ hàng yêu cầu đăng nhập
- Tự động redirect đến trang login nếu chưa đăng nhập
- Lưu URL để redirect về sau khi đăng nhập

### **Kiểm tra tồn kho**
- Không cho phép thêm vào giỏ nếu hết hàng
- Kiểm tra số lượng khi cập nhật giỏ hàng
- Cập nhật tồn kho khi đặt hàng thành công

### **Bảo vệ dữ liệu**
- Sử dụng SQL Parameters để tránh SQL Injection
- Validation dữ liệu đầu vào
- Transaction để đảm bảo tính toàn vẹn dữ liệu

## Cách chạy và test

### **1. Chuẩn bị Database**
```sql
-- Chạy script tạo bảng
EXEC sp_executesql N'[Nội dung file CreateCartAndOrderTables.sql]'
```

### **2. Test các chức năng**
1. **Đăng ký/Đăng nhập**: Tạo tài khoản mới hoặc đăng nhập
2. **Thêm vào giỏ**: Thêm vài sản phẩm vào giỏ hàng
3. **Quản lý giỏ**: Cập nhật số lượng, xóa sản phẩm
4. **Đặt hàng**: Hoàn tất quy trình đặt hàng
5. **Xem lịch sử**: Kiểm tra đơn hàng đã đặt

### **3. Kiểm tra responsive**
- Test trên các kích thước màn hình khác nhau
- Kiểm tra giao diện mobile
- Đảm bảo các nút và form hoạt động tốt

## Lưu ý kỹ thuật

### **Session Management**
- Giỏ hàng được lưu trong `Session["Cart"]` dưới dạng DataTable
- Session timeout mặc định 20 phút
- Có thể cấu hình trong Web.config nếu cần

### **Performance**
- Sử dụng index trên các cột thường query
- Pagination cho lịch sử đơn hàng (có thể mở rộng)
- Optimize query với JOIN thay vì multiple queries

### **Mở rộng tương lai**
- Thêm chức năng wishlist
- Tích hợp payment gateway
- Email notification
- Admin panel quản lý đơn hàng
- Báo cáo doanh thu

## Troubleshooting

### **Lỗi thường gặp**
1. **Session timeout**: Giỏ hàng bị mất → Tăng session timeout
2. **Database connection**: Kiểm tra connection string
3. **Permission**: Đảm bảo user có quyền truy cập database
4. **Image not found**: Kiểm tra đường dẫn ảnh sách

### **Debug tips**
- Sử dụng browser developer tools
- Kiểm tra Application Logs
- Test từng chức năng riêng biệt
- Verify database data sau mỗi operation
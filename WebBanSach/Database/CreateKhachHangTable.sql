-- Create KhachHang table for customer registration
USE BookStoreDB;
GO

-- Drop table if exists
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[KhachHang]') AND type in (N'U'))
DROP TABLE [dbo].[KhachHang]
GO

-- Create KhachHang table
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
GO

-- Add sample data
INSERT INTO [dbo].[KhachHang] ([HoTen], [TenDangNhap], [MatKhau], [NgaySinh], [Email], [DiaChi], [DienThoai])
VALUES 
(N'Nguyễn Văn A', 'admin', 'admin123', '1990-01-15', 'admin@email.com', N'Hà Nội', '0901234567'),
(N'Tran Thị B', 'customer1', '123456', '1992-05-20', 'customer1@email.com', N'Hồ Chí Minh', '0912345678')
GO

PRINT 'KhachHang table created successfully'

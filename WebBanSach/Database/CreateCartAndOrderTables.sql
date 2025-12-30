-- Create tables for Cart and Order management
USE BookStoreDB;
GO

-- Drop tables in correct order (child first, then parent)
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ChiTietDonHang]') AND type in (N'U'))
DROP TABLE [dbo].[ChiTietDonHang]
GO

IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DonHang]') AND type in (N'U'))
DROP TABLE [dbo].[DonHang]
GO

CREATE TABLE [dbo].[DonHang](
	[MaDonHang] [int] IDENTITY(1,1) NOT NULL,
	[MaKH] [int] NOT NULL,
	[NgayDat] [datetime] DEFAULT GETDATE() NOT NULL,
	[TongTien] [decimal](18,2) NOT NULL,
	[TrangThai] [nvarchar](50) DEFAULT N'Chờ xử lý' NOT NULL,
	[HoTenNguoiNhan] [nvarchar](100) NOT NULL,
	[DiaChiGiaoHang] [nvarchar](200) NOT NULL,
	[DienThoaiNguoiNhan] [nvarchar](20) NOT NULL,
	[GhiChu] [nvarchar](500) NULL,
	[NgayGiao] [datetime] NULL,
	[NgayCapNhat] [datetime] DEFAULT GETDATE() NOT NULL,
 CONSTRAINT [PK_DonHang] PRIMARY KEY CLUSTERED ([MaDonHang] ASC),
 CONSTRAINT [FK_DonHang_KhachHang] FOREIGN KEY([MaKH]) REFERENCES [dbo].[KhachHang] ([MaKH])
)
GO

-- Create ChiTietDonHang table
CREATE TABLE [dbo].[ChiTietDonHang](
	[MaChiTiet] [int] IDENTITY(1,1) NOT NULL,
	[MaDonHang] [int] NOT NULL,
	[MaSach] [int] NOT NULL,
	[SoLuong] [int] NOT NULL,
	[DonGia] [decimal](18,2) NOT NULL,
	[ThanhTien] [decimal](18,2) NOT NULL,
 CONSTRAINT [PK_ChiTietDonHang] PRIMARY KEY CLUSTERED ([MaChiTiet] ASC),
 CONSTRAINT [FK_ChiTietDonHang_DonHang] FOREIGN KEY([MaDonHang]) REFERENCES [dbo].[DonHang] ([MaDonHang]),
 CONSTRAINT [FK_ChiTietDonHang_Sach] FOREIGN KEY([MaSach]) REFERENCES [dbo].[Sach] ([MaSach])
)
GO

-- Create indexes for better performance
CREATE INDEX [IX_DonHang_MaKH] ON [dbo].[DonHang] ([MaKH]);
GO

CREATE INDEX [IX_DonHang_NgayDat] ON [dbo].[DonHang] ([NgayDat]);
GO

CREATE INDEX [IX_ChiTietDonHang_MaDonHang] ON [dbo].[ChiTietDonHang] ([MaDonHang]);
GO

CREATE INDEX [IX_ChiTietDonHang_MaSach] ON [dbo].[ChiTietDonHang] ([MaSach]);
GO

PRINT 'Cart and Order tables created successfully'
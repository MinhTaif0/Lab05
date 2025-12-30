-- Create basic tables for BookStore database
USE BookStoreDB;
GO

-- Create ChuDe table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ChuDe]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[ChuDe](
        [MaCD] [int] IDENTITY(1,1) NOT NULL,
        [TenChude] [nvarchar](100) NOT NULL,
        [MoTa] [nvarchar](500) NULL,
     CONSTRAINT [PK_ChuDe] PRIMARY KEY CLUSTERED ([MaCD] ASC)
    )
    
    -- Insert sample data
    INSERT INTO [dbo].[ChuDe] ([TenChude], [MoTa]) VALUES 
    (N'Văn học', N'Sách văn học trong và ngoài nước'),
    (N'Khoa học', N'Sách khoa học và công nghệ'),
    (N'Kinh tế', N'Sách về kinh tế và quản lý'),
    (N'Thiếu nhi', N'Sách dành cho trẻ em'),
    (N'Kỹ thuật', N'Sách kỹ thuật và công nghệ thông tin')
END
GO

-- Create TacGia table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[TacGia]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[TacGia](
        [MaTacGia] [int] IDENTITY(1,1) NOT NULL,
        [TenTacGia] [nvarchar](100) NOT NULL,
        [GioiThieu] [nvarchar](1000) NULL,
     CONSTRAINT [PK_TacGia] PRIMARY KEY CLUSTERED ([MaTacGia] ASC)
    )
    
    -- Insert sample data
    INSERT INTO [dbo].[TacGia] ([TenTacGia], [GioiThieu]) VALUES 
    (N'Nguyễn Nhật Ánh', N'Nhà văn nổi tiếng Việt Nam'),
    (N'Tô Hoài', N'Nhà văn thiếu nhi'),
    (N'Dale Carnegie', N'Tác giả người Mỹ'),
    (N'Robert Kiyosaki', N'Tác giả sách kinh tế'),
    (N'Không rõ', N'Tác giả không xác định')
END
GO

-- Create NhaXuatBan table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[NhaXuatBan]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[NhaXuatBan](
        [MaNXB] [int] IDENTITY(1,1) NOT NULL,
        [TenNXB] [nvarchar](100) NOT NULL,
        [DiaChi] [nvarchar](200) NULL,
        [DienThoai] [nvarchar](20) NULL,
     CONSTRAINT [PK_NhaXuatBan] PRIMARY KEY CLUSTERED ([MaNXB] ASC)
    )
    
    -- Insert sample data
    INSERT INTO [dbo].[NhaXuatBan] ([TenNXB], [DiaChi], [DienThoai]) VALUES 
    (N'NXB Trẻ', N'Hà Nội', '024-1234567'),
    (N'NXB Kim Đồng', N'Hà Nội', '024-2345678'),
    (N'NXB Văn học', N'Hà Nội', '024-3456789'),
    (N'NXB Lao động', N'Hà Nội', '024-4567890'),
    (N'NXB Thông tin và Truyền thông', N'Hà Nội', '024-5678901')
END
GO

-- Create TheLoai table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[TheLoai]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[TheLoai](
        [MaTheLoai] [int] IDENTITY(1,1) NOT NULL,
        [TenTheLoai] [nvarchar](100) NOT NULL,
        [MoTa] [nvarchar](500) NULL,
     CONSTRAINT [PK_TheLoai] PRIMARY KEY CLUSTERED ([MaTheLoai] ASC)
    )
    
    -- Insert sample data
    INSERT INTO [dbo].[TheLoai] ([TenTheLoai], [MoTa]) VALUES 
    (N'Tiểu thuyết', N'Sách tiểu thuyết'),
    (N'Truyện ngắn', N'Tuyển tập truyện ngắn'),
    (N'Kỹ năng sống', N'Sách phát triển bản thân'),
    (N'Kinh doanh', N'Sách về kinh doanh'),
    (N'Công nghệ', N'Sách về công nghệ thông tin')
END
GO

-- Create Sach table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Sach]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Sach](
        [MaSach] [int] IDENTITY(1,1) NOT NULL,
        [TenSach] [nvarchar](200) NOT NULL,
        [DonGia] [decimal](18,2) NOT NULL,
        [AnhBia] [nvarchar](100) NULL,
        [MoTa] [nvarchar](2000) NULL,
        [SoLuongTon] [int] DEFAULT 0 NOT NULL,
        [NamXB] [int] NULL,
        [SoTrang] [int] NULL,
        [MaTacGia] [int] NULL,
        [MaNXB] [int] NULL,
        [MaTheLoai] [int] NULL,
        [MaCD] [int] NULL,
        [NgayTao] [datetime] DEFAULT GETDATE() NOT NULL,
        [TrangThai] [bit] DEFAULT 1 NOT NULL,
     CONSTRAINT [PK_Sach] PRIMARY KEY CLUSTERED ([MaSach] ASC),
     CONSTRAINT [FK_Sach_TacGia] FOREIGN KEY([MaTacGia]) REFERENCES [dbo].[TacGia] ([MaTacGia]),
     CONSTRAINT [FK_Sach_NhaXuatBan] FOREIGN KEY([MaNXB]) REFERENCES [dbo].[NhaXuatBan] ([MaNXB]),
     CONSTRAINT [FK_Sach_TheLoai] FOREIGN KEY([MaTheLoai]) REFERENCES [dbo].[TheLoai] ([MaTheLoai]),
     CONSTRAINT [FK_Sach_ChuDe] FOREIGN KEY([MaCD]) REFERENCES [dbo].[ChuDe] ([MaCD])
    )
    
    -- Insert sample data
    INSERT INTO [dbo].[Sach] ([TenSach], [DonGia], [AnhBia], [MoTa], [SoLuongTon], [NamXB], [SoTrang], [MaTacGia], [MaNXB], [MaTheLoai], [MaCD]) VALUES 
    (N'Tôi thấy hoa vàng trên cỏ xanh', 120000, 'toithayhoavang.jpg', N'Tiểu thuyết nổi tiếng của Nguyễn Nhật Ánh', 50, 2010, 320, 1, 1, 1, 1),
    (N'Dế Mèn phiêu lưu ký', 85000, 'demen.jpg', N'Truyện thiếu nhi kinh điển của Tô Hoài', 30, 2005, 280, 2, 2, 1, 4),
    (N'Đắc nhân tâm', 150000, 'dacnhantam.jpg', N'Sách kỹ năng sống nổi tiếng', 100, 2018, 350, 3, 3, 3, 1),
    (N'Cha giàu cha nghèo', 180000, 'chagiauchang.jpg', N'Sách về tư duy tài chính', 75, 2019, 400, 4, 4, 4, 3),
    (N'Lập trình C#', 250000, 'laptrinh.jpg', N'Sách học lập trình C# cơ bản', 25, 2020, 500, 5, 5, 5, 2)
END
GO

-- Create indexes for better performance
CREATE INDEX [IX_Sach_MaCD] ON [dbo].[Sach] ([MaCD]);
GO

CREATE INDEX [IX_Sach_MaTacGia] ON [dbo].[Sach] ([MaTacGia]);
GO

CREATE INDEX [IX_Sach_MaNXB] ON [dbo].[Sach] ([MaNXB]);
GO

CREATE INDEX [IX_Sach_MaTheLoai] ON [dbo].[Sach] ([MaTheLoai]);
GO

PRINT 'Basic tables created successfully'
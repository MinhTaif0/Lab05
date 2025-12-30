<%@ Page Title="Chi tiết sách" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Detail.aspx.cs" Inherits="WebBanSach.Detail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .book-detail-container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .book-image {
            text-align: center;
            padding: 15px;
        }
        .book-image img {
            max-width: 280px;
            height: 380px;
            object-fit: cover;
            border: 2px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        .book-info h2 {
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 24px;
            font-weight: bold;
        }
        .book-info .price {
            font-size: 22px;
            color: #e74c3c;
            font-weight: bold;
            margin: 15px 0;
            padding: 10px;
            background: #fff5f5;
            border-radius: 5px;
            border-left: 4px solid #e74c3c;
        }
        .book-info .description {
            margin: 20px 0;
            line-height: 1.6;
            color: #555;
            text-align: justify;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 5px;
        }
        .book-info .info-grid {
            display: grid;
            grid-template-columns: 120px 1fr;
            gap: 10px;
            margin: 15px 0;
        }
        .book-info .info-label {
            font-weight: bold;
            color: #2c3e50;
            padding: 8px 0;
        }
        .book-info .info-value {
            font-weight: normal;
            color: #555;
            padding: 8px 0;
        }
        .quantity-selector {
            margin: 25px 0;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 5px;
        }
        .quantity-selector .form-control {
            width: 80px;
            display: inline-block;
            margin: 0 10px;
            text-align: center;
        }
        .btn-action {
            padding: 12px 25px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 5px;
            margin: 5px;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-add-cart {
            background-color: #27ae60;
            color: white;
        }
        .btn-add-cart:hover {
            background-color: #229954;
            transform: translateY(-2px);
        }
        .btn-buy-now {
            background-color: #3498db;
            color: white;
        }
        .btn-buy-now:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
        }
        .related-books {
            margin-top: 40px;
            padding-top: 20px;
            border-top: 2px solid #ecf0f1;
        }
        .related-books h3 {
            color: #2c3e50;
            margin-bottom: 25px;
            font-size: 20px;
            font-weight: bold;
        }
        .book-card {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 15px;
            text-align: center;
            margin-bottom: 20px;
            transition: all 0.3s;
            background: white;
        }
        .book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .book-card img {
            max-width: 140px;
            height: 190px;
            object-fit: cover;
            margin-bottom: 12px;
            border-radius: 5px;
        }
        .book-card .title {
            font-weight: bold;
            margin: 10px 0;
            height: 40px;
            overflow: hidden;
            font-size: 14px;
            color: #2c3e50;
        }
        .book-card .price {
            color: #e74c3c;
            font-weight: bold;
            font-size: 16px;
        }
        .error-message {
            color: #e74c3c;
            text-align: center;
            padding: 30px;
            font-size: 18px;
            background: #fdf2f2;
            border-radius: 8px;
            border: 1px solid #f5c6cb;
        }
        .out-of-stock {
            color: #7f8c8d;
            background: #ecf0f1;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="book-detail-container">
        <asp:Label ID="lblError" runat="server" CssClass="error-message" Visible="false"></asp:Label>
        
        <asp:Panel ID="pnlBookDetail" runat="server">
            <div class="row">
                <div class="col-md-4">
                    <div class="book-image">
                        <asp:Image ID="imgBookCover" runat="server" CssClass="img-fluid" />
                    </div>
                </div>
                <div class="col-md-8">
                    <div class="book-info">
                        <h2><asp:Label ID="lblBookTitle" runat="server"></asp:Label></h2>
                        
                        <div class="price">
                            Giá bán: <asp:Label ID="lblPrice" runat="server"></asp:Label>
                            <asp:Label ID="lblOldPrice" runat="server" CssClass="old-price" Visible="false"></asp:Label>
                        </div>
                        
                        <div class="description">
                            <h4>Mô tả sản phẩm:</h4>
                            <asp:Label ID="lblDescription" runat="server"></asp:Label>
                        </div>
                        
                        <div class="info-grid">
                            <div class="info-label">Tác giả:</div>
                            <div class="info-value"><asp:Label ID="lblAuthor" runat="server"></asp:Label></div>
                            
                            <div class="info-label">Nhà xuất bản:</div>
                            <div class="info-value"><asp:Label ID="lblPublisher" runat="server"></asp:Label></div>
                            
                            <div class="info-label">Năm xuất bản:</div>
                            <div class="info-value"><asp:Label ID="lblYear" runat="server"></asp:Label></div>
                            
                            <div class="info-label">Số trang:</div>
                            <div class="info-value"><asp:Label ID="lblPages" runat="server"></asp:Label></div>
                            
                            <div class="info-label">Thể loại:</div>
                            <div class="info-value"><asp:Label ID="lblCategory" runat="server"></asp:Label></div>
                            
                            <div class="info-label">Tồn kho:</div>
                            <div class="info-value"><asp:Label ID="lblStock" runat="server"></asp:Label></div>
                        </div>
                        
                        <div class="quantity-selector">
                            <label for="txtQuantity">Số lượng:</label>
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" Text="1" TextMode="Number" min="1"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" 
                                ControlToValidate="txtQuantity" 
                                ErrorMessage="Vui lòng nhập số lượng" 
                                CssClass="error-message" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvQuantity" runat="server"
                                ControlToValidate="txtQuantity"
                                MinimumValue="1"
                                MaximumValue="999"
                                Type="Integer"
                                ErrorMessage="Số lượng từ 1-999"
                                CssClass="error-message"
                                Display="Dynamic"></asp:RangeValidator>
                        </div>
                        
                        <div class="action-buttons">
                            <asp:Button ID="btnAddToCart" runat="server" Text="Thêm vào giỏ hàng" CssClass="btn-action btn-add-cart" OnClick="btnAddToCart_Click" />
                            <asp:Button ID="btnBuyNow" runat="server" Text="Mua ngay" CssClass="btn-action btn-buy-now" OnClick="btnBuyNow_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </asp:Panel>
        
        <div class="related-books">
            <h3>Sách liên quan</h3>
            <div class="row">
                <asp:Repeater ID="rptRelatedBooks" runat="server">
                    <ItemTemplate>
                        <div class="col-md-3 col-sm-6">
                            <div class="book-card">
                                <a href='Detail.aspx?masach=<%# Eval("MaSach") %>'>
                                    <img src='Bia_sach/<%# Eval("AnhBia") %>' alt='<%# Eval("TenSach") %>' />
                                    <div class="title"><%# Eval("TenSach") %></div>
                                    <div class="price"><%# String.Format("{0:N0} VNĐ", Eval("DonGia")) %></div>
                                </a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>

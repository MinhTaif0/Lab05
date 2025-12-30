<%@ Page Title="Test Page" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Test.aspx.cs" Inherits="WebBanSach.Test" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h2>Test Page</h2>
        <p>Nếu bạn thấy trang này, nghĩa là hệ thống đã hoạt động bình thường.</p>
        
        <div class="alert alert-info">
            <h4>Thông tin Session:</h4>
            <p>Trạng thái đăng nhập: <asp:Label ID="lblLoginStatus" runat="server"></asp:Label></p>
            <p>Tên người dùng: <asp:Label ID="lblUserName" runat="server"></asp:Label></p>
            <p>Số sản phẩm trong giỏ: <asp:Label ID="lblCartCount" runat="server"></asp:Label></p>
        </div>
        
        <div class="alert alert-success">
            <h4>Các trang có thể truy cập:</h4>
            <ul>
                <li><a href="Default.aspx">Trang chủ</a></li>
                <li><a href="Product.aspx">Danh mục sách</a></li>
                <li><a href="Login.aspx">Đăng nhập</a></li>
                <li><a href="Registration.aspx">Đăng ký</a></li>
                <li><a href="Cart.aspx">Giỏ hàng</a></li>
            </ul>
        </div>
    </div>
</asp:Content>
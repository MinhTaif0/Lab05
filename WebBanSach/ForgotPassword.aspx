<%@ Page Title="Quên mật khẩu" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="WebBanSach.ForgotPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .forgot-password-form {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: #f8f9fa;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .forgot-password-form h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            font-weight: bold;
            color: #333;
            display: block;
            margin-bottom: 5px;
        }
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }
        .btn-submit {
            width: 100%;
            background-color: #28a745;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }
        .btn-submit:hover {
            background-color: #218838;
        }
        .error-message {
            color: #dc3545;
            font-size: 14px;
            text-align: center;
            margin-bottom: 15px;
        }
        .success-message {
            color: #28a745;
            font-size: 14px;
            text-align: center;
            margin-bottom: 15px;
        }
        .back-link {
            text-align: center;
            margin-top: 20px;
        }
        .back-link a {
            color: #007bff;
            text-decoration: none;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="forgot-password-form">
        <h2>Quên mật khẩu</h2>
        <p class="text-center text-muted mb-4">Nhập email của bạn để nhận hướng dẫn đặt lại mật khẩu</p>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block"></asp:Label>
        
        <div class="form-group">
            <label for="txtEmail">Email đăng ký *</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Nhập email của bạn"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                ControlToValidate="txtEmail" 
                ErrorMessage="Vui lòng nhập email" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Email không hợp lệ"
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                CssClass="error-message"
                Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Gửi yêu cầu" CssClass="btn-submit" OnClick="btnSubmit_Click" />

        <div class="back-link">
            <a href="Login.aspx">Quay lại trang đăng nhập</a>
        </div>
    </div>
</asp:Content>

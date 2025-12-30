<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebBanSach.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .login-form {
            max-width: 400px;
            margin: 50px auto;
            padding: 30px;
            background: #f8f9fa;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .login-form h2 {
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
        .btn-login {
            width: 100%;
            background-color: #007bff;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }
        .btn-login:hover {
            background-color: #0056b3;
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
        .register-link {
            text-align: center;
            margin-top: 20px;
        }
        .register-link a {
            color: #007bff;
            text-decoration: none;
        }
        .register-link a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-form">
        <h2>Đăng nhập</h2>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block"></asp:Label>
        
        <div class="form-group">
            <label for="txtTenDangNhap">Tên đăng nhập</label>
            <asp:TextBox ID="txtTenDangNhap" runat="server" CssClass="form-control" placeholder="Nhập tên đăng nhập"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvTenDangNhap" runat="server" 
                ControlToValidate="txtTenDangNhap" 
                ErrorMessage="Vui lòng nhập tên đăng nhập" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label for="txtMatKhau">Mật khẩu</label>
            <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password" placeholder="Nhập mật khẩu"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvMatKhau" runat="server" 
                ControlToValidate="txtMatKhau" 
                ErrorMessage="Vui lòng nhập mật khẩu" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <div class="form-check">
                <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="form-check-input" />
                <label class="form-check-label" for="chkRememberMe">Ghi nhớ đăng nhập</label>
            </div>
        </div>

        <div class="form-group text-right">
            <a href="ForgotPassword.aspx" class="text-primary">Quên mật khẩu?</a>
        </div>

        <asp:Button ID="btnDangNhap" runat="server" Text="Đăng nhập" CssClass="btn-login" OnClick="btnDangNhap_Click" />

        <div class="register-link">
            <p>Nếu chưa có tài khoản thì <a href="Registration.aspx">đăng ký tại đây</a></p>
        </div>
    </div>
</asp:Content>

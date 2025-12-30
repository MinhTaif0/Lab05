<%@ Page Title="Thông tin tài khoản" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="WebBanSach.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            max-width: 800px;
            margin: 30px auto;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .profile-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #dee2e6;
        }
        .profile-section {
            margin-bottom: 30px;
        }
        .profile-section h4 {
            color: #495057;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #007bff;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            font-weight: bold;
            color: #333;
            display: block;
            margin-bottom: 5px;
        }
        .form-control {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            font-size: 14px;
        }
        .form-control[readonly] {
            background-color: #e9ecef;
        }
        .btn-primary {
            background-color: #007bff;
            border-color: #007bff;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn-primary:hover {
            background-color: #0056b3;
        }
        .btn-success {
            background-color: #28a745;
            border-color: #28a745;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn-success:hover {
            background-color: #218838;
        }
        .btn-danger {
            background-color: #dc3545;
            border-color: #dc3545;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn-danger:hover {
            background-color: #c82333;
        }
        .success-message {
            color: #28a745;
            font-size: 14px;
            text-align: center;
            margin-bottom: 15px;
        }
        .error-message {
            color: #dc3545;
            font-size: 14px;
            text-align: center;
            margin-bottom: 15px;
        }
        .change-password-section {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            border: 1px solid #dee2e6;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        <div class="profile-header">
            <h2>Thông tin tài khoản</h2>
            <p class="text-muted">Quản lý thông tin cá nhân và mật khẩu</p>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="d-block"></asp:Label>

        <!-- Profile Information Section -->
        <div class="profile-section">
            <h4>Thông tin cá nhân</h4>
            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label for="txtHoTen">Họ và tên</label>
                        <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label for="txtTenDangNhap">Tên đăng nhập</label>
                        <asp:TextBox ID="txtTenDangNhap" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label for="txtEmail">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label for="txtNgaySinh">Ngày sinh</label>
                        <asp:TextBox ID="txtNgaySinh" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-6">
                    <div class="form-group">
                        <label for="txtDienThoai">Điện thoại</label>
                        <asp:TextBox ID="txtDienThoai" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label for="txtDiaChi">Địa chỉ</label>
                        <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
            </div>
            <div class="text-center">
                <asp:Button ID="btnEditProfile" runat="server" Text="Chỉnh sửa thông tin" CssClass="btn-primary" OnClick="btnEditProfile_Click" />
                <asp:Button ID="btnSaveProfile" runat="server" Text="Lưu thông tin" CssClass="btn-success" OnClick="btnSaveProfile_Click" Visible="false" />
                <asp:Button ID="btnCancelEdit" runat="server" Text="Hủy" CssClass="btn-danger" OnClick="btnCancelEdit_Click" Visible="false" />
            </div>
        </div>

        <!-- Change Password Section -->
        <div class="profile-section">
            <h4>Đổi mật khẩu</h4>
            <div class="change-password-section">
                <div class="row">
                    <div class="col-md-12">
                        <div class="form-group">
                            <label for="txtCurrentPassword">Mật khẩu hiện tại</label>
                            <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCurrentPassword" runat="server" 
                                ControlToValidate="txtCurrentPassword" 
                                ErrorMessage="Vui lòng nhập mật khẩu hiện tại" 
                                CssClass="error-message" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtNewPassword">Mật khẩu mới</label>
                            <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" 
                                ControlToValidate="txtNewPassword" 
                                ErrorMessage="Vui lòng nhập mật khẩu mới" 
                                CssClass="error-message" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revNewPassword" runat="server"
                                ControlToValidate="txtNewPassword"
                                ErrorMessage="Mật khẩu từ 6-20 ký tự"
                                ValidationExpression=".{6,20}"
                                CssClass="error-message"
                                Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="txtConfirmNewPassword">Xác nhận mật khẩu mới</label>
                            <asp:TextBox ID="txtConfirmNewPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvConfirmNewPassword" runat="server" 
                                ControlToValidate="txtConfirmNewPassword" 
                                ErrorMessage="Vui lòng xác nhận mật khẩu mới" 
                                CssClass="error-message" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:CompareValidator ID="cvNewPassword" runat="server"
                                ControlToValidate="txtConfirmNewPassword"
                                ControlToCompare="txtNewPassword"
                                ErrorMessage="Mật khẩu không khớp"
                                CssClass="error-message"
                                Display="Dynamic"></asp:CompareValidator>
                        </div>
                    </div>
                </div>
                <div class="text-center">
                    <asp:Button ID="btnChangePassword" runat="server" Text="Đổi mật khẩu" CssClass="btn-primary" OnClick="btnChangePassword_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>

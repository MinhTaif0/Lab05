<%@ Page Title="Đăng ký thành viên" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="WebBanSach.Registration" %>
<%@ Register Assembly="System.Web.Extensions" Namespace="System.Web.UI" TagPrefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .registration-form {
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            font-weight: bold;
            color: #333;
        }
        .btn-register {
            background-color: #28a745;
            color: white;
            padding: 10px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-register:hover {
            background-color: #218838;
        }
        .error-message {
            color: #dc3545;
            font-size: 14px;
        }
        .success-message {
            color: #28a745;
            font-size: 14px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="registration-form">
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true">
            <Services>
                <asp:ServiceReference Path="ValidationService.asmx" />
            </Services>
        </asp:ScriptManager>
        
        <h2 class="text-center mb-4">Đăng ký thành viên</h2>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-center mb-3"></asp:Label>
        
        <div class="form-group">
            <label for="txtHoTen">Họ và tên *</label>
            <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="Nhập họ và tên"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" 
                ControlToValidate="txtHoTen" 
                ErrorMessage="Vui lòng nhập họ tên" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label for="txtTenDangNhap">Tên đăng nhập *</label>
            <asp:TextBox ID="txtTenDangNhap" runat="server" CssClass="form-control" placeholder="Nhập tên đăng nhập" onblur="validateUsernameAJAX()"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvTenDangNhap" runat="server" 
                ControlToValidate="txtTenDangNhap" 
                ErrorMessage="Vui lòng nhập tên đăng nhập" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revTenDangNhap" runat="server"
                ControlToValidate="txtTenDangNhap"
                ErrorMessage="Tên đăng nhập từ 5-20 ký tự"
                ValidationExpression=".{5,20}"
                CssClass="error-message"
                Display="Dynamic"></asp:RegularExpressionValidator>
            <small id="usernameValidation" class="form-text"></small>
        </div>

        <div class="form-group">
            <label for="txtMatKhau">Mật khẩu *</label>
            <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password" placeholder="Nhập mật khẩu" onkeyup="checkPasswordStrength()"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvMatKhau" runat="server" 
                ControlToValidate="txtMatKhau" 
                ErrorMessage="Vui lòng nhập mật khẩu" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revMatKhau" runat="server"
                ControlToValidate="txtMatKhau"
                ErrorMessage="Mật khẩu từ 6-20 ký tự"
                ValidationExpression=".{6,20}"
                CssClass="error-message"
                Display="Dynamic"></asp:RegularExpressionValidator>
            <div id="passwordStrength" class="mt-2">
                <div class="progress" style="height: 5px;">
                    <div id="strengthBar" class="progress-bar" role="progressbar" style="width: 0%"></div>
                </div>
                <small id="strengthText" class="form-text text-muted"></small>
            </div>
        </div>

        <div class="form-group">
            <label for="txtXacNhanMatKhau">Mật khẩu nhập lại *</label>
            <asp:TextBox ID="txtXacNhanMatKhau" runat="server" CssClass="form-control" TextMode="Password" placeholder="Nhập lại mật khẩu"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvXacNhanMatKhau" runat="server" 
                ControlToValidate="txtXacNhanMatKhau" 
                ErrorMessage="Vui lòng xác nhận mật khẩu" 
                CssClass="error-message" 
                Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:CompareValidator ID="cvMatKhau" runat="server"
                ControlToValidate="txtXacNhanMatKhau"
                ControlToCompare="txtMatKhau"
                ErrorMessage="Mật khẩu không khớp"
                CssClass="error-message"
                Display="Dynamic"></asp:CompareValidator>
        </div>

        <div class="form-group">
            <label for="txtNgaySinh">Ngày sinh</label>
            <asp:TextBox ID="txtNgaySinh" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="txtEmail">Email *</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Nhập email" onblur="validateEmailAJAX()"></asp:TextBox>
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
            <small id="emailValidation" class="form-text"></small>
        </div>

        <div class="form-group">
            <label for="txtDiaChi">Địa chỉ</label>
            <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" placeholder="Nhập địa chỉ" TextMode="MultiLine" Rows="3"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="txtDienThoai">Điện thoại</label>
            <asp:TextBox ID="txtDienThoai" runat="server" CssClass="form-control" placeholder="Nhập số điện thoại"></asp:TextBox>
            <asp:RegularExpressionValidator ID="revDienThoai" runat="server"
                ControlToValidate="txtDienThoai"
                ErrorMessage="Số điện thoại không hợp lệ"
                ValidationExpression="^[0-9]{10,11}$"
                CssClass="error-message"
                Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="text-center">
            <asp:Button ID="btnDangKy" runat="server" Text="Đăng ký" CssClass="btn-register" OnClick="btnDangKy_Click" />
        </div>

        <div class="text-center mt-3">
            <p>Đã có tài khoản? <a href="Login.aspx">Đăng nhập tại đây</a></p>
        </div>
    </div>

    <script>
        function checkPasswordStrength() {
            var password = document.getElementById('<%= txtMatKhau.ClientID %>').value;
            var strengthBar = document.getElementById('strengthBar');
            var strengthText = document.getElementById('strengthText');
            
            var strength = 0;
            
            // Length check
            if (password.length >= 6) strength += 25;
            if (password.length >= 10) strength += 25;
            
            // Contains lowercase
            if (password.match(/[a-z]+/)) strength += 12.5;
            
            // Contains uppercase
            if (password.match(/[A-Z]+/)) strength += 12.5;
            
            // Contains numbers
            if (password.match(/[0-9]+/)) strength += 12.5;
            
            // Contains special characters
            if (password.match(/[$@#&!]+/)) strength += 12.5;
            
            // Update progress bar
            strengthBar.style.width = strength + '%';
            
            // Update color and text
            if (strength < 25) {
                strengthBar.className = 'progress-bar bg-danger';
                strengthText.textContent = 'Yếu';
                strengthText.className = 'form-text text-danger';
            } else if (strength < 50) {
                strengthBar.className = 'progress-bar bg-warning';
                strengthText.textContent = 'Trung bình';
                strengthText.className = 'form-text text-warning';
            } else if (strength < 75) {
                strengthBar.className = 'progress-bar bg-info';
                strengthText.textContent = 'Khá';
                strengthText.className = 'form-text text-info';
            } else {
                strengthBar.className = 'progress-bar bg-success';
                strengthText.textContent = 'Mạnh';
                strengthText.className = 'form-text text-success';
            }
        }
        
        // AJAX validation for username
        function validateUsernameAJAX() {
            var username = document.getElementById('<%= txtTenDangNhap.ClientID %>').value;
            var validationElement = document.getElementById('usernameValidation');
            
            if (username.length < 5) {
                validationElement.textContent = '';
                validationElement.className = 'form-text';
                return;
            }
            
            validationElement.textContent = 'Đang kiểm tra...';
            validationElement.className = 'form-text text-muted';
            
            // Call web service
            WebBanSach.ValidationService.ValidateUsername(username, function(result) {
                if (result) {
                    validationElement.textContent = 'Tên đăng nhập có sẵn';
                    validationElement.className = 'form-text text-success';
                } else {
                    validationElement.textContent = 'Tên đăng nhập đã tồn tại';
                    validationElement.className = 'form-text text-danger';
                }
            }, function(error) {
                validationElement.textContent = 'Lỗi khi kiểm tra tên đăng nhập';
                validationElement.className = 'form-text text-danger';
            });
        }
        
        // AJAX validation for email
        function validateEmailAJAX() {
            var email = document.getElementById('<%= txtEmail.ClientID %>').value;
            var validationElement = document.getElementById('emailValidation');
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            
            if (!emailRegex.test(email)) {
                validationElement.textContent = '';
                validationElement.className = 'form-text';
                return;
            }
            
            validationElement.textContent = 'Đang kiểm tra...';
            validationElement.className = 'form-text text-muted';
            
            // Call web service
            WebBanSach.ValidationService.ValidateEmail(email, function(result) {
                if (result) {
                    validationElement.textContent = 'Email có sẵn';
                    validationElement.className = 'form-text text-success';
                } else {
                    validationElement.textContent = 'Email đã tồn tại';
                    validationElement.className = 'form-text text-danger';
                }
            }, function(error) {
                validationElement.textContent = 'Lỗi khi kiểm tra email';
                validationElement.className = 'form-text text-danger';
            });
        }
    </script>
</asp:Content>

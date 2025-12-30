<%@ Page Title="Đăng xuất" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="WebBanSach.Logout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body text-center">
                        <h3 class="card-title">Đăng xuất thành công!</h3>
                        <p class="card-text">Cảm ơn bạn đã sử dụng dịch vụ của chúng tôi.</p>
                        <p>Bạn sẽ được chuyển về trang chủ trong <span id="countdown">3</span> giây.</p>
                        <a href="Default.aspx" class="btn btn-primary">Về trang chủ ngay</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script>
        // Countdown timer
        let count = 3;
        const countdownElement = document.getElementById('countdown');
        
        const timer = setInterval(() => {
            count--;
            countdownElement.textContent = count;
            
            if (count <= 0) {
                clearInterval(timer);
                window.location.href = 'Default.aspx';
            }
        }, 1000);
    </script>
</asp:Content>

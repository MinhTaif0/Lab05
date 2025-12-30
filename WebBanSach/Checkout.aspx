<%@ Page Title="Đặt hàng" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="WebBanSach.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .checkout-container {
            margin: 20px 0;
        }
        .order-summary {
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 20px;
        }
        .order-item {
            border-bottom: 1px solid #eee;
            padding: 10px 0;
        }
        .order-item:last-child {
            border-bottom: none;
        }
        .order-item img {
            max-width: 50px;
            max-height: 60px;
        }
        .form-section {
            background-color: #fff;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .total-section {
            background-color: #e9ecef;
            padding: 15px;
            border-radius: 5px;
            margin-top: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container checkout-container">
        <div class="row">
            <div class="col-12">
                <h2><i class="fas fa-credit-card"></i> Đặt hàng</h2>
                <hr />
                
                <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-8">
                <!-- Thông tin giao hàng -->
                <div class="form-section">
                    <h4><i class="fas fa-truck"></i> Thông tin giao hàng</h4>
                    <hr />
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="txtHoTenNguoiNhan">Họ tên người nhận <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtHoTenNguoiNhan" runat="server" CssClass="form-control" placeholder="Nhập họ tên người nhận"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvHoTenNguoiNhan" runat="server" 
                                    ControlToValidate="txtHoTenNguoiNhan" 
                                    ErrorMessage="Vui lòng nhập họ tên người nhận" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="txtDienThoaiNguoiNhan">Điện thoại <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtDienThoaiNguoiNhan" runat="server" CssClass="form-control" placeholder="Nhập số điện thoại"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvDienThoaiNguoiNhan" runat="server" 
                                    ControlToValidate="txtDienThoaiNguoiNhan" 
                                    ErrorMessage="Vui lòng nhập số điện thoại" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="revDienThoaiNguoiNhan" runat="server" 
                                    ControlToValidate="txtDienThoaiNguoiNhan" 
                                    ValidationExpression="^[0-9]{10,11}$" 
                                    ErrorMessage="Số điện thoại không hợp lệ (10-11 số)" 
                                    CssClass="text-danger" 
                                    Display="Dynamic"></asp:RegularExpressionValidator>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="txtDiaChiGiaoHang">Địa chỉ giao hàng <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtDiaChiGiaoHang" runat="server" CssClass="form-control" 
                            TextMode="MultiLine" Rows="3" placeholder="Nhập địa chỉ giao hàng chi tiết"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDiaChiGiaoHang" runat="server" 
                            ControlToValidate="txtDiaChiGiaoHang" 
                            ErrorMessage="Vui lòng nhập địa chỉ giao hàng" 
                            CssClass="text-danger" 
                            Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="form-group">
                        <label for="txtGhiChu">Ghi chú đơn hàng</label>
                        <asp:TextBox ID="txtGhiChu" runat="server" CssClass="form-control" 
                            TextMode="MultiLine" Rows="3" placeholder="Ghi chú thêm cho đơn hàng (tùy chọn)"></asp:TextBox>
                    </div>
                </div>
                
                <!-- Phương thức thanh toán -->
                <div class="form-section">
                    <h4><i class="fas fa-credit-card"></i> Phương thức thanh toán</h4>
                    <hr />
                    
                    <div class="form-check">
                        <asp:RadioButton ID="rbCOD" runat="server" GroupName="PaymentMethod" 
                            CssClass="form-check-input" Checked="true" />
                        <label class="form-check-label" for="<%= rbCOD.ClientID %>">
                            <i class="fas fa-money-bill-wave"></i> Thanh toán khi nhận hàng (COD)
                        </label>
                        <small class="form-text text-muted">Bạn sẽ thanh toán bằng tiền mặt khi nhận được hàng.</small>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <!-- Tóm tắt đơn hàng -->
                <div class="order-summary">
                    <h5><i class="fas fa-list-alt"></i> Tóm tắt đơn hàng</h5>
                    <hr />
                    
                    <asp:Repeater ID="rptOrderItems" runat="server">
                        <ItemTemplate>
                            <div class="order-item">
                                <div class="row align-items-center">
                                    <div class="col-3">
                                        <img src='Bia_sach/<%# Eval("AnhBia") %>' alt='<%# Eval("TenSach") %>' class="img-fluid" />
                                    </div>
                                    <div class="col-6">
                                        <h6 class="mb-1"><%# Eval("TenSach") %></h6>
                                        <small class="text-muted">SL: <%# Eval("SoLuong") %></small>
                                    </div>
                                    <div class="col-3 text-right">
                                        <strong><%# String.Format("{0:N0}", Convert.ToDecimal(Eval("DonGia")) * Convert.ToInt32(Eval("SoLuong"))) %></strong>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                    <div class="total-section">
                        <div class="d-flex justify-content-between">
                            <span>Tạm tính:</span>
                            <strong><asp:Label ID="lblSubTotal" runat="server"></asp:Label></strong>
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <span>Phí vận chuyển:</span>
                            <strong>Miễn phí</strong>
                        </div>
                        
                        <hr />
                        
                        <div class="d-flex justify-content-between">
                            <h6>Tổng cộng:</h6>
                            <h5 class="text-primary"><asp:Label ID="lblTotal" runat="server"></asp:Label></h5>
                        </div>
                    </div>
                    
                    <hr />
                    
                    <div class="d-grid gap-2">
                        <asp:Button ID="btnPlaceOrder" runat="server" 
                            Text="Đặt hàng" 
                            CssClass="btn btn-primary btn-lg btn-block" 
                            OnClick="btnPlaceOrder_Click" />
                        
                        <a href="Cart.aspx" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left"></i> Quay lại giỏ hàng
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
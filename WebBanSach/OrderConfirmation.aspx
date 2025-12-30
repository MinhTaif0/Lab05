<%@ Page Title="Xác nhận đơn hàng" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="OrderConfirmation.aspx.cs" Inherits="WebBanSach.OrderConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .confirmation-container {
            margin: 20px 0;
        }
        .success-icon {
            color: #28a745;
            font-size: 4rem;
            margin-bottom: 20px;
        }
        .order-info {
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .order-details {
            background-color: #fff;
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
            max-width: 60px;
            max-height: 75px;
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
    <div class="container confirmation-container">
        <div class="row">
            <div class="col-12 text-center">
                <i class="fas fa-check-circle success-icon"></i>
                <h2>Đặt hàng thành công!</h2>
                <p class="lead">Cảm ơn bạn đã đặt hàng. Chúng tôi sẽ liên hệ với bạn sớm nhất để xác nhận đơn hàng.</p>
                <hr />
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-6">
                <!-- Thông tin đơn hàng -->
                <div class="order-info">
                    <h4><i class="fas fa-info-circle"></i> Thông tin đơn hàng</h4>
                    <hr />
                    
                    <div class="row">
                        <div class="col-6"><strong>Mã đơn hàng:</strong></div>
                        <div class="col-6"><asp:Label ID="lblOrderId" runat="server" CssClass="text-primary"></asp:Label></div>
                    </div>
                    
                    <div class="row">
                        <div class="col-6"><strong>Ngày đặt:</strong></div>
                        <div class="col-6"><asp:Label ID="lblOrderDate" runat="server"></asp:Label></div>
                    </div>
                    
                    <div class="row">
                        <div class="col-6"><strong>Trạng thái:</strong></div>
                        <div class="col-6"><span class="badge badge-warning"><asp:Label ID="lblOrderStatus" runat="server"></asp:Label></span></div>
                    </div>
                    
                    <div class="row">
                        <div class="col-6"><strong>Tổng tiền:</strong></div>
                        <div class="col-6"><strong class="text-primary"><asp:Label ID="lblTotalAmount" runat="server"></asp:Label></strong></div>
                    </div>
                </div>
                
                <!-- Thông tin giao hàng -->
                <div class="order-info">
                    <h4><i class="fas fa-truck"></i> Thông tin giao hàng</h4>
                    <hr />
                    
                    <div class="row">
                        <div class="col-4"><strong>Người nhận:</strong></div>
                        <div class="col-8"><asp:Label ID="lblReceiverName" runat="server"></asp:Label></div>
                    </div>
                    
                    <div class="row">
                        <div class="col-4"><strong>Điện thoại:</strong></div>
                        <div class="col-8"><asp:Label ID="lblReceiverPhone" runat="server"></asp:Label></div>
                    </div>
                    
                    <div class="row">
                        <div class="col-4"><strong>Địa chỉ:</strong></div>
                        <div class="col-8"><asp:Label ID="lblDeliveryAddress" runat="server"></asp:Label></div>
                    </div>
                    
                    <asp:Panel ID="pnlNote" runat="server" Visible="false">
                        <div class="row">
                            <div class="col-4"><strong>Ghi chú:</strong></div>
                            <div class="col-8"><asp:Label ID="lblNote" runat="server"></asp:Label></div>
                        </div>
                    </asp:Panel>
                </div>
            </div>
            
            <div class="col-md-6">
                <!-- Chi tiết đơn hàng -->
                <div class="order-details">
                    <h4><i class="fas fa-list-alt"></i> Chi tiết đơn hàng</h4>
                    <hr />
                    
                    <asp:Repeater ID="rptOrderDetails" runat="server">
                        <ItemTemplate>
                            <div class="order-item">
                                <div class="row align-items-center">
                                    <div class="col-3">
                                        <img src='Bia_sach/<%# Eval("AnhBia") %>' alt='<%# Eval("TenSach") %>' class="img-fluid" />
                                    </div>
                                    <div class="col-5">
                                        <h6 class="mb-1"><%# Eval("TenSach") %></h6>
                                        <small class="text-muted">Mã: <%# Eval("MaSach") %></small><br />
                                        <small class="text-muted">SL: <%# Eval("SoLuong") %> x <%# String.Format("{0:N0} VNĐ", Eval("DonGia")) %></small>
                                    </div>
                                    <div class="col-4 text-right">
                                        <strong class="text-primary"><%# String.Format("{0:N0} VNĐ", Eval("ThanhTien")) %></strong>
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
                            <h5 class="text-primary"><asp:Label ID="lblFinalTotal" runat="server"></asp:Label></h5>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="row mt-4">
            <div class="col-12 text-center">
                <div class="alert alert-info">
                    <i class="fas fa-info-circle"></i>
                    <strong>Lưu ý:</strong> Chúng tôi sẽ liên hệ với bạn trong vòng 24 giờ để xác nhận đơn hàng. 
                    Thời gian giao hàng dự kiến từ 2-5 ngày làm việc.
                </div>
                
                <a href="Default.aspx" class="btn btn-primary btn-lg">
                    <i class="fas fa-home"></i> Về trang chủ
                </a>
                
                <a href="Product.aspx" class="btn btn-outline-primary btn-lg">
                    <i class="fas fa-shopping-bag"></i> Tiếp tục mua sắm
                </a>
            </div>
        </div>
    </div>
</asp:Content>
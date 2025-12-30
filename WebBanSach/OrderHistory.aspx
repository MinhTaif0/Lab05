<%@ Page Title="Lịch sử đơn hàng" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="OrderHistory.aspx.cs" Inherits="WebBanSach.OrderHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .order-history-container {
            margin: 20px 0;
        }
        .order-card {
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 20px;
            background-color: #fff;
        }
        .order-header {
            background-color: #f8f9fa;
            padding: 15px;
            border-bottom: 1px solid #ddd;
            border-radius: 5px 5px 0 0;
        }
        .order-body {
            padding: 15px;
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
        .status-badge {
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }
        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        .status-confirmed {
            background-color: #d4edda;
            color: #155724;
        }
        .status-shipping {
            background-color: #cce7ff;
            color: #004085;
        }
        .status-delivered {
            background-color: #d1ecf1;
            color: #0c5460;
        }
        .status-cancelled {
            background-color: #f8d7da;
            color: #721c24;
        }
        .empty-orders {
            text-align: center;
            padding: 50px;
            color: #666;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container order-history-container">
        <div class="row">
            <div class="col-12">
                <h2><i class="fas fa-history"></i> Lịch sử đơn hàng</h2>
                <hr />
                
                <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>
                
                <asp:Panel ID="pnlEmptyOrders" runat="server" CssClass="empty-orders" Visible="false">
                    <i class="fas fa-clipboard-list fa-3x text-muted"></i>
                    <h4>Chưa có đơn hàng nào</h4>
                    <p>Bạn chưa có đơn hàng nào. Hãy bắt đầu mua sắm ngay!</p>
                    <a href="Default.aspx" class="btn btn-primary">Bắt đầu mua sắm</a>
                </asp:Panel>
                
                <asp:Panel ID="pnlOrderList" runat="server">
                    <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
                        <ItemTemplate>
                            <div class="order-card">
                                <div class="order-header">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <strong>Đơn hàng #<%# Eval("MaDonHang") %></strong>
                                        </div>
                                        <div class="col-md-3">
                                            <small class="text-muted">Ngày đặt: <%# Convert.ToDateTime(Eval("NgayDat")).ToString("dd/MM/yyyy HH:mm") %></small>
                                        </div>
                                        <div class="col-md-3">
                                            <span class="status-badge <%# GetStatusClass(Eval("TrangThai").ToString()) %>">
                                                <%# Eval("TrangThai") %>
                                            </span>
                                        </div>
                                        <div class="col-md-3 text-right">
                                            <strong class="text-primary"><%# String.Format("{0:N0} VNĐ", Eval("TongTien")) %></strong>
                                        </div>
                                    </div>
                                </div>
                                <div class="order-body">
                                    <div class="row">
                                        <div class="col-md-8">
                                            <h6>Chi tiết đơn hàng:</h6>
                                            <asp:Repeater ID="rptOrderDetails" runat="server">
                                                <ItemTemplate>
                                                    <div class="order-item">
                                                        <div class="row align-items-center">
                                                            <div class="col-2">
                                                                <img src='Bia_sach/<%# Eval("AnhBia") %>' alt='<%# Eval("TenSach") %>' class="img-fluid" />
                                                            </div>
                                                            <div class="col-6">
                                                                <h6 class="mb-1"><%# Eval("TenSach") %></h6>
                                                                <small class="text-muted">SL: <%# Eval("SoLuong") %> x <%# String.Format("{0:N0} VNĐ", Eval("DonGia")) %></small>
                                                            </div>
                                                            <div class="col-4 text-right">
                                                                <strong><%# String.Format("{0:N0} VNĐ", Eval("ThanhTien")) %></strong>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </div>
                                        <div class="col-md-4">
                                            <h6>Thông tin giao hàng:</h6>
                                            <p class="mb-1"><strong><%# Eval("HoTenNguoiNhan") %></strong></p>
                                            <p class="mb-1"><%# Eval("DienThoaiNguoiNhan") %></p>
                                            <p class="mb-1"><%# Eval("DiaChiGiaoHang") %></p>
                                            
                                            <asp:Panel ID="pnlOrderNote" runat="server" Visible='<%# !string.IsNullOrEmpty(Eval("GhiChu")?.ToString()) %>'>
                                                <p class="mb-1"><strong>Ghi chú:</strong> <%# Eval("GhiChu") %></p>
                                            </asp:Panel>
                                            
                                            <div class="mt-3">
                                                <a href="OrderConfirmation.aspx?orderid=<%# Eval("MaDonHang") %>" class="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-eye"></i> Xem chi tiết
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                    <!-- Pagination -->
                    <div class="row mt-4">
                        <div class="col-12 text-center">
                            <asp:Label ID="lblPagination" runat="server"></asp:Label>
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
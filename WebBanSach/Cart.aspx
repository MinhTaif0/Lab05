<%@ Page Title="Giỏ hàng" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="WebBanSach.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-container {
            margin: 20px 0;
        }
        .cart-item {
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 15px;
            padding: 15px;
            background-color: #fff;
        }
        .cart-item img {
            max-width: 80px;
            max-height: 100px;
        }
        .quantity-input {
            width: 60px;
            text-align: center;
        }
        .cart-summary {
            background-color: #f8f9fa;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 20px;
            margin-top: 20px;
        }
        .btn-update {
            margin-left: 10px;
        }
        .empty-cart {
            text-align: center;
            padding: 50px;
            color: #666;
        }
        .cart-actions {
            margin-top: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container cart-container">
        <div class="row">
            <div class="col-12">
                <h2><i class="fas fa-shopping-cart"></i> Giỏ hàng của bạn</h2>
                <hr />
                
                <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>
                
                <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="empty-cart" Visible="false">
                    <i class="fas fa-shopping-cart fa-3x text-muted"></i>
                    <h4>Giỏ hàng trống</h4>
                    <p>Bạn chưa có sản phẩm nào trong giỏ hàng.</p>
                    <a href="Default.aspx" class="btn btn-primary">Tiếp tục mua sắm</a>
                </asp:Panel>
                
                <asp:Panel ID="pnlCartItems" runat="server">
                    <div class="row">
                        <div class="col-md-8">
                            <h4>Thông tin hàng hóa trong giỏ hàng</h4>
                            
                            <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                                <ItemTemplate>
                                    <div class="cart-item">
                                        <div class="row align-items-center">
                                            <div class="col-md-2">
                                                <img src='Bia_sach/<%# Eval("AnhBia") %>' alt='<%# Eval("TenSach") %>' class="img-fluid" />
                                            </div>
                                            <div class="col-md-4">
                                                <h6><%# Eval("TenSach") %></h6>
                                                <small class="text-muted">Mã sách: <%# Eval("MaSach") %></small>
                                            </div>
                                            <div class="col-md-2">
                                                <strong><%# String.Format("{0:N0} VNĐ", Eval("DonGia")) %></strong>
                                            </div>
                                            <div class="col-md-2">
                                                <div class="input-group">
                                                    <asp:TextBox ID="txtQuantity" runat="server" 
                                                        Text='<%# Eval("SoLuong") %>' 
                                                        CssClass="form-control quantity-input" 
                                                        TextMode="Number" 
                                                        min="1" 
                                                        max="99" />
                                                    <div class="input-group-append">
                                                        <asp:LinkButton ID="btnUpdate" runat="server" 
                                                            CssClass="btn btn-outline-secondary btn-sm" 
                                                            CommandName="Update" 
                                                            CommandArgument='<%# Eval("MaSach") %>'
                                                            ToolTip="Cập nhật số lượng">
                                                            <i class="fas fa-sync-alt"></i>
                                                        </asp:LinkButton>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-md-1">
                                                <strong class="text-primary"><%# String.Format("{0:N0} VNĐ", Convert.ToDecimal(Eval("DonGia")) * Convert.ToInt32(Eval("SoLuong"))) %></strong>
                                            </div>
                                            <div class="col-md-1">
                                                <asp:LinkButton ID="btnRemove" runat="server" 
                                                    CssClass="btn btn-danger btn-sm" 
                                                    CommandName="Remove" 
                                                    CommandArgument='<%# Eval("MaSach") %>'
                                                    OnClientClick="return confirm('Bạn có chắc muốn xóa sản phẩm này khỏi giỏ hàng?');"
                                                    ToolTip="Xóa khỏi giỏ hàng">
                                                    <i class="fas fa-trash"></i>
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                            
                            <div class="cart-actions">
                                <a href="Default.aspx" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left"></i> Tiếp tục mua sắm
                                </a>
                                <asp:Button ID="btnClearCart" runat="server" 
                                    Text="Xóa toàn bộ giỏ hàng" 
                                    CssClass="btn btn-outline-danger" 
                                    OnClick="btnClearCart_Click"
                                    OnClientClick="return confirm('Bạn có chắc muốn xóa toàn bộ giỏ hàng?');" />
                            </div>
                        </div>
                        
                        <div class="col-md-4">
                            <div class="cart-summary">
                                <h5>Thông tin đặt hàng</h5>
                                <hr />
                                
                                <div class="d-flex justify-content-between">
                                    <span>Tổng số lượng:</span>
                                    <strong><asp:Label ID="lblTotalQuantity" runat="server"></asp:Label> sản phẩm</strong>
                                </div>
                                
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
                                
                                <hr />
                                
                                <asp:Button ID="btnCheckout" runat="server" 
                                    Text="Đặt hàng" 
                                    CssClass="btn btn-primary btn-block btn-lg" 
                                    OnClick="btnCheckout_Click" />
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
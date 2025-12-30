<%@ Page Title="" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebBanSach.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <h4 class="alert alert-warning">Sách nổi bật</h4>

       <!-- Featured Books Repeater -->
            <div class="row mt-2">
             <asp:Repeater ID="rptFeaturedBooks" runat="server">
                 <ItemTemplate>
                     <div class="col-md-3 text-center pb-2">
                        <img src="/Bia_sach/<%# Eval("anhbia") %>" class="img-thumbnail w-75"> <br />
                        <%# Eval("tensach") %> <br />
                        Giá bán : <span class="text-danger"> <%# Eval("dongia","{0: #,##0} đồng") %> </span>  <br />
                        <a href="Detail.aspx?masach=<%# Eval("masach") %>" class="btn btn-warning"> Chi tiết</a>
                     </div>
                 </ItemTemplate>                  
             </asp:Repeater>
           </div>

       <h4 class="alert alert-info mt-4">Sách mới</h4>

       <!--su dung dieu khien Repeater-->
            <div class="row mt-2">
             <asp:Repeater ID="rptSachMoi" runat="server" DataSourceID="dsSach">
                 <ItemTemplate>
                     <div class="col-md-4 text-center pb-2">
                        <img src="/Bia_sach/<%# Eval("anhbia") %>" class="img-thumbnail w-75"> <br />
                        <%# Eval("tensach") %> <br />
                        Giá bán : <span class="text-danger"> <%# Eval("dongia","{0: #,##0} đồng") %> </span>  <br />
                        <a href="Detail.aspx?masach=<%# Eval("masach") %>" class="btn btn-success"> Chi tiết</a>
                     </div>
                 </ItemTemplate>                  
             </asp:Repeater>
           </div>   


    <asp:SqlDataSource ID="dsSach" runat="server" 
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConStr %>"
        SelectCommand="SELECT top 6 masach, tensach, dongia, anhbia FROM [Sach]"></asp:SqlDataSource>

</asp:Content>

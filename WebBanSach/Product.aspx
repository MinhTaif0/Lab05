<%@ Page Title="" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="WebBanSach.Product" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h2>Xem sách theo chủ đề</h2>

      <div class="row mt-2">
             <asp:Repeater ID="rptSachMoi" runat="server">
                 <ItemTemplate>
                     <div class="col-md-4 text-center pb-2">
                        <img src="/Bia_sach/<%# Eval("AnhBia") %>" class="img-thumbnail w-75"> <br />
                        <%# Eval("TenSach") %> <br />
                        Giá bán : <span class="text-danger"> <%# Eval("DonGia","{0: #,##0} đồng") %> </span>  <br />
                        <a href="Detail.aspx?masach=<%# Eval("masach") %>" class="btn btn-success"> Chi tiết</a>
                     </div>
                 </ItemTemplate>                  
             </asp:Repeater>
       </div>

    <div class="d-flex justify-content-center p-2">
        <asp:Button ID="lnkPrev" runat="server"
            Text="Trước" OnClick="lnkPrev_Click" CssClass="btn btn-outline-info" /> 
          <asp:Label ID="lblPage" CssClass="p-2" runat="server" />
        <asp:Button ID="lnkNext" runat="server"
            Text="Sau" OnClick="lnkNext_Click" CssClass="btn btn-outline-info" />
    </div>
     

    <asp:SqlDataSource ID="dsSach" runat="server" 
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConStr %>"
        SelectCommand="SELECT * FROM [Sach] WHERE ([MaCD] = @MaCD)">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaCD" QueryStringField="macd" Type="Int32" DefaultValue="5" />
        </SelectParameters>
     </asp:SqlDataSource>

</asp:Content>

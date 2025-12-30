<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="TraCuu.aspx.cs" Inherits="Lab05.TraCuu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="NoiDung" runat="server">
    <div class="d-flex justify-content-center form-inline p-2">
        Giá bán
        <asp:TextBox ID="txtTu" runat="server" TextMode="Number" Text="100000" CssClass="form-control mr-2"></asp:TextBox>
        đến <asp:TextBox ID="txtDen" runat="server" TextMode="Number" Text="500000" CssClass="form-control ml-2"></asp:TextBox>
         <asp:Button ID="btTraCuu" runat="server" Text="Tìm kiếm" CssClass="btn btn-primary ml-2" />
        <br />
    </div>


    <asp:DataList ID="dlHoa" runat="server" DataKeyField="MaHoa" DataSourceID="dsHoa" RepeatColumns="4" Width="100%" CellPadding="5">
        <ItemStyle HorizontalAlign="Center" />
        <ItemTemplate>
            <img src="/Uploads/Hinh_san_pham/<%# Eval("Hinh") %>" style="width: 200px">
            <br />
            TenHoa:
                 <asp:Label ID="TenHoaLabel" runat="server" Text='<%# Eval("TenHoa") %>' />
            <br />
            Gia:
                 <asp:Label ID="GiaLabel" runat="server" CssClass="text-danger" Text='<%# Eval("Gia", "{0: #,##0} đồng") %>' />
            <br />
            <asp:Button ID="Button1" runat="server" CssClass="btn btn-success" Text="Add To Cart" />
            <br />
        </ItemTemplate>  
        <FooterTemplate>
            <asp:Label ID="Label1" Visible=<%# dlHoa.Items.Count==0  %> runat="server" Text="Không có dữ liệu" CssClass="text-danger font-weight-bold" ></asp:Label>
        </FooterTemplate>
    </asp:DataList>

    <asp:SqlDataSource ID="dsHoa" runat="server" ConnectionString="<%$ ConnectionStrings:HoaTuoiDBConnectionString %>"
        SelectCommand="SELECT * FROM [Hoa] WHERE (([Gia] &gt;= @Gia) AND ([Gia] &lt;= @Gia2)) order by gia asc">
        <SelectParameters>
            <asp:ControlParameter ControlID="txtTu" Name="Gia" PropertyName="Text" Type="Double" />
            <asp:ControlParameter ControlID="txtDen" Name="Gia2" PropertyName="Text" Type="Double" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>

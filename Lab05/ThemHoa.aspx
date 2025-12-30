<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemHoa.aspx.cs" Inherits="Lab05.ThemHoa" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 453px;
        }
        .auto-style2 {
            width: 453px;
            text-align: right;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="NoiDung" runat="server">
    <p>
        &nbsp;</p>
    <table align="center" cellpadding="5" cellspacing="1" class="w-100">
        <tr>
            <td class="auto-style2">Loại hoa</td>
            <td>
                <asp:DropDownList ID="ddlLoai" runat="server" DataSourceID="dsLoai" DataTextField="TenLoai" DataValueField="MaLoai">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Tên hoa</td>
            <td>
                <asp:TextBox ID="txtTen" runat="server" Width="374px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Giá</td>
            <td>
                <asp:TextBox ID="txtGia" runat="server" TextMode="Number"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Ngày cập nhật</td>
            <td>
                <asp:Calendar ID="clNgay" runat="server"></asp:Calendar>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Hình</td>
            <td>
                <asp:FileUpload ID="FHinh" runat="server" />
            </td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:Button ID="btThem" runat="server" Text="Thêm" OnClick="btThem_Click" />
            </td>
        </tr>
    </table>
    <asp:SqlDataSource ID="dsLoai" runat="server" ConnectionString="<%$ ConnectionStrings:HoaTuoiDBConnectionString %>" SelectCommand="SELECT [MaLoai], [TenLoai] FROM [Loai]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="dsHoa" runat="server" 
        ConnectionString="<%$ ConnectionStrings:HoaTuoiDBConnectionString %>"      
        InsertCommand="INSERT INTO [Hoa] ([TenHoa], [Gia], [Hinh], [MaLoai], [NgayDang], [SoLuotXem]) VALUES (@TenHoa, @Gia, @Hinh, @MaLoai, @NgayDang, @SoLuotXem)"      
        >       
        <InsertParameters>
            <asp:Parameter Name="TenHoa" Type="String" />
            <asp:Parameter Name="Gia" Type="Double" />
            <asp:Parameter Name="Hinh" Type="String" />
            <asp:Parameter Name="MaLoai" Type="Int32" />
            <asp:Parameter Name="NgayDang" Type="DateTime" />
            <asp:Parameter Name="SoLuotXem" Type="Int32" />
        </InsertParameters>
       
    </asp:SqlDataSource>
</asp:Content>

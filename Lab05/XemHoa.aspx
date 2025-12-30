<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemHoa.aspx.cs" Inherits="Lab05.XemHoa" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="NoiDung" runat="server">
     <div class="d-flex justify-content-center w-100 form-inline mt-2">
           Chọn loại hoa <asp:DropDownList ID="ddlLoai" runat="server" AutoPostBack="true"
               DataSourceID="dsLoai" DataTextField="TenLoai" DataValueField="MaLoai" CssClass="form-control ml-2"></asp:DropDownList> 
           <br />
     </div>

            <!--su dung dieu khien Repeater-->
            <div class="row mt-2">
             <asp:Repeater ID="rptHoa" runat="server" DataSourceID="dsHoa">
                 <ItemTemplate>
                     <div class="col-md-4 text-center pb-2">
                        <img src="/Uploads/Hinh_san_pham/<%# Eval("Hinh") %>" class="img-thumbnail w-75"> <br />
                        <%# Eval("TenHoa") %> <br />
                        Giá bán : <span class="text-danger"> <%# Eval("Gia","{0: #,##0} đồng") %> </span>  <br />
                        <asp:Button ID="btAddToCart" runat="server" Text="Add To Cart" CssClass="btn btn-success" /> <br />
                     </div>
                 </ItemTemplate>  
                 <FooterTemplate>
                     <asp:Label ID="Label1" Visible=<%# rptHoa.Items.Count==0  %> runat="server" Text="Không có dữ liệu" CssClass="text-danger font-weight-bold" ></asp:Label>
                 </FooterTemplate>
             </asp:Repeater>
           </div>
         
           <!--su dung dieu khien DataList-->
        <%-- <asp:DataList ID="DataList1" runat="server" DataKeyField="MaHoa" DataSourceID="dsHoa" RepeatColumns="4" Width="100%">
             <ItemStyle HorizontalAlign="Center" />
             <ItemTemplate>
                 <img src="/Uploads/Hinh_san_pham/<%# Eval("Hinh") %>" style="width:200px"> <br />
                 TenHoa:
                 <asp:Label ID="TenHoaLabel" runat="server" Text='<%# Eval("TenHoa") %>' />
                 <br />
                 Gia:
                 <asp:Label ID="GiaLabel" runat="server" Text='<%# Eval("Gia", "{0: #,##0} đồng") %>' />
                 <br />
                 <asp:Button ID="Button1" runat="server" CssClass="btn btn-success" Text="Button" />
                 <br />
             </ItemTemplate>
           </asp:DataList>--%>


           <!--dieu khien nguon du lieu-->

          <asp:SqlDataSource ID="dsLoai" runat="server" 
               ConnectionString="<%$ ConnectionStrings:HoaTuoiDBConnectionString %>" 
               SelectCommand="SELECT [MaLoai], [TenLoai] FROM [Loai]"></asp:SqlDataSource>
           <br />

           <asp:SqlDataSource ID="dsHoa" runat="server"
               ConnectionString="<%$ ConnectionStrings:HoaTuoiDBConnectionString %>"
               SelectCommand="SELECT * FROM [Hoa] WHERE ([MaLoai] = @MaLoai)">
               <SelectParameters>
                   <asp:ControlParameter ControlID="ddlLoai" DefaultValue="1" Name="MaLoai" PropertyName="SelectedValue" Type="Int32" />
               </SelectParameters>
           </asp:SqlDataSource>
     


</asp:Content>

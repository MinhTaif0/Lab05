using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab05
{
    public partial class ThemHoa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
          
        }

        protected void btThem_Click(object sender, EventArgs e)
        {
            try
            {
                dsHoa.InsertParameters["TenHoa"].DefaultValue = txtTen.Text;
                dsHoa.InsertParameters["Gia"].DefaultValue = txtGia.Text;
                dsHoa.InsertParameters["MaLoai"].DefaultValue = ddlLoai.SelectedValue;
                dsHoa.InsertParameters["NgayDang"].DefaultValue = clNgay.SelectedDate.ToString();
                dsHoa.InsertParameters["SoLuotXem"].DefaultValue = "0";
                //xu ly upload hinh
                if (FHinh.HasFile)
                {
                    //  string filename = FHinh.FileName;  
                    string filename_new = Guid.NewGuid().ToString() + ".jpg";
                    string path = Server.MapPath("~/Uploads/hinh_san_pham") + "/" + filename_new;
                    FHinh.SaveAs(path);
                    dsHoa.InsertParameters["Hinh"].DefaultValue = filename_new;
                }
                else
                {
                    dsHoa.InsertParameters["Hinh"].DefaultValue = "no_image.png";
                }

                dsHoa.Insert();
                Response.Write("<script> alert('Đã thêm 1 sản phẩm thành công') </script>");
            } catch (Exception ex)
            {
                Response.Write("<script> alert('Thêm sản phẩm thất bại') </script>");
            }
        }
    }
}
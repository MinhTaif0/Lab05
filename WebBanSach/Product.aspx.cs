using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebBanSach
{
    public partial class Product : System.Web.UI.Page
    {
        int pageSize = 6;
        int CurrentPage
        {
            get
            {
                return ViewState["CurrentPage"] == null ? 1 : (int)ViewState["CurrentPage"];
            }
            set
            {
                ViewState["CurrentPage"] = value;
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        { 
            if(!IsPostBack)
            {
               LoadData(); 
            }              
        }
        void LoadData()
        {
            DataView dv = (DataView)dsSach.Select(DataSourceSelectArguments.Empty);

            PagedDataSource pds = new PagedDataSource();
            pds.DataSource = dv;
            pds.AllowPaging = true;
            pds.PageSize = pageSize;
            pds.CurrentPageIndex = CurrentPage-1;

            rptSachMoi.DataSource = pds;
            rptSachMoi.DataBind();

            lblPage.Text = $"Trang {CurrentPage} / {pds.PageCount}";

            lnkPrev.Enabled = !pds.IsFirstPage;
            lnkNext.Enabled = !pds.IsLastPage;
        }

        protected void lnkPrev_Click(object sender, EventArgs e)
        {
            CurrentPage--;
            LoadData();
        }

        protected void lnkNext_Click(object sender, EventArgs e)
        {
            CurrentPage++;
            LoadData();
        }
    }
}
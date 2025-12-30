using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebBanSach
{
    public partial class Detail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBookDetail();
                LoadRelatedBooks();
            }
        }

        private void LoadBookDetail()
        {
            string maSach = Request.QueryString["masach"];
            
            if (string.IsNullOrEmpty(maSach))
            {
                ShowError("Không tìm thấy mã sách!");
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"SELECT s.MaSach, s.TenSach, s.DonGia, s.AnhBia, s.MoTa, 
                                                     s.SoLuongTon, s.NamXB, s.SoTrang, 
                                                     t.TenTacGia, nxb.TenNXB, tl.TenTheLoai
                                                  FROM Sach s
                                                  LEFT JOIN TacGia t ON s.MaTacGia = t.MaTacGia
                                                  LEFT JOIN NhaXuatBan nxb ON s.MaNXB = nxb.MaNXB
                                                  LEFT JOIN TheLoai tl ON s.MaTheLoai = tl.MaTheLoai
                                                  WHERE s.MaSach = @MaSach", con);
                    
                    cmd.Parameters.AddWithValue("@MaSach", maSach);
                    
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    
                    if (reader.Read())
                    {
                        // Display book information
                        lblBookTitle.Text = reader["TenSach"].ToString();
                        lblPrice.Text = String.Format("{0:N0} VNĐ", reader["DonGia"]);
                        lblDescription.Text = reader["MoTa"]?.ToString() ?? "Chưa có mô tả chi tiết.";
                        lblAuthor.Text = reader["TenTacGia"]?.ToString() ?? "Không rõ";
                        lblPublisher.Text = reader["TenNXB"]?.ToString() ?? "Không rõ";
                        lblYear.Text = reader["NamXB"]?.ToString() ?? "Không rõ";
                        lblPages.Text = reader["SoTrang"]?.ToString() ?? "Không rõ";
                        lblCategory.Text = reader["TenTheLoai"]?.ToString() ?? "Không rõ";
                        
                        int stock = Convert.ToInt32(reader["SoLuongTon"]);
                        lblStock.Text = stock > 0 ? stock.ToString() + " cuốn" : "Hết hàng";
                        
                        // Set book image
                        if (reader["AnhBia"] != DBNull.Value)
                        {
                            imgBookCover.ImageUrl = "Bia_sach/" + reader["AnhBia"].ToString();
                        }
                        else
                        {
                            imgBookCover.ImageUrl = "Bia_sach/no-image.jpg";
                        }
                        
                        // Disable add to cart button if out of stock
                        if (stock <= 0)
                        {
                            btnAddToCart.Enabled = false;
                            btnBuyNow.Enabled = false;
                            btnAddToCart.Text = "Hết hàng";
                            btnBuyNow.Text = "Hết hàng";
                        }
                        
                        pnlBookDetail.Visible = true;
                    }
                    else
                    {
                        ShowError("Không tìm thấy thông tin sách!");
                    }
                    
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                ShowError("Lỗi khi tải thông tin sách: " + ex.Message);
            }
        }

        private void LoadRelatedBooks()
        {
            string maSach = Request.QueryString["masach"];
            
            if (string.IsNullOrEmpty(maSach))
                return;

            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"SELECT TOP 8 s.MaSach, s.TenSach, s.DonGia, s.AnhBia
                                                  FROM Sach s
                                                  WHERE s.MaSach != @MaSach 
                                                  AND s.SoLuongTon > 0
                                                  ORDER BY NEWID()", con);
                    
                    cmd.Parameters.AddWithValue("@MaSach", maSach);
                    
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    
                    rptRelatedBooks.DataSource = reader;
                    rptRelatedBooks.DataBind();
                    
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                // Log error but don't show to user
                System.Diagnostics.Debug.WriteLine("Error loading related books: " + ex.Message);
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string maSach = Request.QueryString["masach"];
                
                if (string.IsNullOrEmpty(maSach))
                {
                    ShowError("Không tìm thấy mã sách!");
                    return;
                }

                // Check if user is logged in
                if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
                {
                    Response.Redirect("Login.aspx?ReturnUrl=Detail.aspx?masach=" + maSach);
                    return;
                }

                try
                {
                    int quantity = Convert.ToInt32(txtQuantity.Text);
                    AddToCart(maSach, quantity);
                    
                    // Show success message
                    ClientScript.RegisterStartupScript(this.GetType(), "success", 
                        "alert('Đã thêm sách vào giỏ hàng thành công!');", true);
                }
                catch (Exception ex)
                {
                    ShowError("Lỗi khi thêm vào giỏ hàng: " + ex.Message);
                }
            }
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string maSach = Request.QueryString["masach"];
                
                if (string.IsNullOrEmpty(maSach))
                {
                    ShowError("Không tìm thấy mã sách!");
                    return;
                }

                // Check if user is logged in
                if (Session["MaKH"] == null || Session["IsLoggedIn"] == null || !(bool)Session["IsLoggedIn"])
                {
                    Response.Redirect("Login.aspx?ReturnUrl=Detail.aspx?masach=" + maSach);
                    return;
                }

                try
                {
                    int quantity = Convert.ToInt32(txtQuantity.Text);
                    AddToCart(maSach, quantity);
                    
                    // Redirect to cart page
                    Response.Redirect("Cart.aspx");
                }
                catch (Exception ex)
                {
                    ShowError("Lỗi khi xử lý mua ngay: " + ex.Message);
                }
            }
        }

        private void AddToCart(string maSach, int quantity)
        {
            // Get or create cart from session
            DataTable cart;
            
            if (Session["Cart"] == null)
            {
                cart = new DataTable();
                cart.Columns.Add("MaSach", typeof(string));
                cart.Columns.Add("TenSach", typeof(string));
                cart.Columns.Add("DonGia", typeof(decimal));
                cart.Columns.Add("SoLuong", typeof(int));
                cart.Columns.Add("AnhBia", typeof(string));
                
                Session["Cart"] = cart;
            }
            else
            {
                cart = (DataTable)Session["Cart"];
            }

            // Get book information
            string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
            
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(@"SELECT TenSach, DonGia, AnhBia, SoLuongTon 
                                              FROM Sach WHERE MaSach = @MaSach", con);
                
                cmd.Parameters.AddWithValue("@MaSach", maSach);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                
                if (reader.Read())
                {
                    // Check if book exists in cart
                    DataRow[] existingRows = cart.Select("MaSach = '" + maSach + "'");
                    
                    if (existingRows.Length > 0)
                    {
                        // Update quantity
                        int currentQuantity = Convert.ToInt32(existingRows[0]["SoLuong"]);
                        int stock = Convert.ToInt32(reader["SoLuongTon"]);
                        
                        if (currentQuantity + quantity > stock)
                        {
                            throw new Exception("Số lượng vượt quá tồn kho!");
                        }
                        
                        existingRows[0]["SoLuong"] = currentQuantity + quantity;
                    }
                    else
                    {
                        // Add new item to cart
                        DataRow newRow = cart.NewRow();
                        newRow["MaSach"] = maSach;
                        newRow["TenSach"] = reader["TenSach"];
                        newRow["DonGia"] = reader["DonGia"];
                        newRow["SoLuong"] = quantity;
                        newRow["AnhBia"] = reader["AnhBia"]?.ToString() ?? "no-image.jpg";
                        
                        cart.Rows.Add(newRow);
                    }
                    
                    Session["Cart"] = cart;
                }
                else
                {
                    throw new Exception("Không tìm thấy sách!");
                }
                
                reader.Close();
            }
        }

        private void ShowError(string message)
        {
            lblError.Text = message;
            lblError.Visible = true;
            pnlBookDetail.Visible = false;
        }
    }
}

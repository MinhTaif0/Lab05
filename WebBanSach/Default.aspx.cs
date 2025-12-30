using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebBanSach
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Display welcome message for logged-in users
                DisplayWelcomeMessage();
                
                // Update cart count in navigation
                UpdateCartCount();
                
                // Load featured books if needed
                LoadFeaturedBooks();
            }
        }
        
        private void DisplayWelcomeMessage()
        {
            if (Session["HoTen"] != null && Session["IsLoggedIn"] != null && (bool)Session["IsLoggedIn"])
            {
                string userName = Session["HoTen"].ToString();
                // You can add a welcome label to Default.aspx if needed
                // For now, this will be handled in the master page
            }
        }
        
        private void UpdateCartCount()
        {
            int cartCount = 0;
            
            if (Session["Cart"] != null)
            {
                DataTable cart = (DataTable)Session["Cart"];
                cartCount = cart.Rows.Count;
            }
            
            // Store cart count in session for master page to access
            Session["CartCount"] = cartCount;
        }
        
        private void LoadFeaturedBooks()
        {
            // Load best-selling books to display alongside new books
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["BookStoreDBConStr"].ConnectionString;
                
                if (string.IsNullOrEmpty(connectionString))
                {
                    System.Diagnostics.Debug.WriteLine("Connection string is null or empty");
                    return;
                }
                
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    // Simple query that should work with any book table
                    string query = "SELECT TOP 4 masach, tensach, dongia, anhbia FROM Sach";
                    
                    SqlCommand cmd = new SqlCommand(query, con);
                    con.Open();
                    
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        DataTable featuredBooks = new DataTable();
                        featuredBooks.Load(reader);
                        
                        if (featuredBooks.Rows.Count > 0)
                        {
                            rptFeaturedBooks.DataSource = featuredBooks;
                            rptFeaturedBooks.DataBind();
                            Session["FeaturedBooks"] = featuredBooks;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log detailed error for debugging
                System.Diagnostics.Debug.WriteLine("Error loading featured books: " + ex.Message);
                System.Diagnostics.Debug.WriteLine("Stack trace: " + ex.StackTrace);
                
                // Hide the featured books section if there's an error
                rptFeaturedBooks.Visible = false;
            }
        }
    }
}
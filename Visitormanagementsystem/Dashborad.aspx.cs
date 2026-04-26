using System;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace Visitormanagementsystem
{
    public partial class Dashborad : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["Myconn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["role"] == null)
            {
                Response.Redirect("Landpage.aspx");
                return;
            }

            lblUser.Text = Session["user"].ToString();

            if (!IsPostBack)
            {
                LoadCounts();
            }
        }

        void LoadCounts()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                
                lblTotal.Text = new MySqlCommand("SELECT COUNT(*) FROM Visits", con).ExecuteScalar().ToString();

                 
                lblToday.Text = new MySqlCommand("SELECT COUNT(*) FROM Visits WHERE DATE(CheckInTime)=CURDATE()", con).ExecuteScalar().ToString();

                 
                lblPending.Text = new MySqlCommand("SELECT COUNT(*) FROM Visits WHERE Status='Pending'", con).ExecuteScalar().ToString();

                
                lblApproved.Text = new MySqlCommand("SELECT COUNT(*) FROM Visits WHERE Status='Approved'", con).ExecuteScalar().ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("LoginRegi.aspx");
        }
    }
}
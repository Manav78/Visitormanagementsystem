using System;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace Visitormanagementsystem
{
    public partial class ReceptionDashboard : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["role"] == null || Session["role"].ToString() != "Receptionist")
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
                 
                lblTotal.Text = new MySqlCommand(
                    "SELECT COUNT(*) FROM Visits", con
                ).ExecuteScalar().ToString();
                 
                lblToday.Text = new MySqlCommand(
                    "SELECT COUNT(*) FROM Visits WHERE DATE(CheckInTime)=CURDATE()", con
                ).ExecuteScalar().ToString();


                lblPending.Text = new MySqlCommand(
             "SELECT COUNT(*) FROM Visits WHERE LOWER(TRIM(Status))='pending'", con
         ).ExecuteScalar().ToString();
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
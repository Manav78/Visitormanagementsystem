using System;
using MySql.Data.MySqlClient;
using System.Configuration;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Visitormanagementsystem
{
    public partial class ReceptionViewVisitors : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check
            if (Session["role"] == null || Session["role"].ToString() != "Receptionist")
            {
                Response.Redirect("Landpage.aspx");
                return;
            }

            lblAdmin.Text = Session["user"].ToString();

            if (!IsPostBack)
            {
                string filter = Request.QueryString["filter"];

                if (!string.IsNullOrEmpty(filter))
                    ApplyFilter(filter);
                else
                    LoadData();
            }
        }

        // Main Data Loading Method
        void LoadData(string condition = "")
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                string query = @"SELECT v.VisitID, vi.FullName, vi.PhoneNumber,
                                 v.Purpose, v.WhomToMeet, v.Status,
                                 v.CheckInTime, v.CheckOutTime
                                 FROM Visits v
                                 INNER JOIN Visitors vi ON v.VisitorID = vi.VisitorID ";

                if (!string.IsNullOrEmpty(condition))
                    query += " WHERE " + condition;

                query += " ORDER BY v.VisitID DESC";

                MySqlDataAdapter da = new MySqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // Dashboard/QueryString Filter Logic
        void ApplyFilter(string filter)
        {
            switch (filter.ToLower())
            {
                case "today":
                    LoadData("DATE(v.CheckInTime)=CURDATE()");
                    break;
                case "pending":
                    LoadData("LOWER(TRIM(v.Status))='pending'");
                    break;
                case "approved":
                    LoadData("LOWER(TRIM(v.Status))='approved'");
                    break;
                case "rejected": // Added Rejected Filter
                    LoadData("LOWER(TRIM(v.Status))='rejected'");
                    break;
                default:
                    LoadData();
                    break;
            }
        }

        // Filter Button Clicks
        protected void btnTotal_Click(object sender, EventArgs e) => LoadData();
        protected void btnToday_Click(object sender, EventArgs e) => LoadData("DATE(v.CheckInTime)=CURDATE()");
        protected void btnPending_Click(object sender, EventArgs e) => LoadData("LOWER(TRIM(v.Status))='pending'");
        protected void btnApproved_Click(object sender, EventArgs e) => LoadData("LOWER(TRIM(v.Status))='approved'");


        // Added Rejected Button Click Handler
        protected void btnRejectedFilter_Click(object sender, EventArgs e)
        {
            LoadData("LOWER(TRIM(v.Status))='rejected'");
        }

        // Search Logic
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                string query = @"SELECT v.VisitID, vi.FullName, vi.PhoneNumber,
                                 v.Purpose, v.WhomToMeet, v.Status,
                                 v.CheckInTime, v.CheckOutTime
                                 FROM Visits v
                                 INNER JOIN Visitors vi ON v.VisitorID = vi.VisitorID
                                 WHERE vi.FullName LIKE @search OR vi.PhoneNumber LIKE @search";

                MySqlCommand cmd = new MySqlCommand(query, con);
                cmd.Parameters.AddWithValue("@search", "%" + txtSearch.Text.Trim() + "%");

                MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadData();
        }

        // Grid Actions (Checkout and Print)
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            int visitId = Convert.ToInt32(GridView1.DataKeys[index].Value);

            if (e.CommandName == "Checkout")
            {
                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    con.Open();
                    string query = "UPDATE Visits SET Status='Checked Out', CheckOutTime=NOW() WHERE VisitID=@id";
                    MySqlCommand cmd = new MySqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", visitId);
                    cmd.ExecuteNonQuery();
                }
                LoadData();
            }
            else if (e.CommandName == "Print")
            {
                Response.Redirect("PrintPass.aspx?id=" + visitId);
            }
        }

        // GridRow Styling (Colors for Dark Theme)
        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();

                // Colors adjusted for better visibility on dark backgrounds
                if (status == "Approved")
                    e.Row.Cells[7].ForeColor = System.Drawing.Color.LightGreen;
                else if (status == "Pending")
                    e.Row.Cells[7].ForeColor = System.Drawing.Color.Gold;
                else if (status == "Checked Out")
                    e.Row.Cells[7].ForeColor = System.Drawing.Color.LightSkyBlue;
                else if (status == "Rejected")
                    e.Row.Cells[7].ForeColor = System.Drawing.Color.LightPink;

                // Disable Checkout button if already checked out or rejected
                Button btnCheck = (Button)e.Row.FindControl("btnCheckout");
                if (status == "Checked Out" || status == "Rejected" || status == "Pending")
                {
                    if (btnCheck != null) btnCheck.Enabled = false;
                }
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
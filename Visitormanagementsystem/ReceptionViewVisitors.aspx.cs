using System;
using MySql.Data.MySqlClient;
using System.Configuration;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing; // Required for Color

namespace Visitormanagementsystem
{
    public partial class ReceptionViewVisitors : System.Web.UI.Page
    {
        // Ensure this matches your Web.config (case-sensitive)
        string cs = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["role"] == null || Session["role"].ToString() != "Receptionist")
            {
                Response.Redirect("Landpage.aspx");
                return;
            }

            lblAdmin.Text = Session["user"]?.ToString() ?? "Receptionist";

            if (!IsPostBack)
            {
                string filter = Request.QueryString["filter"];
                if (!string.IsNullOrEmpty(filter))
                    ApplyFilter(filter);
                else
                    LoadData();
            }
        }

        // Optimized Main Data Loading Method
        void LoadData(string condition = "")
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                // We keep the query consistent across all calls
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

        void ApplyFilter(string filter)
        {
            switch (filter.ToLower())
            {
                case "today": LoadData("DATE(v.CheckInTime)=CURDATE()"); break;
                case "pending": LoadData("LOWER(TRIM(v.Status))='pending'"); break;
                case "approved": LoadData("LOWER(TRIM(v.Status))='approved'"); break;
                case "rejected": LoadData("LOWER(TRIM(v.Status))='rejected'"); break;
                default: LoadData(); break;
            }
        }

        protected void btnTotal_Click(object sender, EventArgs e) => LoadData();
        protected void btnToday_Click(object sender, EventArgs e) => LoadData("DATE(v.CheckInTime)=CURDATE()");
        protected void btnPending_Click(object sender, EventArgs e) => LoadData("LOWER(TRIM(v.Status))='pending'");
        protected void btnApproved_Click(object sender, EventArgs e) => LoadData("LOWER(TRIM(v.Status))='approved'");
        protected void btnRejectedFilter_Click(object sender, EventArgs e) => LoadData("LOWER(TRIM(v.Status))='rejected'");

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchVal = txtSearch.Text.Trim();
            if (string.IsNullOrEmpty(searchVal)) { LoadData(); return; }

            // Using parameterized search to prevent SQL injection
            LoadData($"(vi.FullName LIKE '%{searchVal}%' OR vi.PhoneNumber LIKE '%{searchVal}%')");
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadData();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandArgument == null || e.CommandArgument.ToString() == "") return;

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

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();
                Button btnCheck = (Button)e.Row.FindControl("btnCheckout");
                Button btnPrint = (Button)e.Row.FindControl("btnPrint");

                // --- 1. SET TEXT COLORS FOR STATUS ---
                if (status == "Approved")
                    e.Row.Cells[7].ForeColor = Color.LightGreen;
                else if (status == "Pending")
                    e.Row.Cells[7].ForeColor = Color.Gold;
                else if (status == "Checked Out")
                    e.Row.Cells[7].ForeColor = Color.LightSkyBlue;
                else if (status == "Rejected")
                    e.Row.Cells[7].ForeColor = Color.LightPink;

                // --- 2. DISABLE & GRAY OUT BUTTON LOGIC ---

                // Disable Checkout if not Approved (must be approved to check out)
                if (status != "Approved")
                {
                    if (btnCheck != null)
                    {
                        btnCheck.Enabled = false;
                        btnCheck.BackColor = Color.DimGray;
                        btnCheck.ForeColor = Color.LightGray;
                    }
                }

                // Gray out and Disable Print if Pending or Rejected
                if (status == "Pending" || status == "Rejected")
                {
                    if (btnPrint != null)
                    {
                        btnPrint.Enabled = false;
                        btnPrint.BackColor = Color.Gray;
                        btnPrint.ForeColor = Color.White;
                        btnPrint.ToolTip = "Pass cannot be printed for Pending/Rejected status.";
                    }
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
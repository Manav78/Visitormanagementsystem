using System;
using MySql.Data.MySqlClient;
using System.Configuration;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Visitormanagementsystem
{
    public partial class ViewVisitors : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["Myconn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["role"] == null)
            {
                Response.Redirect("Landpage.aspx");
                return;
            }

            lblAdmin.Text = Session["user"].ToString();

            if (!IsPostBack)
            {
                string filter = Request.QueryString["filter"];

                if (!string.IsNullOrEmpty(filter))
                    ApplyDashboardFilter(filter);
                else
                    LoadData();
            }
        }

        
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


        void ApplyDashboardFilter(string filter)
        {
            switch (filter.ToLower())
            {
                case "today":
                    LoadData("DATE(v.CheckInTime) = CURDATE()");
                    break;

                case "pending":
                    LoadData("v.Status = 'Pending'");
                    break;

                case "approved":
                    LoadData("v.Status = 'Approved'");
                    break;

                // Add this case
                case "rejected":
                    LoadData("v.Status = 'Rejected'");
                    break;

                default:
                    LoadData();
                    break;
            }
        }


        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            int visitId = Convert.ToInt32(GridView1.DataKeys[index].Value);

            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                string query = "";
                string message = "";

                if (e.CommandName == "Approve")
                {
                    query = "UPDATE Visits SET Status='Approved' WHERE VisitID=@id";
                    message = "Visitor Approved!";
                }
                else if (e.CommandName == "Reject")
                {
                    query = "UPDATE Visits SET Status='Rejected' WHERE VisitID=@id";
                    message = "Visitor Rejected!";
                }
                else if (e.CommandName == "Checkout")
                {
                    query = "UPDATE Visits SET Status='Checked Out', CheckOutTime = NOW() WHERE VisitID=@id";
                    message = "Visitor Checked Out!";
                }
                else if (e.CommandName == "Print")
                {
                    Response.Redirect("PrintPass.aspx?id=" + visitId);
                    return;
                }

                if (query != "")
                {
                    MySqlCommand cmd = new MySqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", visitId);
                    cmd.ExecuteNonQuery();

                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "msg", "alert('" + message + "');", true);
                }
            }

            LoadData(); // refresh
        }

      
        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();
                object checkoutObj = DataBinder.Eval(e.Row.DataItem, "CheckOutTime");

                
                if (status == "Approved")
                    e.Row.Cells[5].ForeColor = System.Drawing.Color.Green;
                else if (status == "Rejected")
                    e.Row.Cells[5].ForeColor = System.Drawing.Color.Red;
                else if (status == "Checked Out")
                    e.Row.Cells[5].ForeColor = System.Drawing.Color.Blue;
                else
                    e.Row.Cells[5].ForeColor = System.Drawing.Color.Orange;

                Button btnCheckout = (Button)e.Row.FindControl("btnCheckout");
                Button btnApprove = (Button)e.Row.FindControl("btnapprove");
                Button btnReject = (Button)e.Row.FindControl("btnreject");
                Button btnPrint = (Button)e.Row.FindControl("btnPrint");

                
                if (status == "Pending" || status == "Rejected")
                {
                    if (btnCheckout != null) btnCheckout.Enabled = false;
                    if (btnPrint != null) btnPrint.Enabled = false;
                    btnPrint.BackColor = System.Drawing.Color.Gray;
                }

                if (status == "Approved")
                {
                    if (btnCheckout != null) btnCheckout.Enabled = true;
                    if (btnPrint != null) btnPrint.Enabled = true;
                }

                if (checkoutObj != DBNull.Value)
                {
                    if (btnCheckout != null)
                    {
                        btnCheckout.Text = "Done";
                        btnCheckout.Enabled = false;
                    }

                    if (btnApprove != null) btnApprove.Enabled = false;
                    if (btnReject != null) btnReject.Enabled = false;
                }
            }
        }

        
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                string q = @"SELECT v.VisitID, vi.FullName, vi.PhoneNumber,
                             v.Purpose, v.WhomToMeet, v.Status,
                             v.CheckInTime, v.CheckOutTime
                             FROM Visits v
                             INNER JOIN Visitors vi ON v.VisitorID = vi.VisitorID
                             WHERE vi.FullName LIKE @search 
                             OR vi.PhoneNumber LIKE @search";

                MySqlCommand cmd = new MySqlCommand(q, con);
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

       
        protected void btnTotal_Click(object sender, EventArgs e)
        {
            LoadData();
        }

        protected void btnToday_Click(object sender, EventArgs e)
        {
            LoadData("DATE(v.CheckInTime) = CURDATE()");
        }

        protected void btnPending_Click(object sender, EventArgs e)
        {
            LoadData("v.Status = 'Pending'");
        }

        protected void btnApproved_Click(object sender, EventArgs e)
        {
            LoadData("v.Status = 'Approved'");
        }
        protected void btnRejectedFilter_Click(object sender, EventArgs e)
        {
            LoadData("v.Status = 'Rejected'");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("LoginRegi.aspx");
        }
    }
}
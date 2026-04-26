using System;
using System.IO;
using System.Web.UI;
using MySql.Data.MySqlClient;
using System.Configuration;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;

namespace Visitormanagementsystem
{
    public partial class ReceptionVisitorEntry : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["Myconn"].ConnectionString;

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
                BindEmployees();
            }
        }

        private void BindEmployees()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                try
                {
                    string query = "SELECT FullName FROM Users WHERE Role='Employee' ORDER BY FullName ASC";
                    MySqlCommand cmd = new MySqlCommand(query, con);
                    con.Open();

                    ddlWhomToMeet.DataSource = cmd.ExecuteReader();
                    ddlWhomToMeet.DataTextField = "FullName";
                    ddlWhomToMeet.DataValueField = "FullName";
                    ddlWhomToMeet.DataBind();
                }
                catch (Exception ex)
                {
                    lblError.Text = "Error loading employees: " + ex.Message;
                }
                finally
                {
                    ddlWhomToMeet.Items.Insert(0, new ListItem("-- Select Employee --", ""));
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!ValidateForm()) return;

            string imagePath = SaveImage();
            if (string.IsNullOrEmpty(imagePath)) return;

            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                using (MySqlTransaction trans = con.BeginTransaction())
                {
                    try
                    {
                        string q1 = @"INSERT INTO Visitors (FullName, PhoneNumber, Email, IDProofType, IDProofNumber, Company, Gender, VehicleNumber, Remarks, Photo) 
            VALUES (@n, @p, @e, @type, @id, @comp, @gen, @veh, @rem, @photo)";

                        MySqlCommand cmd1 = new MySqlCommand(q1, con, trans);
                        cmd1.Parameters.AddWithValue("@n", txtName.Text.Trim());
                        cmd1.Parameters.AddWithValue("@p", txtPhone.Text.Trim());
                        cmd1.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
                        cmd1.Parameters.AddWithValue("@type", ddlIDType.SelectedValue);
                        cmd1.Parameters.AddWithValue("@id", txtIDNumber.Text.Trim());
                        cmd1.Parameters.AddWithValue("@comp", txtCompany.Text.Trim());
                        cmd1.Parameters.AddWithValue("@gen", ddlGender.SelectedValue);
                        cmd1.Parameters.AddWithValue("@veh", txtVehicle.Text.Trim());
                        cmd1.Parameters.AddWithValue("@rem", txtRemarks.Text.Trim());
                        cmd1.Parameters.AddWithValue("@photo", imagePath);
                        cmd1.ExecuteNonQuery();

                        long visitorId = cmd1.LastInsertedId;

                        // 2. Insert Visit record
                        string q2 = "INSERT INTO Visits (VisitorID, Purpose, WhomToMeet, CheckInTime, Status) VALUES (@vid,@pur,@meet,NOW(),'Pending')";
                        MySqlCommand cmd2 = new MySqlCommand(q2, con, trans);
                        cmd2.Parameters.AddWithValue("@vid", visitorId);
                        cmd2.Parameters.AddWithValue("@pur", txtPurpose.Text.Trim());
                        cmd2.Parameters.AddWithValue("@meet", ddlWhomToMeet.SelectedValue);
                        cmd2.ExecuteNonQuery();

                        trans.Commit();
                        ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "showSuccessPopup();", true);
                        ClearForm();
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                        lblError.Text = "Database Error: " + ex.Message;
                    }
                }
            }
        }

        private string SaveImage()
        {
            string base64 = hiddenImage.Value;
            if (string.IsNullOrEmpty(base64))
            {
                lblError.Text = "Please capture a photo!";
                return "";
            }

            try
            {
                string folder = Server.MapPath("~/VisitorPhotos/");
                if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);

                byte[] bytes = Convert.FromBase64String(base64.Contains(",") ? base64.Split(',')[1] : base64);
                string fileName = Guid.NewGuid() + ".png";
                File.WriteAllBytes(Path.Combine(folder, fileName), bytes);

                return "VisitorPhotos/" + fileName;
            }
            catch
            {
                lblError.Text = "Image saving failed!";
                return "";
            }
        }

        private bool ValidateForm()
        {
            if (string.IsNullOrWhiteSpace(txtName.Text) || string.IsNullOrWhiteSpace(txtPhone.Text) ||
                string.IsNullOrWhiteSpace(txtEmail.Text) || ddlWhomToMeet.SelectedIndex == 0)
            {
                lblError.Text = "Required fields missing!";
                return false;
            }

            string idNo = txtIDNumber.Text.Trim().ToUpper();
            // Basic format check - strict redaction protocol applied to logic check only
            if (ddlIDType.SelectedValue == "Aadhar" && !Regex.IsMatch(idNo, @"^\d{12}$"))
            {
                lblError.Text = "Invalid ID format.";
                return false;
            }
            return true;
        }

        private void ClearForm()
        {
            txtName.Text = txtPhone.Text = txtEmail.Text = txtCompany.Text = txtVehicle.Text = txtIDNumber.Text = txtPurpose.Text = txtRemarks.Text = "";
            ddlGender.SelectedIndex = ddlIDType.SelectedIndex = ddlWhomToMeet.SelectedIndex = 0;
            hiddenImage.Value = "";
            lblError.Text = "";
            ScriptManager.RegisterStartupScript(this, GetType(), "ClearUI", "if(typeof retakePhoto === 'function'){ retakePhoto(); }", true);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("LoginRegi.aspx");
        }
    }
}
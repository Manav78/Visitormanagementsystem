using System;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace Visitormanagementsystem
{
    public partial class LoginRegi : System.Web.UI.Page
    {
        // Using your specific connection string key from web.config
        string cs = ConfigurationManager.ConnectionStrings["Myconn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblLoginMsg.Text = "";
            }
        }

        // --- View Switching Logic ---

        protected void lnkForgot_Click(object sender, EventArgs e)
        {
            mvLogin.ActiveViewIndex = 1; // Show Forgot Password Form
            lblLoginMsg.Text = "";
        }

        protected void btnBackLogin_Click(object sender, EventArgs e)
        {
            mvLogin.ActiveViewIndex = 0; // Show Login Form
            lblLoginMsg.Text = "";
        }

        // --- Authentication Logic ---

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                try
                {
                    con.Open();
                    string query = "SELECT FullName, Role FROM Users WHERE Email=@email AND PasswordHash=@pass";
                    MySqlCommand cmd = new MySqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@email", txtLoginEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@pass", txtLoginPass.Text.Trim());

                    MySqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        string role = dr["Role"].ToString().Trim();
                        Session["user"] = dr["FullName"].ToString();
                        Session["role"] = role;

                        // Redirect based on role as per your requirements
                        if (role == "Admin")
                        {
                            Response.Redirect("Dashborad.aspx");
                        }
                        else if (role == "Receptionist")
                        {
                            Response.Redirect("ReceptionDashboard.aspx");
                        }
                        else
                        {
                            lblLoginMsg.ForeColor = System.Drawing.Color.Orange;
                            lblLoginMsg.Text = "Access Denied: Role not recognized.";
                        }
                    }
                    else
                    {
                        lblLoginMsg.ForeColor = System.Drawing.Color.FromArgb(239, 68, 68); // Soft Red
                        lblLoginMsg.Text = "Invalid Email or Password!";
                    }
                }
                catch (Exception ex)
                {
                    lblLoginMsg.Text = "Database Error: " + ex.Message;
                }
            }
        }

        // --- Password Reset Logic (Self-Verification) ---

        protected void btnUpdatePass_Click(object sender, EventArgs e)
        {
            string email = txtForgotEmail.Text.Trim();
            string newPass = txtNewPass.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(newPass))
            {
                lblLoginMsg.Text = "Please fill all fields!";
                return;
            }

            using (MySqlConnection con = new MySqlConnection(cs))
            {
                try
                {
                    con.Open();

                    // 1. Verify if the email exists in the system
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email=@email";
                    MySqlCommand checkCmd = new MySqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@email", email);
                    int count = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (count > 0)
                    {
                        // 2. Perform Update (No OTP required, direct database update)
                        string updateQuery = "UPDATE Users SET PasswordHash=@pass WHERE Email=@email";
                        MySqlCommand updateCmd = new MySqlCommand(updateQuery, con);
                        updateCmd.Parameters.AddWithValue("@pass", newPass);
                        updateCmd.Parameters.AddWithValue("@email", email);
                        updateCmd.ExecuteNonQuery();

                        // Reset View to Login and show success message
                        mvLogin.ActiveViewIndex = 0;
                        lblLoginMsg.ForeColor = System.Drawing.Color.FromArgb(34, 197, 94); // Light Green
                        lblLoginMsg.Text = "Password updated successfully! Please sign in.";
                    }
                    else
                    {
                        lblLoginMsg.ForeColor = System.Drawing.Color.FromArgb(239, 68, 68);
                        lblLoginMsg.Text = "Account not found with that email.";
                    }
                }
                catch (Exception ex)
                {
                    lblLoginMsg.Text = "Update Failed: " + ex.Message;
                }
            }
        }
    }
}
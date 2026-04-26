using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace Visitormanagementsystem
{
    public partial class AddUser : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["Myconn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check: Only Admin can access this page
            if (Session["role"] == null || Session["role"].ToString() != "Admin")
            {
                Response.Redirect("Landpage.aspx");
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                lblMsg.Text = "";
                lblError.Text = "";

                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    try
                    {
                        con.Open();

                        // Query remains the same, but we handle the error specifically for email
                        string q = "INSERT INTO Users(FullName, Email, PasswordHash, Role) VALUES(@n,@e,@p,@r)";
                        MySqlCommand cmd = new MySqlCommand(q, con);

                        cmd.Parameters.AddWithValue("@n", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@p", txtPass.Text);
                        cmd.Parameters.AddWithValue("@r", ddlRole.SelectedValue);

                        cmd.ExecuteNonQuery();

                        // Success logic
                        ClientScript.RegisterStartupScript(this.GetType(), "success",
                        @"window.onload = function () { showSuccessPopup();};", true);

                        lblMsg.Text = "User Added Successfully!";

                        // Clear fields
                        txtName.Text = "";
                        txtEmail.Text = "";
                        txtPass.Text = "";
                        ddlRole.SelectedIndex = 0;
                    }
                    catch (MySqlException ex)
                    {
                        // Error 1062 = Duplicate Entry
                        if (ex.Number == 1062)
                        {
                            // Specifically check if the error message contains 'Email'
                            // This assumes your database unique key is on the Email column
                            if (ex.Message.ToLower().Contains("email"))
                            {
                                lblError.Text = "This email is already registered. Please use a different one.";
                            }
                            else
                            {
                                lblError.Text = "A duplicate entry was found.";
                            }
                        }
                        else
                        {
                            lblError.Text = "Database Error: " + ex.Message;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblError.Text = "System Error: " + ex.Message;
                    }
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Completely clear the session
            Session.Clear();
            Session.Abandon();
            Session.RemoveAll();

            // Redirect to Login
            Response.Redirect("LoginRegi.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashborad.aspx");
        }
    }
}
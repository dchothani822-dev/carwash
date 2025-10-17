using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace carwash
{
    public partial class WebForm8 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["carwash"].ConnectionString;
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            conn = new SqlConnection(s);
            conn.Open();
        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            getcon();
                              


            cmd = new SqlCommand("SELECT COUNT(*) FROM users WHERE email='" + txtUsername.Text + "' AND password='" + txtPassword.Text + "'", conn);
            int userCount = Convert.ToInt32(cmd.ExecuteScalar());

            if (userCount > 0)
            {
                Session["user"] = txtUsername.Text;
                HttpCookie userCookie = new HttpCookie("userEmail", txtUsername.Text);
                userCookie.Expires = DateTime.Now.AddHours(1);
                Response.Cookies.Add(userCookie);

                Response.Redirect("home.aspx");
            }
            else
            {
                lblError.Text = "Invalid Email or Password!";
            }

            
        }
    }
    }

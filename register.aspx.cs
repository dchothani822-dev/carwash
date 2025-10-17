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
    public partial class WebForm9 : System.Web.UI.Page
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
        void clear()
        {
            txtUsername.Text = "";
            txtEmail.Text = "";
            txtContactNo.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            getcon();
            cmd = new SqlCommand("INSERT INTO Users(Uname,email,contect_no,password) VALUES('" + txtUsername.Text + "','" + txtEmail.Text + "','" + txtContactNo.Text + "','" + txtPassword.Text + "')", conn);
            int i = cmd.ExecuteNonQuery();
            if (i > 0)
            {
                lblMessage.Text = "Registration successful!";
                clear();
            }
            conn.Close();
        }


    }
}

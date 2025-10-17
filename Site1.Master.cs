using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace carwash
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                CheckUserLoginStatus();
            }
        }

        private void CheckUserLoginStatus()
        {
            string username = "";

            // Check session first, then cookies
            if (Session["user"] != null)
            {
                username = Session["user"].ToString();
            }
            else if (Request.Cookies["userEmail"] != null)
            {
                username = Request.Cookies["userEmail"].Value;
                // Restore session from cookie
                Session["user"] = username;
            }

            if (!string.IsNullOrEmpty(username))
            {
                // User is logged in
                lnkLogin.Visible = false;
                lnkLogout.Visible = true;

                // Show username (optional)
                lblUsername.Text = username;
                liUsername.Visible = true;
            }
            else
            {
                // User is not logged in
                lnkLogin.Visible = true;
                lnkLogout.Visible = false;
                liUsername.Visible = false;
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            // Clear session
            Session["user"] = null;
            Session.Clear();
            Session.Abandon();

            // Clear cookies
            if (Request.Cookies["userEmail"] != null)
            {
                HttpCookie userCookie = new HttpCookie("userEmail");
                userCookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(userCookie);
            }

            // Redirect to home page
            Response.Redirect("home.aspx");
        }
    }
}
using System;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Xml;

namespace CSE445_Assignment5_Hadley
{
    public partial class LoginWindow : UserControl
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUsername.Text.Trim();
            string pass = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(user) || string.IsNullOrEmpty(pass))
            {
                lblMessage.Text = "Please enter username and password.";
                return;
            }

            // Hash the entered password
            string hashedPassword = CryptoUtils.ComputeSHA256(pass);

            // Try Staff authentication first
            if (AuthenticateStaff(user, hashedPassword))
            {
                Session["Username"] = user;
                Session["Role"] = "Staff";
                RedirectAfterLogin();
                return;
            }

            // Try Member authentication
            if (AuthenticateMember(user, hashedPassword))
            {
                Session["Username"] = user;
                Session["Role"] = "Member";
                RedirectAfterLogin();
                return;
            }

            lblMessage.Text = "Invalid username or password.";
        }

        private bool AuthenticateStaff(string username, string hashedPassword)
        {
            try
            {
                string xmlPath = Server.MapPath("~/App_Data/Staff.xml");
                
                if (!File.Exists(xmlPath))
                    return false;

                XmlDocument doc = new XmlDocument();
                doc.Load(xmlPath);

                XmlNode staffNode = doc.SelectSingleNode($"//StaffMember[Username='{username}' and PasswordHash='{hashedPassword}']");
                
                return staffNode != null;
            }
            catch
            {
                return false;
            }
        }

        private bool AuthenticateMember(string username, string hashedPassword)
        {
            try
            {
                string xmlPath = Server.MapPath("~/App_Data/Member.xml");
                
                if (!File.Exists(xmlPath))
                    return false;

                XmlDocument doc = new XmlDocument();
                doc.Load(xmlPath);

                XmlNode memberNode = doc.SelectSingleNode($"//Member[Username='{username}' and PasswordHash='{hashedPassword}']");
                
                return memberNode != null;
            }
            catch
            {
                return false;
            }
        }

        private void RedirectAfterLogin()
        {
            string returnUrl = Request.QueryString["ReturnUrl"];
            if (string.IsNullOrEmpty(returnUrl) || !returnUrl.StartsWith("~/"))
                returnUrl = "~/Default.aspx";

            Response.Redirect(returnUrl);
        }
    }
}
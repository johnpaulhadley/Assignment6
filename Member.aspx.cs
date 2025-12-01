using System;
using System.IO;
using System.Web.UI;
using System.Xml;

namespace CSE445_Assignment5_Hadley
{
    public partial class Member : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"]?.ToString() != "Member")
            {
                // Build ReturnUrl so login sends them back here
                string returnUrl = "~/Member.aspx";
                Response.Redirect("~/Login.aspx?ReturnUrl=" + Server.UrlEncode(returnUrl));
                return;
            }

            if (!IsPostBack)
            {
                LoadMemberProfile();
            }
        }

        private void LoadMemberProfile()
        {
            try
            {
                string username = Session["Username"]?.ToString();
                if (string.IsNullOrEmpty(username))
                    return;

                string xmlPath = Server.MapPath("~/App_Data/Member.xml");
                
                if (!File.Exists(xmlPath))
                {
                    lblUsername.Text = username;
                    lblProfileUsername.Text = username;
                    lblFullName.Text = "N/A";
                    lblEmail.Text = "N/A";
                    lblDateCreated.Text = "N/A";
                    return;
                }

                XmlDocument doc = new XmlDocument();
                doc.Load(xmlPath);

                XmlNode memberNode = doc.SelectSingleNode($"//Member[Username='{username}']");
                
                if (memberNode != null)
                {
                    lblUsername.Text = username;
                    lblProfileUsername.Text = username;
                    
                    XmlNode fullNameNode = memberNode.SelectSingleNode("FullName");
                    lblFullName.Text = fullNameNode != null ? fullNameNode.InnerText : "N/A";
                    
                    XmlNode emailNode = memberNode.SelectSingleNode("Email");
                    lblEmail.Text = emailNode != null ? emailNode.InnerText : "N/A";
                    
                    XmlNode dateNode = memberNode.SelectSingleNode("DateCreated");
                    if (dateNode != null && DateTime.TryParse(dateNode.InnerText, out DateTime created))
                    {
                        lblDateCreated.Text = created.ToString("MMMM dd, yyyy");
                    }
                    else
                    {
                        lblDateCreated.Text = "N/A";
                    }
                }
                else
                {
                    lblUsername.Text = username;
                    lblProfileUsername.Text = username;
                    lblFullName.Text = "Profile not found";
                    lblEmail.Text = "Profile not found";
                    lblDateCreated.Text = "N/A";
                }
            }
            catch (Exception ex)
            {
                lblUsername.Text = Session["Username"]?.ToString() ?? "Unknown";
                lblProfileUsername.Text = "Error loading profile";
                lblFullName.Text = "Error: " + ex.Message;
                lblEmail.Text = "N/A";
                lblDateCreated.Text = "N/A";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("~/Default.aspx");
        }
    }
}
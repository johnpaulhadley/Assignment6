using System;
using System.IO;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Xml;

namespace CSE445_Assignment5_Hadley
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerateCaptcha();
            }
        }

        // Generate random CAPTCHA code
        private void GenerateCaptcha()
        {
            Random random = new Random();
            string captcha = "";
            for (int i = 0; i < 6; i++)
            {
                captcha += random.Next(0, 10).ToString();
            }
            lblCaptcha.Text = captcha;
            Session["CaptchaCode"] = captcha;
        }

        protected void btnRefreshCaptcha_Click(object sender, EventArgs e)
        {
            GenerateCaptcha();
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Clear previous messages
            pnlMessage.Visible = false;

            // Validate all fields
            if (!ValidateRegistration())
            {
                return;
            }

            // Register the user
            try
            {
                string xmlPath = Server.MapPath("~/App_Data/Member.xml");

                // Load existing XML or create new
                XmlDocument doc = new XmlDocument();
                if (File.Exists(xmlPath))
                {
                    doc.Load(xmlPath);
                }
                else
                {
                    // Create new XML structure
                    XmlDeclaration xmlDeclaration = doc.CreateXmlDeclaration("1.0", "utf-8", null);
                    doc.AppendChild(xmlDeclaration);
                    XmlElement root = doc.CreateElement("Members");
                    doc.AppendChild(root);
                }

                // Check if username already exists
                XmlNode existingUser = doc.SelectSingleNode($"//Member[Username='{txtUsername.Text.Trim()}']");
                if (existingUser != null)
                {
                    ShowMessage("Username already exists. Please choose a different username.", "error");
                    return;
                }

                // Check if email already exists
                XmlNode existingEmail = doc.SelectSingleNode($"//Member[Email='{txtEmail.Text.Trim()}']");
                if (existingEmail != null)
                {
                    ShowMessage("Email already registered. Please use a different email.", "error");
                    return;
                }

                // Hash the password using CryptoUtils
                string hashedPassword = CryptoUtils.ComputeSHA256(txtPassword.Text);

                // Create new member element
                XmlElement newMember = doc.CreateElement("Member");

                XmlElement username = doc.CreateElement("Username");
                username.InnerText = txtUsername.Text.Trim();
                newMember.AppendChild(username);

                XmlElement passwordHash = doc.CreateElement("PasswordHash");
                passwordHash.InnerText = hashedPassword;
                newMember.AppendChild(passwordHash);

                XmlElement email = doc.CreateElement("Email");
                email.InnerText = txtEmail.Text.Trim();
                newMember.AppendChild(email);

                XmlElement fullName = doc.CreateElement("FullName");
                fullName.InnerText = txtFullName.Text.Trim();
                newMember.AppendChild(fullName);

                XmlElement dateCreated = doc.CreateElement("DateCreated");
                dateCreated.InnerText = DateTime.UtcNow.ToString("o");
                newMember.AppendChild(dateCreated);

                // Add to document
                doc.DocumentElement.AppendChild(newMember);

                // Save to file
                doc.Save(xmlPath);

                // Success message
                ShowMessage("Registration successful! You can now log in with your credentials.", "success");

                // Clear form
                ClearForm();

                // Optionally redirect to login after a delay
                Response.AddHeader("REFRESH", "3;URL=Login.aspx");
            }
            catch (Exception ex)
            {
                ShowMessage("Error during registration: " + ex.Message, "error");
            }
        }

        private bool ValidateRegistration()
        {
            // Check for empty fields
            if (string.IsNullOrWhiteSpace(txtUsername.Text))
            {
                ShowMessage("Username is required.", "error");
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtFullName.Text))
            {
                ShowMessage("Full name is required.", "error");
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtEmail.Text))
            {
                ShowMessage("Email is required.", "error");
                return false;
            }

            if (string.IsNullOrWhiteSpace(txtPassword.Text))
            {
                ShowMessage("Password is required.", "error");
                return false;
            }

            // Validate email format
            if (!IsValidEmail(txtEmail.Text.Trim()))
            {
                ShowMessage("Please enter a valid email address.", "error");
                return false;
            }

            // Validate password strength
            if (!IsStrongPassword(txtPassword.Text))
            {
                ShowMessage("Password does not meet the requirements. Please use at least 8 characters with uppercase, lowercase, number, and special character.", "error");
                return false;
            }

            // Check password confirmation
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                ShowMessage("Passwords do not match.", "error");
                return false;
            }

            // Validate CAPTCHA
            if (string.IsNullOrWhiteSpace(txtCaptcha.Text))
            {
                ShowMessage("Please enter the verification code.", "error");
                return false;
            }

            if (Session["CaptchaCode"] == null || txtCaptcha.Text.Trim() != Session["CaptchaCode"].ToString())
            {
                ShowMessage("Verification code is incorrect.", "error");
                GenerateCaptcha(); // Generate new captcha
                txtCaptcha.Text = "";
                return false;
            }

            return true;
        }

        private bool IsValidEmail(string email)
        {
            try
            {
                var addr = new System.Net.Mail.MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false;
            }
        }

        private bool IsStrongPassword(string password)
        {
            // At least 8 characters
            if (password.Length < 8)
                return false;

            // Contains uppercase
            if (!Regex.IsMatch(password, @"[A-Z]"))
                return false;

            // Contains lowercase
            if (!Regex.IsMatch(password, @"[a-z]"))
                return false;

            // Contains digit
            if (!Regex.IsMatch(password, @"[0-9]"))
                return false;

            // Contains special character
            if (!Regex.IsMatch(password, @"[!@#$%^&*()_+\-=\[\]{};':""\\|,.<>\/?]"))
                return false;

            return true;
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass = "message " + type;
            pnlMessage.Controls.Clear();
            pnlMessage.Controls.Add(new LiteralControl(message));
        }

        private void ClearForm()
        {
            txtUsername.Text = "";
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            txtCaptcha.Text = "";
            GenerateCaptcha();
        }
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RealEstate
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                string name = txtName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string subject = ddlSubject.SelectedValue;
                string message = txtMessage.Text.Trim();

                // Validate required fields
                if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(message))
                {
                    ShowMessage("Please fill in all required fields.", "danger");
                    return;
                }

                // Send email to property owner/company
                SendInquiryEmail(name, email, phone, subject, message);

                // Send confirmation email to customer
                SendConfirmationEmail(name, email);

                ShowMessage($"Thank you, {name}! Your inquiry has been sent successfully. We'll contact you soon at {email}.", "success");
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("Sorry, there was an error sending your message. Please try again later.", "danger");
                // Log the error in a real application
                System.Diagnostics.Debug.WriteLine($"Contact form error: {ex.Message}");
            }
        }

        private void SendInquiryEmail(string name, string email, string phone, string subject, string message)
        {
            // Email configuration - Update these with your actual email settings
            string smtpServer = "smtp.gmail.com"; // Change to your SMTP server
            int smtpPort = 587;
            string smtpUsername = "sanjaygogiya.mca21@scet.ac.in"; // Change to your email
            string smtpPassword = "vsqa zlrb nqqn aprf"; // Change to your app password
            string toEmail = "sanjaygogiya888@gmail.com"; // Property owner's email

            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(smtpUsername, "Elite Real Estate Website");
                mail.To.Add(toEmail);
                mail.Subject = $"New Property Inquiry - {subject}";
                mail.IsBodyHtml = true;

                // Create professional email body
                string emailBody = $@"
                <html>
                <body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>
                    <div style='max-width: 600px; margin: 0 auto; padding: 20px;'>
                        <h2 style='color: #2c3e50; border-bottom: 3px solid #3498db; padding-bottom: 10px;'>
                            New Property Inquiry
                        </h2>
                        
                        <div style='background: #f8f9fa; padding: 20px; border-radius: 8px; margin: 20px 0;'>
                            <h3 style='color: #34495e; margin-top: 0;'>Contact Details:</h3>
                            <p><strong>Name:</strong> {name}</p>
                            <p><strong>Email:</strong> {email}</p>
                            <p><strong>Phone:</strong> {phone}</p>
                            <p><strong>Subject:</strong> {subject}</p>
                        </div>
                        
                        <div style='background: white; padding: 20px; border: 1px solid #ddd; border-radius: 8px;'>
                            <h3 style='color: #34495e; margin-top: 0;'>Message:</h3>
                            <p style='white-space: pre-wrap;'>{message}</p>
                        </div>
                        
                        <div style='margin-top: 30px; padding-top: 20px; border-top: 1px solid #eee;'>
                            <p style='color: #666; font-size: 0.9em;'>
                                This inquiry was sent from the Elite Real Estate website contact form.
                                <br>Please respond to the customer at: {email}
                            </p>
                        </div>
                    </div>
                </body>
                </html>";

                mail.Body = emailBody;

                using (SmtpClient smtp = new SmtpClient(smtpServer, smtpPort))
                {
                    smtp.Credentials = new NetworkCredential(smtpUsername, smtpPassword);
                    smtp.EnableSsl = true;
                    smtp.Send(mail);
                }
            }
        }

        private void SendConfirmationEmail(string name, string email)
        {
            string smtpServer = "smtp.gmail.com";
            int smtpPort = 587;
            string smtpUsername = "sanjaygogiya.mca21@scet.ac.in"; // Change to your email
            string smtpPassword = "vsqa zlrb nqqn aprf"; // Change to your app password

            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(smtpUsername, "Elite Real Estate");
                mail.To.Add(email);
                mail.Subject = "Thank you for your inquiry - Elite Real Estate";
                mail.IsBodyHtml = true;

                string confirmationBody = $@"
                <html>
                <body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>
                    <div style='max-width: 600px; margin: 0 auto; padding: 20px;'>
                        <h2 style='color: #2c3e50; border-bottom: 3px solid #3498db; padding-bottom: 10px;'>
                            Thank You for Your Inquiry!
                        </h2>
                        
                        <p>Dear {name},</p>
                        
                        <p>Thank you for reaching out to Elite Real Estate. We have received your inquiry and our team will review it carefully.</p>
                        
                        <div style='background: #f8f9fa; padding: 20px; border-radius: 8px; margin: 20px 0;'>
                            <h3 style='color: #34495e; margin-top: 0;'>What happens next?</h3>
                            <ul>
                                <li>Our real estate experts will review your inquiry within 24 hours</li>
                                <li>We'll contact you at {email} with detailed information</li>
                                <li>If you're interested in viewing properties, we'll schedule appointments</li>
                                <li>We'll provide personalized recommendations based on your needs</li>
                            </ul>
                        </div>
                        
                        <p>If you have any urgent questions, please don't hesitate to call us at <strong>(555) 123-4567</strong>.</p>
                        
                        <div style='margin-top: 30px; padding-top: 20px; border-top: 1px solid #eee;'>
                            <p style='color: #666; font-size: 0.9em;'>
                                Best regards,<br>
                                <strong>Elite Real Estate Team</strong><br>
                                📞 (555) 123-4567 | 📧 info@eliterealestate.com
                            </p>
                        </div>
                    </div>
                </body>
                </html>";

                mail.Body = confirmationBody;

                using (SmtpClient smtp = new SmtpClient(smtpServer, smtpPort))
                {
                    smtp.Credentials = new NetworkCredential(smtpUsername, smtpPassword);
                    smtp.EnableSsl = true;
                    smtp.Send(mail);
                }
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type} mt-3 d-block";
            lblMessage.Visible = true;
        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtMessage.Text = "";
            ddlSubject.SelectedIndex = 0;
        }
    }
}
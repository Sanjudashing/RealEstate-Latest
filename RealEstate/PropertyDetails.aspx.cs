using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RealEstate.Data;
using RealEstate.Models;

namespace RealEstate
{
    public partial class PropertyDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPropertyDetails();
            }
        }

        private void LoadPropertyDetails()
        {
            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int propertyId))
            {
                Property property = PropertyDataAccess.GetPropertyById(propertyId);

                if (property != null)
                {
                    // Display property details
                    DisplayPropertyDetails(property);
                    
                    // Load related properties
                    LoadRelatedProperties(propertyId);
                    
                    pnlPropertyDetails.Visible = true;
                    pnlNotFound.Visible = false;
                }
                else
                {
                    pnlPropertyDetails.Visible = false;
                    pnlNotFound.Visible = true;
                }
            }
            else
            {
                pnlPropertyDetails.Visible = false;
                pnlNotFound.Visible = true;
            }
        }

        private void DisplayPropertyDetails(Property property)
        {
            // Set page title
            Page.Title = property.Title + " - Property Details";

            // Images
            rptImages.DataSource = property.ImageUrls.Select(url => new { Value = url });
            rptImages.DataBind();

            // Header
            litTitle.Text = property.Title;
            litAddress.Text = property.FullAddress;
            
            if (property.Status == PropertyStatus.ForRent)
            {
                litPrice.Text = $"₹{property.Price:N0}<span class='price-period'>/month</span>";
            }
            else
            {
                litPrice.Text = property.FormattedPrice;
            }

            // Features
            litBedrooms.Text = property.Bedrooms.ToString();
            litBathrooms.Text = property.Bathrooms.ToString();
            litSquareFeet.Text = property.SquareFeet.ToString("N0");
            litYearBuilt.Text = property.YearBuilt.ToString();
            litPropertyType.Text = property.Type.ToString();
            litStatus.Text = property.Status.ToString();

            // Amenities
            pnlGarage.Visible = property.HasGarage;
            pnlPool.Visible = property.HasPool;
            pnlGarden.Visible = property.HasGarden;
            litLotSize.Text = property.LotSize;

            // Description
            litDescription.Text = property.Description;

            // Agent Info
            litAgentName.Text = property.AgentName;
            litAgentPhone.Text = property.AgentPhone;
            litAgentEmail.Text = property.AgentEmail;

            // Summary
            if (property.Status == PropertyStatus.ForRent)
            {
                litSummaryPrice.Text = $"₹{property.Price:N0}/month";
            }
            else
            {
                litSummaryPrice.Text = property.FormattedPrice;
            }
            litSummaryBedrooms.Text = property.Bedrooms.ToString();
            litSummaryBathrooms.Text = property.Bathrooms.ToString();
            litSummarySquareFeet.Text = property.SquareFeet.ToString("N0");
            litSummaryYearBuilt.Text = property.YearBuilt.ToString();
            litSummaryType.Text = property.Type.ToString();
            litSummaryStatus.Text = property.Status.ToString();
        }

        private void LoadRelatedProperties(int propertyId)
        {
            var relatedProperties = PropertyDataAccess.GetRelatedProperties(propertyId, 3);
            rptRelatedProperties.DataSource = relatedProperties;
            rptRelatedProperties.DataBind();
        }

        protected void btnSubmitInquiry_Click(object sender, EventArgs e)
        {
            // In a real application, you would send an email or save to database
            // For now, we'll just show a success message
            
            string name = txtInquiryName.Text;
            string email = txtInquiryEmail.Text;
            string phone = txtInquiryPhone.Text;
            string contactTime = ddlContactTime.SelectedValue;
            string message = txtInquiryMessage.Text;

            // Here you would typically:
            // 1. Send email to the agent
            // 2. Save inquiry to database
            // 3. Send confirmation email to the user

            lblInquiryMessage.Text = $"Thank you, {name}! Your inquiry has been sent successfully. We'll contact you soon.";
            lblInquiryMessage.CssClass = "alert alert-success mt-2 d-block";

            // Clear the form
            txtInquiryName.Text = "";
            txtInquiryEmail.Text = "";
            txtInquiryPhone.Text = "";
            txtInquiryMessage.Text = "";
            ddlContactTime.SelectedIndex = 3;
        }
    }
}


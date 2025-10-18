using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RealEstate.Data;
using RealEstate.Models;

namespace RealEstate
{
    public partial class AddProperty : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default values if needed
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate required fields
                if (string.IsNullOrEmpty(txtTitle.Text.Trim()) ||
                    string.IsNullOrEmpty(ddlType.SelectedValue) ||
                    string.IsNullOrEmpty(txtDescription.Text.Trim()) ||
                    string.IsNullOrEmpty(txtAddress.Text.Trim()) ||
                    string.IsNullOrEmpty(txtCity.Text.Trim()) ||
                    string.IsNullOrEmpty(txtState.Text.Trim()) ||
                    string.IsNullOrEmpty(txtPrice.Text.Trim()) ||
                    string.IsNullOrEmpty(txtImageUrl.Text.Trim()) ||
                    string.IsNullOrEmpty(txtAgentName.Text.Trim()) ||
                    string.IsNullOrEmpty(txtAgentPhone.Text.Trim()) ||
                    string.IsNullOrEmpty(txtAgentEmail.Text.Trim()))
                {
                    ShowMessage("Please fill in all required fields.", "danger");
                    return;
                }

                // Parse price
                if (!decimal.TryParse(txtPrice.Text.Trim(), out decimal price))
                {
                    ShowMessage("Please enter a valid price.", "danger");
                    return;
                }

                // Create new property
                var property = new Property
                {
                    Id = GetNextPropertyId(),
                    Title = txtTitle.Text.Trim(),
                    Description = txtDescription.Text.Trim(),
                    Type = (PropertyType)Enum.Parse(typeof(PropertyType), ddlType.SelectedValue),
                    Address = txtAddress.Text.Trim(),
                    City = txtCity.Text.Trim(),
                    State = txtState.Text.Trim(),
                    ZipCode = txtZipCode.Text.Trim(),
                    Price = price,
                    Status = (PropertyStatus)Enum.Parse(typeof(PropertyStatus), ddlStatus.SelectedValue),
                    ImageUrl = txtImageUrl.Text.Trim(),
                    DateListed = DateTime.Now,
                    AgentName = txtAgentName.Text.Trim(),
                    AgentPhone = txtAgentPhone.Text.Trim(),
                    AgentEmail = txtAgentEmail.Text.Trim(),
                    IsFeatured = chkIsFeatured.Checked,
                    HasGarage = chkHasGarage.Checked,
                    HasPool = chkHasPool.Checked,
                    HasGarden = chkHasGarden.Checked,
                    LotSize = txtLotSize.Text.Trim()
                };

                // Parse numeric fields
                if (int.TryParse(txtBedrooms.Text.Trim(), out int bedrooms))
                    property.Bedrooms = bedrooms;

                if (decimal.TryParse(txtBathrooms.Text.Trim(), out decimal bathrooms))
                    property.Bathrooms = (int)bathrooms;

                if (decimal.TryParse(txtSquareFeet.Text.Trim(), out decimal squareFeet))
                    property.SquareFeet = squareFeet;

                if (int.TryParse(txtYearBuilt.Text.Trim(), out int yearBuilt))
                    property.YearBuilt = yearBuilt;

                // Parse additional images
                if (!string.IsNullOrEmpty(txtAdditionalImages.Text.Trim()))
                {
                    var imageUrls = txtAdditionalImages.Text.Trim().Split('\n');
                    property.ImageUrls = new List<string>();
                    foreach (var url in imageUrls)
                    {
                        var cleanUrl = url.Trim();
                        if (!string.IsNullOrEmpty(cleanUrl))
                        {
                            property.ImageUrls.Add(cleanUrl);
                        }
                    }
                }

                // Save property to JSON file
                PropertyDataAccess.SavePropertyToJson(property);

                // Show success message
                ShowMessage("Property saved successfully!", "success");
                
                // Clear form after successful save
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("Error saving property: " + ex.Message, "danger");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type} mt-3";
            lblMessage.Visible = true;
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            ddlType.SelectedIndex = 0;
            txtDescription.Text = "";
            txtAddress.Text = "";
            txtCity.Text = "";
            txtState.Text = "";
            txtZipCode.Text = "";
            txtPrice.Text = "";
            ddlStatus.SelectedIndex = 0;
            txtBedrooms.Text = "";
            txtBathrooms.Text = "";
            txtSquareFeet.Text = "";
            txtYearBuilt.Text = "";
            txtLotSize.Text = "";
            txtImageUrl.Text = "";
            txtAdditionalImages.Text = "";
            txtAgentName.Text = "";
            txtAgentPhone.Text = "";
            txtAgentEmail.Text = "";
            chkHasGarage.Checked = false;
            chkHasPool.Checked = false;
            chkHasGarden.Checked = false;
            chkIsFeatured.Checked = false;
        }

        private int GetNextPropertyId()
        {
            // Get the highest ID from existing properties and add 1
            var properties = PropertyDataAccess.GetAllProperties();
            if (properties.Count == 0)
                return 1;
            
            return properties.Max(p => p.Id) + 1;
        }
    }
}

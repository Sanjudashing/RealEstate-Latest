using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RealEstate.Data;
using RealEstate.Models;
using System.Web.Services;
using System.Web.Script.Services;

namespace RealEstate
{
    public partial class PropertyList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
				// Ensure we always read fresh data from JSON on first render
				PropertyDataAccess.LoadPropertiesFromJson();
                LoadAllProperties();
            }
        }

        private void LoadAllProperties()
        {
            var properties = PropertyDataAccess.GetAllProperties();
            rptProperties.DataSource = properties;
            rptProperties.DataBind();
            litResultCount.Text = $"Showing {properties.Count} properties";
        }

		[WebMethod]
		[ScriptMethod(ResponseFormat = ResponseFormat.Json)]
		public static List<string> GetLocationSuggestions(string term, int max = 5)
		{
			if (string.IsNullOrWhiteSpace(term)) return new List<string>();
			term = term.Trim().ToLowerInvariant();
			var all = PropertyDataAccess.GetAllProperties();
			var suggestions = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
			foreach (var p in all)
			{
				if (!string.IsNullOrEmpty(p.City) && p.City.ToLowerInvariant().Contains(term)) suggestions.Add(p.City);
				if (!string.IsNullOrEmpty(p.State) && p.State.ToLowerInvariant().Contains(term)) suggestions.Add(p.State);
				if (!string.IsNullOrEmpty(p.ZipCode) && p.ZipCode.ToLowerInvariant().Contains(term)) suggestions.Add(p.ZipCode);
				if (!string.IsNullOrEmpty(p.Address) && p.Address.ToLowerInvariant().Contains(term)) suggestions.Add(p.Address);
				if (suggestions.Count >= max) break;
			}
			return suggestions.Take(max).ToList();
		}

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            SearchProperties();
        }

        private void SearchProperties()
        {
            string searchTerm = txtSearch.Text.Trim();
            PropertyType? type = null;
            PropertyStatus? status = null;
            decimal? minPrice = null;
            decimal? maxPrice = null;
            int? minBedrooms = null;

            // Parse property type
            if (!string.IsNullOrEmpty(ddlPropertyType.SelectedValue))
            {
                if (Enum.TryParse<PropertyType>(ddlPropertyType.SelectedValue, out PropertyType parsedType))
                {
                    type = parsedType;
                }
            }

            // Parse status
            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                if (Enum.TryParse<PropertyStatus>(ddlStatus.SelectedValue, out PropertyStatus parsedStatus))
                {
                    status = parsedStatus;
                }
            }

            // Parse price range from dropdown
            if (!string.IsNullOrEmpty(ddlPriceRange.SelectedValue))
            {
                string[] prices = ddlPriceRange.SelectedValue.Split('-');
                if (prices.Length == 2)
                {
                    if (decimal.TryParse(prices[0], out decimal min))
                    {
                        minPrice = min;
                    }
                    if (decimal.TryParse(prices[1], out decimal max))
                    {
                        maxPrice = max;
                    }
                }
            }

            // Parse bedrooms
            if (!string.IsNullOrEmpty(ddlBedrooms.SelectedValue))
            {
                if (int.TryParse(ddlBedrooms.SelectedValue, out int beds))
                {
                    minBedrooms = beds;
                }
            }

            var properties = PropertyDataAccess.SearchProperties(searchTerm, type, status, minPrice, maxPrice, minBedrooms);
            
            if (properties.Count > 0)
            {
                rptProperties.DataSource = properties;
                rptProperties.DataBind();
                litResultCount.Text = $"Showing {properties.Count} properties";
                pnlNoResults.Visible = false;
            }
            else
            {
                rptProperties.DataSource = null;
                rptProperties.DataBind();
                litResultCount.Text = "No properties found";
                pnlNoResults.Visible = true;
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlPropertyType.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            ddlPriceRange.SelectedIndex = 0;
            ddlBedrooms.SelectedIndex = 0;
            LoadAllProperties();
        }

        protected void ddlSortBy_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Handle sorting - for now just reload all properties
            LoadAllProperties();
        }

        protected void btnViewAll_Click(object sender, EventArgs e)
        {
            LoadAllProperties();
            pnlNoResults.Visible = false;
        }

        protected void rptProperties_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Property property = (Property)e.Item.DataItem;
                Literal litPrice = (Literal)e.Item.FindControl("litPrice");

                if (property.Status == PropertyStatus.ForRent)
                {
                    litPrice.Text = $"₹{property.Price:N0}/month";
                }
                else
                {
                    litPrice.Text = property.FormattedPrice;
                }
            }
        }
    }
}


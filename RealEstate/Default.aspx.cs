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
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeaturedProperties();
            }
        }

        private void LoadFeaturedProperties()
        {
            var featuredProperties = PropertyDataAccess.GetFeaturedProperties();
            rptFeaturedProperties.DataSource = featuredProperties;
            rptFeaturedProperties.DataBind();
        }

        protected void btnHeroSearch_Click(object sender, EventArgs e)
        {
            string location = txtHeroLocation.Text.Trim();
            string type = ddlHeroType.SelectedValue;
            string priceRange = ddlHeroPrice.SelectedValue;

            // Build query string
            string queryString = "?";
            
            if (!string.IsNullOrEmpty(location))
            {
                queryString += $"search={Server.UrlEncode(location)}&";
            }
            
            if (!string.IsNullOrEmpty(type))
            {
                queryString += $"type={type}&";
            }
            
            if (!string.IsNullOrEmpty(priceRange))
            {
                string[] prices = priceRange.Split('-');
                if (prices.Length == 2)
                {
                    queryString += $"minprice={prices[0]}&maxprice={prices[1]}&";
                }
            }

            // Redirect to property list with search parameters
            Response.Redirect("PropertyList.aspx" + queryString.TrimEnd('&', '?'));
        }

        protected void btnQuickSearch_Click(object sender, EventArgs e)
        {
            string location = txtSearchLocation.Text.Trim();
            string type = ddlSearchType.SelectedValue;
            string priceRange = ddlSearchPrice.SelectedValue;

            // Build query string
            string queryString = "?";
            
            if (!string.IsNullOrEmpty(location))
            {
                queryString += $"search={Server.UrlEncode(location)}&";
            }
            
            if (!string.IsNullOrEmpty(type))
            {
                queryString += $"type={type}&";
            }
            
            if (!string.IsNullOrEmpty(priceRange))
            {
                string[] prices = priceRange.Split('-');
                if (prices.Length == 2)
                {
                    queryString += $"minprice={prices[0]}&maxprice={prices[1]}&";
                }
            }

            // Redirect to property list with search parameters
            Response.Redirect("PropertyList.aspx" + queryString.TrimEnd('&', '?'));
        }

        protected void rptFeaturedProperties_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Property property = (Property)e.Item.DataItem;
                Literal litFeaturedPrice = (Literal)e.Item.FindControl("litFeaturedPrice");

                if (property.Status == PropertyStatus.ForRent)
                {
                    litFeaturedPrice.Text = $"₹{property.Price:N0}<span class='price-period'>/month</span>";
                }
                else
                {
                    litFeaturedPrice.Text = property.FormattedPrice;
                }
            }
        }
    }
}
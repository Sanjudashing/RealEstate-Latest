using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace RealEstate.Models
{
    public class Property
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public PropertyType Type { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public string State { get; set; }
        public string ZipCode { get; set; }
        public decimal Price { get; set; }
        public int Bedrooms { get; set; }
        public int Bathrooms { get; set; }
        public decimal SquareFeet { get; set; }
        public int YearBuilt { get; set; }
        public string ImageUrl { get; set; }
        public List<string> ImageUrls { get; set; }
        public bool IsFeatured { get; set; }
        public PropertyStatus Status { get; set; }
        public DateTime DateListed { get; set; }
        public string AgentName { get; set; }
        public string AgentPhone { get; set; }
        public string AgentEmail { get; set; }
        public bool HasGarage { get; set; }
        public bool HasPool { get; set; }
        public bool HasGarden { get; set; }
        public string LotSize { get; set; }

        public Property()
        {
            ImageUrls = new List<string>();
            DateListed = DateTime.Now;
        }

        public string FullAddress => $"{Address}, {City}, {State} {ZipCode}";
        public string FormattedPrice => "₹" + Price.ToString("N0");
    }

    public enum PropertyType
    {
        House,
        Apartment,
        Condo,
        Townhouse,
        Villa,
        Land
    }

    public enum PropertyStatus
    {
        ForSale,
        ForRent,
        Sold,
        Pending
    }
}


using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using Newtonsoft.Json;
using RealEstate.Models;

namespace RealEstate.Data
{
    public class PropertyDataAccess
    {
        private static List<Property> _properties;

        static PropertyDataAccess()
        {
			// Initialize to empty; data will be loaded from JSON only
			_properties = new List<Property>();

			// Attempt to load persisted properties from JSON if available
			LoadPropertiesFromJson();
        }

        public static List<Property> GetAllProperties()
        {
            return _properties.OrderByDescending(p => p.DateListed).ToList();
        }

        public static List<Property> GetFeaturedProperties()
        {
            return _properties.Where(p => p.IsFeatured).OrderByDescending(p => p.DateListed).ToList();
        }

        public static Property GetPropertyById(int id)
        {
            return _properties.FirstOrDefault(p => p.Id == id);
        }

        public static List<Property> SearchProperties(string searchTerm, PropertyType? type = null, PropertyStatus? status = null, decimal? minPrice = null, decimal? maxPrice = null, int? minBedrooms = null)
        {
            var query = _properties.AsQueryable();

            if (!string.IsNullOrEmpty(searchTerm))
            {
                string searchLower = searchTerm.ToLowerInvariant();
                query = query.Where(p => p.Title.ToLowerInvariant().Contains(searchLower) ||
                                        p.Description.ToLowerInvariant().Contains(searchLower) ||
                                        p.City.ToLowerInvariant().Contains(searchLower) ||
                                        p.Address.ToLowerInvariant().Contains(searchLower));
            }

            if (type.HasValue)
            {
                query = query.Where(p => p.Type == type.Value);
            }

            if (status.HasValue)
            {
                query = query.Where(p => p.Status == status.Value);
            }

            if (minPrice.HasValue)
            {
                query = query.Where(p => p.Price >= minPrice.Value);
            }

            if (maxPrice.HasValue)
            {
                query = query.Where(p => p.Price <= maxPrice.Value);
            }

            if (minBedrooms.HasValue)
            {
                query = query.Where(p => p.Bedrooms >= minBedrooms.Value);
            }

            return query.OrderByDescending(p => p.DateListed).ToList();
        }

        public static List<Property> GetRelatedProperties(int propertyId, int count = 3)
        {
            var property = GetPropertyById(propertyId);
            if (property == null) return new List<Property>();

            return _properties
                .Where(p => p.Id != propertyId && p.Type == property.Type && p.Status == PropertyStatus.ForSale)
                .OrderBy(p => Math.Abs(p.Price - property.Price))
                .Take(count)
                .ToList();
        }

        // JSON Storage Methods
        private static string GetJsonFilePath()
        {
			return HttpContext.Current.Server.MapPath("~/PropertyJson/properties.json");
        }

        public static void SavePropertyToJson(Property property)
        {
            try
            {
                var properties = GetAllProperties();
                
                // Check if property already exists (update) or add new
                var existingProperty = properties.FirstOrDefault(p => p.Id == property.Id);
                if (existingProperty != null)
                {
                    // Update existing property
                    var index = properties.FindIndex(p => p.Id == property.Id);
                    properties[index] = property;
                }
                else
                {
                    // Add new property
                    properties.Add(property);
                }

                // Save to JSON file
                var json = JsonConvert.SerializeObject(properties, Formatting.Indented);
                var filePath = GetJsonFilePath();
                
                // Ensure directory exists
                var directory = Path.GetDirectoryName(filePath);
                if (!Directory.Exists(directory))
                {
                    Directory.CreateDirectory(directory);
                }

                File.WriteAllText(filePath, json);
                
                // Update the static list
                _properties = properties;
            }
            catch (Exception ex)
            {
                throw new Exception("Error saving property to JSON: " + ex.Message, ex);
            }
        }

        public static void LoadPropertiesFromJson()
        {
            try
            {
                var filePath = GetJsonFilePath();
                if (File.Exists(filePath))
                {
                    var json = File.ReadAllText(filePath);
                    _properties = JsonConvert.DeserializeObject<List<Property>>(json) ?? new List<Property>();
                }
                else
                {
					// First run: ensure directory exists and persist current in-memory seed to JSON
					var directory = Path.GetDirectoryName(filePath);
					if (!Directory.Exists(directory))
					{
						Directory.CreateDirectory(directory);
					}
					var json = JsonConvert.SerializeObject(_properties ?? new List<Property>(), Formatting.Indented);
					File.WriteAllText(filePath, json);
                }
            }
            catch (Exception ex)
            {
                // If there's an error loading from JSON, keep the static data
                System.Diagnostics.Debug.WriteLine("Error loading properties from JSON: " + ex.Message);
            }
        }

        public static void DeletePropertyFromJson(int propertyId)
        {
            try
            {
                var properties = GetAllProperties();
                properties.RemoveAll(p => p.Id == propertyId);

                var json = JsonConvert.SerializeObject(properties, Formatting.Indented);
                var filePath = GetJsonFilePath();
                File.WriteAllText(filePath, json);
                
                // Update the static list
                _properties = properties;
            }
            catch (Exception ex)
            {
                throw new Exception("Error deleting property from JSON: " + ex.Message, ex);
            }
        }
    }
}


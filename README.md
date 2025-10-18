# Elite Real Estate Website

A comprehensive real estate broker website built with ASP.NET Web Forms, featuring property listings, search functionality, and property details pages.

## 🏠 Features

### 1. **Home Page (Default.aspx)**
- **Hero Section**: Eye-catching banner with call-to-action
- **Quick Search**: Search properties by location, type, and price range
- **Featured Properties**: Display of handpicked premium properties
- **Services Section**: Highlights of company services and benefits

### 2. **Property Listings Page (PropertyList.aspx)**
- **Advanced Search & Filters**:
  - Keyword search (city, address, etc.)
  - Property type filter (House, Apartment, Condo, Townhouse, Villa, Land)
  - Status filter (For Sale, For Rent)
  - Price range filter (min/max)
  - Bedroom count filter
- **Property Cards**: Beautiful card layout with:
  - Property images
  - Status badges (For Sale, For Rent, Sold, Pending)
  - Property type badges
  - Key features (bedrooms, bathrooms, square feet)
  - Property description
  - Price display
  - Quick view button

### 3. **Property Details Page (PropertyDetails.aspx)**
- **Image Carousel**: Multiple property images with navigation
- **Comprehensive Information**:
  - Property title and location
  - Detailed description
  - Property features (bedrooms, bathrooms, square feet, year built)
  - Amenities (garage, pool, garden, lot size)
  - Property type and status
- **Agent Contact Card**: Direct contact information for the listing agent
- **Property Summary**: Quick reference table
- **Related Properties**: Similar properties for comparison
- **Inquiry Form**: Contact form for property inquiries

### 4. **About Page (About.aspx)**
- Company story and mission
- Why choose us section
- Services offered
- Call-to-action buttons

### 5. **Contact Page (Contact.aspx)**
- Contact form with validation
- Office information
- Phone numbers and email addresses
- Office hours
- Subject categories (General, Property Info, Viewing, Listing, Other)

## 🎨 Design Features

- **Modern UI**: Clean, professional design with Bootstrap 5
- **Responsive Layout**: Mobile-friendly design that works on all devices
- **Color Scheme**: Professional purple gradient theme (#667eea to #764ba2)
- **Icons**: Bootstrap Icons for visual enhancement
- **Smooth Animations**: Hover effects and transitions
- **Card-based Layout**: Modern card design for property listings

## 📁 Project Structure

```
RealEstate/
├── Models/
│   └── Property.cs                 # Property model with enums
├── Data/
│   └── PropertyDataAccess.cs      # Data access layer with sample data
├── Content/
│   └── Site.css                    # Custom CSS styling
├── Default.aspx                    # Home page with featured properties
├── PropertyList.aspx              # Property listings with search
├── PropertyDetails.aspx           # Individual property details
├── About.aspx                     # About page
├── Contact.aspx                   # Contact page
├── Site.Master                    # Master page with navigation
└── Web.config                     # Configuration file
```

## 🗄️ Data Model

### Property Class
```csharp
- Id: Unique identifier
- Title: Property name
- Description: Detailed description
- Type: PropertyType enum (House, Apartment, Condo, Townhouse, Villa, Land)
- Address, City, State, ZipCode: Location details
- Price: Property price
- Bedrooms, Bathrooms: Room counts
- SquareFeet: Property size
- YearBuilt: Construction year
- ImageUrl, ImageUrls: Property images
- IsFeatured: Featured property flag
- Status: PropertyStatus enum (ForSale, ForRent, Sold, Pending)
- AgentName, AgentPhone, AgentEmail: Agent contact info
- HasGarage, HasPool, HasGarden: Amenity flags
- LotSize: Lot size information
```

## 🔧 Technologies Used

- **ASP.NET Web Forms**: Server-side web application framework
- **C#**: Programming language
- **Bootstrap 5**: Front-end CSS framework
- **Bootstrap Icons**: Icon library
- **jQuery**: JavaScript library
- **Modernizr**: Feature detection library

## 🚀 Getting Started

### Prerequisites
- Visual Studio 2019 or later
- .NET Framework 4.7.2 or later
- IIS Express (included with Visual Studio)

### Installation

1. **Open the Project**:
   - Open `RealEstate.sln` in Visual Studio

2. **Restore NuGet Packages**:
   - Right-click on the solution
   - Select "Restore NuGet Packages"

3. **Build the Project**:
   - Press `Ctrl+Shift+B` or go to Build > Build Solution

4. **Run the Application**:
   - Press `F5` or click the "IIS Express" button
   - The website will open in your default browser

### Default URL
```
http://localhost:port/
```

## 📝 Sample Data

The application includes 8 sample properties with complete information:
- Luxury Modern Home in Downtown (New York)
- Spacious Family Home with Pool (Los Angeles)
- Modern Downtown Apartment (Chicago)
- Luxury Waterfront Villa (Miami)
- Cozy Starter Home (Austin)
- Downtown Condo for Rent (Seattle)
- Elegant Townhouse (Boston)
- Investment Land Parcel (Phoenix)

## 🎯 Key Functionality

### Search & Filter
- Search by keyword, location, or address
- Filter by property type
- Filter by status (For Sale, For Rent)
- Filter by price range
- Filter by number of bedrooms
- Clear filters option

### Property Display
- Grid layout for property listings
- Card-based design with images
- Status and type badges
- Responsive image display
- Hover effects for better UX

### Property Details
- Full property information
- Multiple image carousel
- Agent contact information
- Related properties suggestion
- Inquiry form for interested buyers

## 🎨 Customization

### Colors
The main color scheme can be customized in `Content/Site.css`:
```css
/* Primary color */
#667eea

/* Secondary color */
#764ba2
```

### Adding Properties
Properties can be added in `Data/PropertyDataAccess.cs` in the static constructor.

### Modifying Navigation
Navigation items can be updated in `Site.Master` in the navbar section.

## 📱 Responsive Design

The website is fully responsive and optimized for:
- Desktop (1920px and above)
- Laptop (1024px - 1919px)
- Tablet (768px - 1023px)
- Mobile (320px - 767px)

## 🔐 Security Considerations

For production deployment, consider:
- Implementing proper authentication
- Adding input validation
- Using HTTPS
- Implementing CAPTCHA for forms
- Adding rate limiting for forms
- Database integration for persistent storage
- Email service integration for notifications

## 📧 Contact Form Integration

The contact form is currently set up for demonstration. For production:
1. Integrate with an email service (SMTP, SendGrid, etc.)
2. Add database storage for inquiries
3. Implement email notifications
4. Add spam protection (CAPTCHA)

## 🌐 Future Enhancements

Potential features to add:
- User authentication and accounts
- Saved searches and favorites
- Property comparison tool
- Virtual tour integration
- Map integration (Google Maps)
- Mortgage calculator
- Blog section
- Agent profiles
- Property analytics dashboard
- Multi-language support

## 📄 License

This project is provided as-is for educational and commercial use.

## 👨‍💻 Development Notes

- The project uses in-memory data for demonstration purposes
- For production, integrate with a database (SQL Server, MySQL, etc.)
- Consider implementing a repository pattern for data access
- Add unit tests for business logic
- Implement logging for debugging and monitoring

## 🆘 Support

For issues or questions:
- Check the code comments for implementation details
- Review the ASP.NET Web Forms documentation
- Consult the Bootstrap 5 documentation for styling

---

**Built with ❤️ using ASP.NET Web Forms**


# Quick Start Guide - Elite Real Estate Website

## 🚀 Getting Started in 5 Minutes

### Step 1: Open the Project
1. Open Visual Studio 2019 or later
2. Go to `File > Open > Project/Solution`
3. Navigate to the project folder and select `RealEstate.sln`

### Step 2: Restore Packages
1. Right-click on the solution in Solution Explorer
2. Select `Restore NuGet Packages`
3. Wait for packages to restore

### Step 3: Build the Project
1. Press `Ctrl + Shift + B` or go to `Build > Build Solution`
2. Wait for the build to complete successfully

### Step 4: Run the Application
1. Press `F5` or click the green "IIS Express" button
2. The website will open in your default browser

### Step 5: Explore the Website
- **Home Page**: View featured properties and quick search
- **Browse Properties**: Click "Browse Properties" to see all listings
- **Search**: Use filters to find specific properties
- **View Details**: Click on any property to see full details
- **Contact**: Fill out the contact form

## 📋 Available Pages

| Page | URL | Description |
|------|-----|-------------|
| Home | `/` | Featured properties and quick search |
| Property List | `/PropertyList.aspx` | All properties with filters |
| Property Details | `/PropertyDetails.aspx?id=1` | Individual property details |
| About | `/About.aspx` | Company information |
| Contact | `/Contact.aspx` | Contact form |

## 🏠 Sample Properties

The website includes 8 sample properties:

1. **Luxury Modern Home** - New York, NY - $850,000
2. **Spacious Family Home** - Los Angeles, CA - $1,250,000
3. **Modern Downtown Apartment** - Chicago, IL - $450,000
4. **Luxury Waterfront Villa** - Miami, FL - $3,500,000
5. **Cozy Starter Home** - Austin, TX - $325,000
6. **Downtown Condo for Rent** - Seattle, WA - $2,500/month
7. **Elegant Townhouse** - Boston, MA - $625,000
8. **Investment Land** - Phoenix, AZ - $450,000

## 🔍 Search Features

### Quick Search (Home Page)
- Location: City, State, or Zip Code
- Property Type: House, Apartment, Condo, etc.
- Price Range: Predefined ranges

### Advanced Search (Property List Page)
- Keyword search
- Property type filter
- Status filter (For Sale/For Rent)
- Price range (min/max)
- Number of bedrooms

## 🎨 Customization

### Change Company Name
1. Open `Site.Master`
2. Find the navbar brand section
3. Change "Elite Real Estate" to your company name

### Change Colors
1. Open `Content/Site.css`
2. Search for color values:
   - `#667eea` (Primary color)
   - `#764ba2` (Secondary color)
3. Replace with your brand colors

### Add Your Properties
1. Open `Data/PropertyDataAccess.cs`
2. Find the `_properties` list
3. Add new `Property` objects with your data

## 📝 Important Files

```
RealEstate/
├── Models/Property.cs              # Property model
├── Data/PropertyDataAccess.cs      # Sample data
├── Default.aspx                    # Home page
├── PropertyList.aspx              # Property listings
├── PropertyDetails.aspx           # Property details
├── Site.Master                    # Master page
└── Content/Site.css               # Custom styles
```

## 🐛 Troubleshooting

### Build Errors
- **Error**: "Could not find assembly"
  - **Solution**: Restore NuGet packages (Step 2)

### Runtime Errors
- **Error**: "Object reference not set to an instance"
  - **Solution**: Clean and rebuild the solution

### Port Already in Use
- **Error**: "Port XXXX is already in use"
  - **Solution**: Change the port in project properties or close other applications using that port

## 🔧 Development Tips

### View Property Details
Navigate to: `http://localhost:port/PropertyDetails.aspx?id=1`
- Change the `id` parameter to view different properties (1-8)

### Test Search Functionality
1. Go to Property List page
2. Enter search criteria
3. Click "Search Properties"
4. Results will filter based on your criteria

### Test Contact Form
1. Go to Contact page
2. Fill out the form
3. Click "Send Message"
4. Success message will appear

## 📱 Testing on Mobile

1. Open the website in your browser
2. Press `F12` to open Developer Tools
3. Click the device toggle button (or press `Ctrl+Shift+M`)
4. Select a mobile device
5. Test the responsive design

## 🎯 Next Steps

1. **Customize Content**: Update company information, contact details
2. **Add Properties**: Add your own property listings
3. **Change Colors**: Update the color scheme to match your brand
4. **Add Logo**: Replace the text logo with your company logo
5. **Database Integration**: Connect to a real database for persistent storage

## 💡 Tips

- Use `Ctrl+F5` to run without debugging (faster)
- Check browser console (F12) for JavaScript errors
- Use Visual Studio's built-in browser for testing
- Test on multiple browsers (Chrome, Firefox, Edge)

## 📞 Need Help?

- Check the main README.md for detailed documentation
- Review the code comments for implementation details
- Consult ASP.NET Web Forms documentation
- Check Bootstrap 5 documentation for styling

---

**Happy Coding! 🎉**


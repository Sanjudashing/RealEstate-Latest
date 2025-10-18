import { useState } from "react";
import { PropertyCard } from "@/components/PropertyCard";
import { Input } from "@/components/ui/input";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { Search, SlidersHorizontal } from "lucide-react";

const allProperties = [
  {
    id: "1",
    title: "Modern Luxury Villa",
    price: 1250000,
    location: "Beverly Hills, CA",
    bedrooms: 5,
    bathrooms: 4,
    area: 4500,
    type: "Villa",
    status: "ForSale" as const,
    image: "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800",
    featured: true,
  },
  {
    id: "2",
    title: "Downtown Penthouse",
    price: 850000,
    location: "New York, NY",
    bedrooms: 3,
    bathrooms: 3,
    area: 2800,
    type: "Apartment",
    status: "ForSale" as const,
    image: "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800",
  },
  {
    id: "3",
    title: "Beachfront Paradise",
    price: 2100000,
    location: "Miami, FL",
    bedrooms: 6,
    bathrooms: 5,
    area: 5200,
    type: "House",
    status: "ForSale" as const,
    image: "https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800",
  },
  {
    id: "4",
    title: "Cozy Downtown Condo",
    price: 425000,
    location: "Seattle, WA",
    bedrooms: 2,
    bathrooms: 2,
    area: 1400,
    type: "Condo",
    status: "ForSale" as const,
    image: "https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800",
  },
  {
    id: "5",
    title: "Suburban Family Home",
    price: 675000,
    location: "Austin, TX",
    bedrooms: 4,
    bathrooms: 3,
    area: 3200,
    type: "House",
    status: "ForSale" as const,
    image: "https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800",
  },
  {
    id: "6",
    title: "Luxury Townhouse",
    price: 950000,
    location: "San Francisco, CA",
    bedrooms: 3,
    bathrooms: 3,
    area: 2500,
    type: "Townhouse",
    status: "ForRent" as const,
    image: "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800",
  },
];

const Properties = () => {
  const [searchTerm, setSearchTerm] = useState("");
  const [propertyType, setPropertyType] = useState("");
  const [status, setStatus] = useState("");
  const [priceRange, setPriceRange] = useState("");
  const [bedrooms, setBedrooms] = useState("");
  const [sortBy, setSortBy] = useState("featured");
  
  return (
    <div className="min-h-screen bg-muted/30">
      {/* Header */}
      <section className="bg-gradient-hero text-white py-16">
        <div className="container mx-auto px-4">
          <h1 className="text-4xl md:text-5xl font-bold mb-4">Property Listings</h1>
          <p className="text-xl text-white/90">Find your perfect property from our extensive collection</p>
        </div>
      </section>
      
      <div className="container mx-auto px-4 py-8">
        <div className="grid grid-cols-1 lg:grid-cols-4 gap-8">
          {/* Filters Sidebar */}
          <aside className="lg:col-span-1">
            <Card className="p-6 sticky top-20">
              <div className="flex items-center gap-2 mb-6">
                <SlidersHorizontal className="h-5 w-5" />
                <h3 className="text-lg font-semibold">Search & Filter</h3>
              </div>
              
              <div className="space-y-4">
                <div>
                  <label className="text-sm font-medium mb-2 block">Keyword Search</label>
                  <Input
                    placeholder="City, Address, etc."
                    value={searchTerm}
                    onChange={(e) => setSearchTerm(e.target.value)}
                  />
                </div>
                
                <div>
                  <label className="text-sm font-medium mb-2 block">Property Type</label>
                  <Select value={propertyType} onValueChange={setPropertyType}>
                    <SelectTrigger>
                      <SelectValue placeholder="All Types" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">All Types</SelectItem>
                      <SelectItem value="house">House</SelectItem>
                      <SelectItem value="apartment">Apartment</SelectItem>
                      <SelectItem value="condo">Condo</SelectItem>
                      <SelectItem value="townhouse">Townhouse</SelectItem>
                      <SelectItem value="villa">Villa</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                
                <div>
                  <label className="text-sm font-medium mb-2 block">Status</label>
                  <Select value={status} onValueChange={setStatus}>
                    <SelectTrigger>
                      <SelectValue placeholder="All Status" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">All Status</SelectItem>
                      <SelectItem value="forsale">For Sale</SelectItem>
                      <SelectItem value="forrent">For Rent</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                
                <div>
                  <label className="text-sm font-medium mb-2 block">Price Range</label>
                  <Select value={priceRange} onValueChange={setPriceRange}>
                    <SelectTrigger>
                      <SelectValue placeholder="Any Price" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">Any Price</SelectItem>
                      <SelectItem value="0-500000">$0 - $500,000</SelectItem>
                      <SelectItem value="500000-1000000">$500,000 - $1M</SelectItem>
                      <SelectItem value="1000000-2000000">$1M - $2M</SelectItem>
                      <SelectItem value="2000000+">$2M+</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                
                <div>
                  <label className="text-sm font-medium mb-2 block">Bedrooms</label>
                  <Select value={bedrooms} onValueChange={setBedrooms}>
                    <SelectTrigger>
                      <SelectValue placeholder="Any" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="all">Any</SelectItem>
                      <SelectItem value="1">1+</SelectItem>
                      <SelectItem value="2">2+</SelectItem>
                      <SelectItem value="3">3+</SelectItem>
                      <SelectItem value="4">4+</SelectItem>
                      <SelectItem value="5">5+</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                
                <Button className="w-full">
                  <Search className="mr-2 h-4 w-4" />
                  Apply Filters
                </Button>
                
                <Button variant="outline" className="w-full">
                  Clear Filters
                </Button>
              </div>
            </Card>
          </aside>
          
          {/* Properties Grid */}
          <div className="lg:col-span-3">
            <div className="flex items-center justify-between mb-6">
              <p className="text-muted-foreground">
                Showing <span className="font-semibold text-foreground">{allProperties.length}</span> properties
              </p>
              
              <div className="flex items-center gap-2">
                <span className="text-sm text-muted-foreground">Sort by:</span>
                <Select value={sortBy} onValueChange={setSortBy}>
                  <SelectTrigger className="w-40">
                    <SelectValue />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="featured">Featured</SelectItem>
                    <SelectItem value="price-low">Price: Low to High</SelectItem>
                    <SelectItem value="price-high">Price: High to Low</SelectItem>
                    <SelectItem value="newest">Newest</SelectItem>
                  </SelectContent>
                </Select>
              </div>
            </div>
            
            <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-6">
              {allProperties.map((property) => (
                <PropertyCard key={property.id} property={property} />
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Properties;

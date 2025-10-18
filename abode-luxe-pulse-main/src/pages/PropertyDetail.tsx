import { useParams } from "react-router-dom";
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import {
  Bed,
  Bath,
  Square,
  MapPin,
  Heart,
  Share2,
  Phone,
  Mail,
  Calendar,
  Home,
  Car,
  Trees,
  Dumbbell,
  Waves,
  Shield,
} from "lucide-react";
import { useState } from "react";
import { toast } from "sonner";

const propertyData = {
  id: "1",
  title: "Modern Luxury Villa with Ocean View",
  price: 1250000,
  location: "123 Ocean Drive, Beverly Hills, CA 90210",
  bedrooms: 5,
  bathrooms: 4,
  area: 4500,
  type: "Villa",
  status: "ForSale" as const,
  yearBuilt: 2020,
  parking: 3,
  description:
    "Experience luxury living in this stunning modern villa featuring breathtaking ocean views, premium finishes, and smart home technology throughout. This architectural masterpiece offers an open floor plan with floor-to-ceiling windows, a gourmet kitchen with top-of-the-line appliances, and a spacious master suite with a private terrace. The outdoor space includes an infinity pool, outdoor kitchen, and beautifully landscaped gardens.",
  features: [
    "Smart Home System",
    "Ocean View",
    "Infinity Pool",
    "Home Theater",
    "Wine Cellar",
    "Gym",
    "Security System",
    "Solar Panels",
    "Hardwood Floors",
    "Marble Countertops",
    "Walk-in Closets",
    "Central A/C",
  ],
  images: [
    "https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=1200",
    "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200",
    "https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200",
    "https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=1200",
  ],
};

const PropertyDetail = () => {
  const { id } = useParams();
  const [currentImage, setCurrentImage] = useState(0);
  const [isFavorite, setIsFavorite] = useState(false);
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    phone: "",
    message: "",
    subject: "General",
  });
  
  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    toast.success("Message sent successfully! We'll get back to you soon.");
    setFormData({ name: "", email: "", phone: "", message: "", subject: "General" });
  };
  
  return (
    <div className="min-h-screen bg-muted/30">
      <div className="container mx-auto px-4 py-8">
        {/* Image Gallery */}
        <div className="grid grid-cols-1 lg:grid-cols-4 gap-4 mb-8">
          <div className="lg:col-span-3">
            <div className="relative rounded-lg overflow-hidden h-[500px]">
              <img
                src={propertyData.images[currentImage]}
                alt={propertyData.title}
                className="w-full h-full object-cover"
              />
              <Button
                size="icon"
                variant="secondary"
                className="absolute top-4 right-4"
                onClick={() => setIsFavorite(!isFavorite)}
              >
                <Heart className={`h-5 w-5 ${isFavorite ? "fill-red-500 text-red-500" : ""}`} />
              </Button>
              <Button size="icon" variant="secondary" className="absolute top-4 right-16">
                <Share2 className="h-5 w-5" />
              </Button>
            </div>
          </div>
          <div className="lg:col-span-1 space-y-2">
            {propertyData.images.slice(1, 4).map((img, idx) => (
              <div
                key={idx}
                className="relative rounded-lg overflow-hidden h-[160px] cursor-pointer hover:opacity-80 transition-opacity"
                onClick={() => setCurrentImage(idx + 1)}
              >
                <img src={img} alt={`View ${idx + 2}`} className="w-full h-full object-cover" />
              </div>
            ))}
          </div>
        </div>
        
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
          {/* Main Content */}
          <div className="lg:col-span-2 space-y-6">
            <Card>
              <CardContent className="p-6">
                <div className="flex items-start justify-between mb-4">
                  <div>
                    <div className="flex items-center gap-2 mb-2">
                      <Badge className="bg-primary">
                        {propertyData.status === "ForSale" ? "For Sale" : "For Rent"}
                      </Badge>
                      <Badge variant="outline">{propertyData.type}</Badge>
                    </div>
                    <h1 className="text-3xl font-bold mb-2">{propertyData.title}</h1>
                    <p className="text-muted-foreground flex items-center gap-1">
                      <MapPin className="h-4 w-4" />
                      {propertyData.location}
                    </p>
                  </div>
                  <div className="text-right">
                    <p className="text-3xl font-bold text-primary">
                      ${propertyData.price.toLocaleString()}
                    </p>
                  </div>
                </div>
                
                <div className="grid grid-cols-2 md:grid-cols-4 gap-4 py-6 border-y">
                  <div className="text-center">
                    <Bed className="h-6 w-6 mx-auto mb-2 text-primary" />
                    <p className="font-semibold">{propertyData.bedrooms}</p>
                    <p className="text-sm text-muted-foreground">Bedrooms</p>
                  </div>
                  <div className="text-center">
                    <Bath className="h-6 w-6 mx-auto mb-2 text-primary" />
                    <p className="font-semibold">{propertyData.bathrooms}</p>
                    <p className="text-sm text-muted-foreground">Bathrooms</p>
                  </div>
                  <div className="text-center">
                    <Square className="h-6 w-6 mx-auto mb-2 text-primary" />
                    <p className="font-semibold">{propertyData.area}</p>
                    <p className="text-sm text-muted-foreground">Sq Ft</p>
                  </div>
                  <div className="text-center">
                    <Car className="h-6 w-6 mx-auto mb-2 text-primary" />
                    <p className="font-semibold">{propertyData.parking}</p>
                    <p className="text-sm text-muted-foreground">Parking</p>
                  </div>
                </div>
              </CardContent>
            </Card>
            
            <Card>
              <CardContent className="p-6">
                <h2 className="text-2xl font-bold mb-4">Description</h2>
                <p className="text-muted-foreground leading-relaxed">{propertyData.description}</p>
              </CardContent>
            </Card>
            
            <Card>
              <CardContent className="p-6">
                <h2 className="text-2xl font-bold mb-4">Features & Amenities</h2>
                <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
                  {propertyData.features.map((feature, idx) => (
                    <div key={idx} className="flex items-center gap-2">
                      <Shield className="h-4 w-4 text-primary flex-shrink-0" />
                      <span className="text-sm">{feature}</span>
                    </div>
                  ))}
                </div>
              </CardContent>
            </Card>
          </div>
          
          {/* Contact Form Sidebar */}
          <div className="lg:col-span-1">
            <Card className="sticky top-20">
              <CardContent className="p-6">
                <h3 className="text-xl font-bold mb-4">Contact Agent</h3>
                <form onSubmit={handleSubmit} className="space-y-4">
                  <div>
                    <Input
                      placeholder="Your Name *"
                      value={formData.name}
                      onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                      required
                    />
                  </div>
                  <div>
                    <Input
                      type="email"
                      placeholder="Your Email *"
                      value={formData.email}
                      onChange={(e) => setFormData({ ...formData, email: e.target.value })}
                      required
                    />
                  </div>
                  <div>
                    <Input
                      type="tel"
                      placeholder="Your Phone"
                      value={formData.phone}
                      onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                    />
                  </div>
                  <div>
                    <Select
                      value={formData.subject}
                      onValueChange={(value) => setFormData({ ...formData, subject: value })}
                    >
                      <SelectTrigger>
                        <SelectValue />
                      </SelectTrigger>
                      <SelectContent>
                        <SelectItem value="General">General Inquiry</SelectItem>
                        <SelectItem value="Viewing">Schedule Viewing</SelectItem>
                        <SelectItem value="Offer">Make an Offer</SelectItem>
                      </SelectContent>
                    </Select>
                  </div>
                  <div>
                    <Textarea
                      placeholder="Your Message *"
                      value={formData.message}
                      onChange={(e) => setFormData({ ...formData, message: e.target.value })}
                      rows={4}
                      required
                    />
                  </div>
                  <Button type="submit" className="w-full">
                    <Mail className="mr-2 h-4 w-4" />
                    Send Message
                  </Button>
                  <Button type="button" variant="outline" className="w-full">
                    <Phone className="mr-2 h-4 w-4" />
                    Call Agent
                  </Button>
                  <Button type="button" variant="outline" className="w-full">
                    <Calendar className="mr-2 h-4 w-4" />
                    Schedule Tour
                  </Button>
                </form>
              </CardContent>
            </Card>
          </div>
        </div>
      </div>
    </div>
  );
};

export default PropertyDetail;

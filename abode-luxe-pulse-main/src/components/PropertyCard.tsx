import { Link } from "react-router-dom";
import { Card, CardContent } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Bed, Bath, Square, MapPin, Heart } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useState } from "react";

export interface Property {
  id: string;
  title: string;
  price: number;
  location: string;
  bedrooms: number;
  bathrooms: number;
  area: number;
  type: string;
  status: "ForSale" | "ForRent";
  image: string;
  featured?: boolean;
}

interface PropertyCardProps {
  property: Property;
}

export const PropertyCard = ({ property }: PropertyCardProps) => {
  const [isFavorite, setIsFavorite] = useState(false);
  
  return (
    <Card className="group overflow-hidden hover:shadow-hover transition-all duration-300 animate-fade-in">
      <Link to={`/properties/${property.id}`}>
        <div className="relative overflow-hidden">
          <img
            src={property.image}
            alt={property.title}
            className="w-full h-64 object-cover group-hover:scale-110 transition-transform duration-500"
          />
          <div className="absolute top-4 left-4 flex gap-2">
            <Badge className={property.status === "ForSale" ? "bg-primary" : "bg-accent text-accent-foreground"}>
              {property.status === "ForSale" ? "For Sale" : "For Rent"}
            </Badge>
            {property.featured && (
              <Badge className="bg-accent text-accent-foreground">Featured</Badge>
            )}
          </div>
          <Button
            size="icon"
            variant="secondary"
            className="absolute top-4 right-4 opacity-0 group-hover:opacity-100 transition-opacity"
            onClick={(e) => {
              e.preventDefault();
              setIsFavorite(!isFavorite);
            }}
          >
            <Heart className={`h-4 w-4 ${isFavorite ? "fill-red-500 text-red-500" : ""}`} />
          </Button>
        </div>
      </Link>
      
      <CardContent className="p-4">
        <Link to={`/properties/${property.id}`}>
          <div className="space-y-3">
            <div>
              <h3 className="font-semibold text-lg line-clamp-1 group-hover:text-primary transition-colors">
                {property.title}
              </h3>
              <p className="text-sm text-muted-foreground flex items-center gap-1 mt-1">
                <MapPin className="h-3 w-3" />
                {property.location}
              </p>
            </div>
            
            <div className="flex items-center justify-between text-sm text-muted-foreground">
              <div className="flex items-center gap-1">
                <Bed className="h-4 w-4" />
                <span>{property.bedrooms}</span>
              </div>
              <div className="flex items-center gap-1">
                <Bath className="h-4 w-4" />
                <span>{property.bathrooms}</span>
              </div>
              <div className="flex items-center gap-1">
                <Square className="h-4 w-4" />
                <span>{property.area} sqft</span>
              </div>
            </div>
            
            <div className="flex items-center justify-between pt-3 border-t">
              <span className="text-2xl font-bold text-primary">
                ${property.price.toLocaleString()}
              </span>
              <Badge variant="outline">{property.type}</Badge>
            </div>
          </div>
        </Link>
      </CardContent>
    </Card>
  );
};

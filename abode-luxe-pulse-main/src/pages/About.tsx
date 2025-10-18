import { Card, CardContent } from "@/components/ui/card";
import { Award, Users, TrendingUp, Shield, CheckCircle } from "lucide-react";

const team = [
  {
    name: "John Smith",
    role: "CEO & Founder",
    image: "https://images.unsplash.com/photo-1560250097-0b93528c311a?w=400",
  },
  {
    name: "Sarah Johnson",
    role: "Head of Sales",
    image: "https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400",
  },
  {
    name: "Michael Chen",
    role: "Senior Agent",
    image: "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400",
  },
  {
    name: "Emily Davis",
    role: "Property Manager",
    image: "https://images.unsplash.com/photo-1580489944761-15a19d654956?w=400",
  },
];

const whyChooseUs = [
  {
    icon: Users,
    title: "Expert Team",
    description: "Our agents have extensive knowledge of the local market and years of experience.",
  },
  {
    icon: Shield,
    title: "Verified Listings",
    description: "Every property is thoroughly inspected and verified for your peace of mind.",
  },
  {
    icon: Award,
    title: "Personalized Service",
    description: "We take the time to understand your unique needs and preferences.",
  },
  {
    icon: TrendingUp,
    title: "Transparent Process",
    description: "No hidden fees, no surprises - just honest, straightforward service.",
  },
];

const About = () => {
  return (
    <div className="min-h-screen">
      {/* Header */}
      <section className="bg-gradient-hero text-white py-16">
        <div className="container mx-auto px-4">
          <h1 className="text-4xl md:text-5xl font-bold mb-4">About Elite Real Estate</h1>
          <p className="text-xl text-white/90">Your trusted partner in finding your dream property</p>
        </div>
      </section>
      
      {/* Our Story */}
      <section className="py-16">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-1 md:grid-cols-2 gap-12 items-center">
            <div>
              <h2 className="text-3xl font-bold mb-6">Our Story</h2>
              <div className="space-y-4 text-muted-foreground">
                <p>
                  Elite Real Estate was founded with a simple mission: to make finding your perfect home or
                  investment property as seamless and stress-free as possible. With over 15 years of experience
                  in the real estate industry, we have helped thousands of families and investors find their
                  ideal properties.
                </p>
                <p>
                  Our team of experienced real estate professionals is dedicated to providing exceptional
                  service, expert guidance, and personalized attention to every client. We understand that
                  buying or selling a property is one of life's most significant decisions, and we're here to
                  make that journey smooth and successful.
                </p>
                <p>
                  We pride ourselves on our local market knowledge, innovative marketing strategies, and
                  commitment to excellence. Our success is measured by the satisfaction of our clients and the
                  long-term relationships we build.
                </p>
              </div>
            </div>
            <div className="relative">
              <img
                src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800"
                alt="Modern Office"
                className="rounded-lg shadow-medium"
              />
            </div>
          </div>
        </div>
      </section>
      
      {/* Why Choose Us */}
      <section className="py-16 bg-muted/30">
        <div className="container mx-auto px-4">
          <div className="text-center mb-12">
            <h2 className="text-3xl font-bold mb-4">Why Choose Us</h2>
            <p className="text-lg text-muted-foreground max-w-2xl mx-auto">
              We combine industry expertise with personalized service to deliver exceptional results
            </p>
          </div>
          
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            {whyChooseUs.map((item, idx) => (
              <Card key={idx} className="text-center hover:shadow-hover transition-shadow">
                <CardContent className="p-6">
                  <item.icon className="h-12 w-12 mx-auto mb-4 text-primary" />
                  <h3 className="font-semibold text-lg mb-2">{item.title}</h3>
                  <p className="text-sm text-muted-foreground">{item.description}</p>
                </CardContent>
              </Card>
            ))}
          </div>
        </div>
      </section>
      
      {/* Stats */}
      <section className="py-16">
        <div className="container mx-auto px-4">
          <div className="grid grid-cols-2 md:grid-cols-4 gap-8">
            <div className="text-center">
              <div className="text-4xl font-bold text-primary mb-2">15+</div>
              <div className="text-muted-foreground">Years Experience</div>
            </div>
            <div className="text-center">
              <div className="text-4xl font-bold text-primary mb-2">5000+</div>
              <div className="text-muted-foreground">Happy Clients</div>
            </div>
            <div className="text-center">
              <div className="text-4xl font-bold text-primary mb-2">8500+</div>
              <div className="text-muted-foreground">Properties Sold</div>
            </div>
            <div className="text-center">
              <div className="text-4xl font-bold text-primary mb-2">98%</div>
              <div className="text-muted-foreground">Satisfaction Rate</div>
            </div>
          </div>
        </div>
      </section>
      
      {/* Team */}
      <section className="py-16 bg-muted/30">
        <div className="container mx-auto px-4">
          <div className="text-center mb-12">
            <h2 className="text-3xl font-bold mb-4">Meet Our Team</h2>
            <p className="text-lg text-muted-foreground">
              Experienced professionals dedicated to your success
            </p>
          </div>
          
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            {team.map((member, idx) => (
              <Card key={idx} className="overflow-hidden hover:shadow-hover transition-shadow">
                <div className="aspect-square overflow-hidden">
                  <img
                    src={member.image}
                    alt={member.name}
                    className="w-full h-full object-cover hover:scale-110 transition-transform duration-500"
                  />
                </div>
                <CardContent className="p-4 text-center">
                  <h3 className="font-semibold text-lg mb-1">{member.name}</h3>
                  <p className="text-sm text-muted-foreground">{member.role}</p>
                </CardContent>
              </Card>
            ))}
          </div>
        </div>
      </section>
    </div>
  );
};

export default About;

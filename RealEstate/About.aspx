<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="RealEstate.About" %>

<asp:Content ID="FullWidthContent" ContentPlaceHolderID="FullWidthContent" runat="server">
    <!-- About Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1>About Elite Real Estate</h1>
            <p class="lead">Your trusted partner in finding your dream property</p>
        </div>
    </section>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <!-- Our Story Section -->
        <section class="py-5">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-6">
                        <h2 class="mb-4">Our Story</h2>
                        <p class="lead mb-4">
                            Elite Real Estate was founded with a simple mission: to make finding your perfect home or investment property 
                            as seamless and stress-free as possible. With over 15 years of experience in the real estate industry, we have 
                            helped thousands of families and investors find their ideal properties.
                        </p>
                        <p>
                            Our team of experienced real estate professionals is dedicated to providing exceptional service, expert guidance, 
                            and personalized attention to every client. We understand that buying or selling a property is one of life's most 
                            significant decisions, and we're here to make that journey smooth and successful.
                        </p>
                    </div>
                    <div class="col-lg-6">
                        <div class="about-image">
                            <img src="https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=600&h=400&fit=crop" alt="About Us" class="img-fluid rounded">
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Meet Our Team Section -->
        <section class="py-5" style="background-color: var(--light-gray);">
            <div class="container">
                <div class="section-header">
                    <h2>Meet Our Team</h2>
                    <p>Experienced professionals dedicated to your success</p>
                </div>
                <div class="row">
                    <div class="col-lg-3 col-md-6 mb-4">
                        <div class="team-card">
                            <div class="team-image">
                                <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=300&fit=crop&crop=face" alt="John Smith" class="img-fluid">
                            </div>
                            <div class="team-info">
                                <h4>John Smith</h4>
                                <p>CEO & Founder</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-4">
                        <div class="team-card">
                            <div class="team-image">
                                <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?w=300&h=300&fit=crop&crop=face" alt="Sarah Johnson" class="img-fluid">
                            </div>
                            <div class="team-info">
                                <h4>Sarah Johnson</h4>
                                <p>Head of Sales</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-4">
                        <div class="team-card">
                            <div class="team-image">
                                <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=300&h=300&fit=crop&crop=face" alt="Michael Chen" class="img-fluid">
                            </div>
                            <div class="team-info">
                                <h4>Michael Chen</h4>
                                <p>Senior Agent</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 mb-4">
                        <div class="team-card">
                            <div class="team-image">
                                <img src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=300&h=300&fit=crop&crop=face" alt="Emily Davis" class="img-fluid">
                            </div>
                            <div class="team-info">
                                <h4>Emily Davis</h4>
                                <p>Property Manager</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Why Choose Us Section -->
        <section class="why-choose-us-section">
            <div class="container">
                <div class="section-header">
                    <h2>Why Choose Us</h2>
                    <p>We combine industry expertise with personalized service to deliver exceptional results</p>
                </div>
                <div class="features-grid">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="feature-title">Expert Team</div>
                        <div class="feature-description">
                            Our agents have extensive knowledge of the local market and years of experience.
                        </div>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-shield-check"></i>
                        </div>
                        <div class="feature-title">Verified Listings</div>
                        <div class="feature-description">
                            Every property is thoroughly inspected and verified for your peace of mind.
                        </div>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-award"></i>
                        </div>
                        <div class="feature-title">Personalized Service</div>
                        <div class="feature-description">
                            We take the time to understand your unique needs and preferences.
                        </div>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-graph-up"></i>
                        </div>
                        <div class="feature-title">Transparent Process</div>
                        <div class="feature-description">
                            No hidden fees, no surprises - just honest, straightforward service.
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Statistics Section -->
        <section class="stats-section">
            <div class="container">
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-person"></i>
                        </div>
                        <div class="stat-number">15+</div>
                        <div class="stat-label">Years Experience</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="stat-number">5000+</div>
                        <div class="stat-label">Happy Clients</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-graph-up"></i>
                        </div>
                        <div class="stat-number">8500+</div>
                        <div class="stat-label">Properties Sold</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-icon">
                            <i class="bi bi-award"></i>
                        </div>
                        <div class="stat-number">98%</div>
                        <div class="stat-label">Satisfaction Rate</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call to Action -->
        <section class="hero-section">
            <div class="hero-content">
                <h1>Ready to Work With Us?</h1>
                <p class="lead">Let our expert team help you find your dream property</p>
                <div class="mt-4">
                    <a href="PropertyList.aspx" class="btn btn-primary btn-lg me-3">Browse Properties</a>
                    <a href="Contact.aspx" class="btn btn-outline-primary btn-lg">Contact Us</a>
                </div>
            </div>
        </section>
    </main>
</asp:Content>
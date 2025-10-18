<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="RealEstate._Default" %>

<asp:Content ID="FullWidthContent" ContentPlaceHolderID="FullWidthContent" runat="server">
    <!-- Hero Section -->
    <section class="hero-section has-photo">
        <div class="hero-content">
            <h1>Find Your Dream Property</h1>
            <p class="lead">Discover the perfect home from our extensive collection of premium properties</p>
            
            <!-- Hero Search Bar -->
            <div class="hero-search">
                <div class="row g-3">
                    <div class="col-md-4">
                        <div class="form-group">
                            <label>Location</label>
                            <asp:TextBox ID="txtHeroLocation" runat="server" CssClass="form-control" placeholder="Enter location..."></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-group">
                            <label>Property Type</label>
                            <asp:DropDownList ID="ddlHeroType" runat="server" CssClass="form-control">
                                <asp:ListItem Value="" Text="Property Type" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="House" Text="House"></asp:ListItem>
                                <asp:ListItem Value="Apartment" Text="Apartment"></asp:ListItem>
                                <asp:ListItem Value="Condo" Text="Condo"></asp:ListItem>
                                <asp:ListItem Value="Villa" Text="Villa"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-group">
                            <label>Price Range</label>
                            <asp:DropDownList ID="ddlHeroPrice" runat="server" CssClass="form-control">
                                <asp:ListItem Value="" Text="Price Range" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="0-500000" Text="$0 - $500,000"></asp:ListItem>
                                <asp:ListItem Value="500000-1000000" Text="$500,000 - $1,000,000"></asp:ListItem>
                                <asp:ListItem Value="1000000-2000000" Text="$1,000,000 - $2,000,000"></asp:ListItem>
                                <asp:ListItem Value="2000000-999999999" Text="$2,000,000+"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-2">
                        <div class="form-group">
                            <label>&nbsp;</label>
                            <asp:Button ID="btnHeroSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-lg w-100" OnClick="btnHeroSearch_Click" />
                        </div>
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
                        <i class="bi bi-award"></i>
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
                        <i class="bi bi-shield-check"></i>
                    </div>
                    <div class="stat-number">100%</div>
                    <div class="stat-label">Verified Listings</div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <!-- Featured Properties -->
        <section class="featured-properties-section">
            <div class="container">
                <div class="section-header">
                    <h2>Featured Properties</h2>
                    <p>Explore our handpicked selection of premium properties</p>
                </div>
                <div class="row">
                    <asp:Repeater ID="rptFeaturedProperties" runat="server" OnItemDataBound="rptFeaturedProperties_ItemDataBound">
                        <ItemTemplate>
                            <div class="col-lg-4 col-md-6 mb-4">
                                <div class="property-card">
                                    <div class="property-image">
                                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' class="img-fluid" />
                                        <div class="property-badges">
                                            <span class="property-badge for-sale">
                                                <i class="bi bi-tag"></i> <%# Eval("Status") %>
                                            </span>
                                            <span class="property-badge featured"><i class="bi bi-star-fill"></i> Featured</span>
                                        </div>
                                        <button class="property-favorite">
                                            <i class="bi bi-heart"></i>
                                        </button>
                                    </div>
                                    <div class="property-content">
                                        <a href='PropertyDetails.aspx?id=<%# Eval("Id") %>' class="property-title"><%# Eval("Title") %></a>
                                        <p class="property-location">
                                            <i class="bi bi-geo-alt"></i> <%# Eval("City") %>, <%# Eval("State") %>
                                        </p>
                                        <div class="property-features">
                                            <span><i class="bi bi-door-open"></i> <%# Eval("Bedrooms") %></span>
                                            <span><i class="bi bi-droplet"></i> <%# Eval("Bathrooms") %></span>
                                            <span><i class="bi bi-rulers"></i> <%# Eval("SquareFeet") %> sqft</span>
                                        </div>
                                        <div class="property-footer">
                                            <div class="property-price">
                                                <asp:Literal ID="litFeaturedPrice" runat="server"></asp:Literal>
                                            </div>
                                            <div class="property-type"><i class="bi bi-building"></i> <%# Eval("Type") %></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <div class="text-center mt-5">
                    <a href="PropertyList.aspx" class="btn btn-primary btn-lg">View All Properties</a>
                </div>
            </div>
        </section>

        <!-- Call to Action Section -->
        <section class="hero-section">
            <div class="hero-content">
                <h1>Ready to Find Your Dream Home?</h1>
                <p class="lead">Let our expert team help you discover the perfect property that matches your lifestyle and budget</p>
                <div class="mt-4">
                    <a href="PropertyList.aspx" class="btn btn-primary btn-lg me-3">Browse Properties</a>
                    <a href="Contact.aspx" class="btn btn-outline-primary btn-lg">Contact Us</a>
                </div>
            </div>
        </section>
    </main>
</asp:Content>
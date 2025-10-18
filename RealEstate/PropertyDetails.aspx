<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PropertyDetails.aspx.cs" Inherits="RealEstate.PropertyDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlPropertyDetails" runat="server">
        <div class="property-details-page">
            <div class="container">
                <div class="row">
                    <div class="col-md-8">
                        <!-- Main Image Carousel -->
                        <div id="propertyImageCarousel" class="carousel slide" data-bs-ride="carousel">
                            <div class="carousel-inner">
                                <asp:Repeater ID="rptImages" runat="server">
                                    <ItemTemplate>
                                        <div class="carousel-item <%# Container.ItemIndex == 0 ? "active" : "" %>">
                                            <img src='<%# Eval("Value") %>' class="d-block w-100" alt="Property Image" style="max-height: 500px; object-fit: cover;">
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#propertyImageCarousel" data-bs-slide="prev">
                                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Previous</span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#propertyImageCarousel" data-bs-slide="next">
                                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Next</span>
                            </button>
                        </div>

                        <!-- Property Title and Price -->
                        <div class="property-header mt-4">
                            <h1><asp:Literal ID="litTitle" runat="server"></asp:Literal></h1>
                            <p class="property-location">
                                <i class="bi bi-geo-alt-fill"></i>
                                <asp:Literal ID="litAddress" runat="server"></asp:Literal>
                            </p>
                            <div class="property-price">
                                <asp:Literal ID="litPrice" runat="server"></asp:Literal>
                            </div>
                        </div>

                        <!-- Property Features -->
                        <div class="property-features-section">
                            <h3>Property Features</h3>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="feature-item">
                                        <i class="bi bi-door-open"></i>
                                        <strong>Bedrooms:</strong>
                                        <asp:Literal ID="litBedrooms" runat="server"></asp:Literal>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="feature-item">
                                        <i class="bi bi-droplet"></i>
                                        <strong>Bathrooms:</strong>
                                        <asp:Literal ID="litBathrooms" runat="server"></asp:Literal>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="feature-item">
                                        <i class="bi bi-rulers"></i>
                                        <strong>Square Feet:</strong>
                                        <asp:Literal ID="litSquareFeet" runat="server"></asp:Literal>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="feature-item">
                                        <i class="bi bi-calendar"></i>
                                        <strong>Year Built:</strong>
                                        <asp:Literal ID="litYearBuilt" runat="server"></asp:Literal>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="feature-item">
                                        <i class="bi bi-type"></i>
                                        <strong>Property Type:</strong>
                                        <asp:Literal ID="litPropertyType" runat="server"></asp:Literal>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="feature-item">
                                        <i class="bi bi-tag"></i>
                                        <strong>Status:</strong>
                                        <asp:Literal ID="litStatus" runat="server"></asp:Literal>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Additional Features -->
                        <div class="property-amenities-section">
                            <h3>Amenities</h3>
                            <div class="amenities-list">
                                <asp:Panel ID="pnlGarage" runat="server" CssClass="amenity-item">
                                    <i class="bi bi-check-circle"></i> Garage
                                </asp:Panel>
                                <asp:Panel ID="pnlPool" runat="server" CssClass="amenity-item">
                                    <i class="bi bi-check-circle"></i> Swimming Pool
                                </asp:Panel>
                                <asp:Panel ID="pnlGarden" runat="server" CssClass="amenity-item">
                                    <i class="bi bi-check-circle"></i> Garden
                                </asp:Panel>
                            </div>
                            <div class="lot-size">
                                <strong>Lot Size:</strong>
                                <asp:Literal ID="litLotSize" runat="server"></asp:Literal>
                            </div>
                        </div>

                        <!-- Property Description -->
                        <div class="property-description-section">
                            <h3>Description</h3>
                            <p><asp:Literal ID="litDescription" runat="server"></asp:Literal></p>
                        </div>

                        <!-- Contact Form -->
                        <div class="inquiry-form-section">
                            <h3>Request More Information</h3>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Your Name *</label>
                                        <asp:TextBox ID="txtInquiryName" runat="server" CssClass="form-control" required></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Your Email *</label>
                                        <asp:TextBox ID="txtInquiryEmail" runat="server" CssClass="form-control" TextMode="Email" required></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Your Phone</label>
                                        <asp:TextBox ID="txtInquiryPhone" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Best Time to Contact</label>
                                        <asp:DropDownList ID="ddlContactTime" runat="server" CssClass="form-control">
                                            <asp:ListItem Text="Morning" Value="Morning"></asp:ListItem>
                                            <asp:ListItem Text="Afternoon" Value="Afternoon"></asp:ListItem>
                                            <asp:ListItem Text="Evening" Value="Evening"></asp:ListItem>
                                            <asp:ListItem Text="Any Time" Value="Any" Selected="True"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Message</label>
                                <asp:TextBox ID="txtInquiryMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Ask any questions about this property..."></asp:TextBox>
                            </div>
                            <asp:Button ID="btnSubmitInquiry" runat="server" Text="Send Inquiry" CssClass="btn btn-primary" OnClick="btnSubmitInquiry_Click" />
                            <asp:Label ID="lblInquiryMessage" runat="server" CssClass="mt-2 d-block"></asp:Label>
                        </div>
                    </div>

                    <!-- Sidebar -->
                    <div class="col-md-4">
                        <div class="property-sidebar">
                            <!-- Agent Contact Card -->
                            <div class="agent-card">
                                <h4>Contact Agent</h4>
                                <div class="agent-info">
                                    <div class="agent-name">
                                        <asp:Literal ID="litAgentName" runat="server"></asp:Literal>
                                    </div>
                                    <div class="agent-contact">
                                        <p><i class="bi bi-telephone"></i> <asp:Literal ID="litAgentPhone" runat="server"></asp:Literal></p>
                                        <p><i class="bi bi-envelope"></i> <asp:Literal ID="litAgentEmail" runat="server"></asp:Literal></p>
                                    </div>
                                    <a href="Contact.aspx" class="btn btn-primary btn-block mt-3">Contact Agent</a>
                                </div>
                            </div>

                            <!-- Property Summary Card -->
                            <div class="property-summary-card">
                                <h4>Property Summary</h4>
                                <table class="table table-sm">
                                    <tr>
                                        <td><strong>Price:</strong></td>
                                        <td><asp:Literal ID="litSummaryPrice" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Bedrooms:</strong></td>
                                        <td><asp:Literal ID="litSummaryBedrooms" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Bathrooms:</strong></td>
                                        <td><asp:Literal ID="litSummaryBathrooms" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Square Feet:</strong></td>
                                        <td><asp:Literal ID="litSummarySquareFeet" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Year Built:</strong></td>
                                        <td><asp:Literal ID="litSummaryYearBuilt" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Type:</strong></td>
                                        <td><asp:Literal ID="litSummaryType" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <td><strong>Status:</strong></td>
                                        <td><asp:Literal ID="litSummaryStatus" runat="server"></asp:Literal></td>
                                    </tr>
                                </table>
                            </div>

                            <!-- Related Properties -->
                            <div class="related-properties">
                                <h4>Similar Properties</h4>
                                <asp:Repeater ID="rptRelatedProperties" runat="server">
                                    <ItemTemplate>
                                        <div class="related-property-item">
                                            <div class="row">
                                                <div class="col-4">
                                                    <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' class="img-fluid" />
                                                </div>
                                                <div class="col-8">
                                                    <h6><a href='PropertyDetails.aspx?id=<%# Eval("Id") %>'><%# Eval("Title") %></a></h6>
                                                    <p class="related-location"><%# Eval("City") %>, <%# Eval("State") %></p>
                                                    <p class="related-price">
                                                        <asp:Literal ID="litRelatedPrice" runat="server"></asp:Literal>
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
        <div class="container">
            <div class="alert alert-danger text-center">
                <h2>Property Not Found</h2>
                <p>The property you are looking for does not exist or has been removed.</p>
                <a href="PropertyList.aspx" class="btn btn-primary">Browse All Properties</a>
            </div>
        </div>
    </asp:Panel>
</asp:Content>


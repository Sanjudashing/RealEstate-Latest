<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="RealEstate.Contact" %>

<asp:Content ID="FullWidthContent" ContentPlaceHolderID="FullWidthContent" runat="server">
    <!-- Contact Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1>Contact Us</h1>
            <p class="lead">Have a question about a property or need assistance? We're here to help!</p>
        </div>
    </section>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <section class="py-5">
            <div class="container">
                <div class="row">
                    <!-- Contact Form -->
                    <div class="col-lg-8">
                        <div class="contact-form-card">
                            <h3>Send Us a Message</h3>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="txtName">Your Name *</label>
                                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe" required></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="txtEmail">Your Email *</label>
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="john@example.com" required></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="form-group">
                                    <label for="txtPhone">Your Phone</label>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="(555) 123-4567"></asp:TextBox>
                                </div>
                                
                                <div class="form-group">
                                    <label for="ddlSubject">Subject</label>
                                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="Select a subject" Value="" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="General Inquiry" Value="General"></asp:ListItem>
                                        <asp:ListItem Text="Property Information" Value="Property"></asp:ListItem>
                                        <asp:ListItem Text="Schedule a Viewing" Value="Viewing"></asp:ListItem>
                                        <asp:ListItem Text="List Your Property" Value="Listing"></asp:ListItem>
                                        <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                
                                <div class="form-group">
                                    <label for="txtMessage">Message *</label>
                                    <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Tell us how we can help you..." required></asp:TextBox>
                                </div>
                                
                                <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn btn-primary btn-lg" OnClick="btnSubmit_Click" />
                                <asp:Label ID="lblMessage" runat="server" CssClass="mt-3 d-block"></asp:Label>
                        </div>
                    </div>
                    
                    <!-- Contact Information -->
                    <div class="col-lg-4">
                        <div class="contact-info-card">
                            <h3>Contact Information</h3>
                            <div class="contact-info-item">
                                <div class="contact-icon">
                                    <i class="bi bi-geo-alt"></i>
                                </div>
                                <div class="contact-details">
                                    <h5>Address</h5>
                                    <p>123 Real Estate Ave<br>Suite 100<br>New York, NY 10001</p>
                                </div>
                            </div>
                            
                            <div class="contact-info-item">
                                <div class="contact-icon">
                                    <i class="bi bi-telephone"></i>
                                </div>
                                <div class="contact-details">
                                    <h5>Phone</h5>
                                    <p>(555) 123-4567<br>(555) 123-4568</p>
                                </div>
                            </div>
                            
                            <div class="contact-info-item">
                                <div class="contact-icon">
                                    <i class="bi bi-envelope"></i>
                                </div>
                                <div class="contact-details">
                                    <h5>Email</h5>
                                    <p>info@eliterealestate.com<br>support@eliterealestate.com</p>
                                </div>
                            </div>
                            
                            <div class="contact-info-item">
                                <div class="contact-icon">
                                    <i class="bi bi-clock"></i>
                                </div>
                                <div class="contact-details">
                                    <h5>Business Hours</h5>
                                    <p>Monday - Friday: 9:00 AM - 6:00 PM<br>Saturday: 10:00 AM - 4:00 PM<br>Sunday: Closed</p>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Immediate Assistance Card -->
                        <div class="immediate-assistance-card">
                            <h4>Need Immediate Assistance?</h4>
                            <p>Call us now for urgent inquiries or emergency support</p>
                            <a href="tel:+15551234567" class="btn btn-warning btn-lg w-100">
                                <i class="bi bi-telephone"></i> Call Now
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>
                    </div>
                </div>
            </div>
        </section>
    </main>
</asp:Content>
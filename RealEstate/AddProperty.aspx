<%@ Page Title="Add Property" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddProperty.aspx.cs" Inherits="RealEstate.AddProperty" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main class="property-form-page">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="form-header">
                        <h2>Add New Property</h2>
                        <p>Fill in the details below to add a new property listing</p>
                    </div>
                    
                    <div class="property-form">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Property Title *</label>
                                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Enter property title" required="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Property Type *</label>
                                    <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control" required="true">
                                        <asp:ListItem Value="" Text="Select Property Type"></asp:ListItem>
                                        <asp:ListItem Value="House" Text="House"></asp:ListItem>
                                        <asp:ListItem Value="Apartment" Text="Apartment"></asp:ListItem>
                                        <asp:ListItem Value="Condo" Text="Condo"></asp:ListItem>
                                        <asp:ListItem Value="Townhouse" Text="Townhouse"></asp:ListItem>
                                        <asp:ListItem Value="Villa" Text="Villa"></asp:ListItem>
                                        <asp:ListItem Value="Land" Text="Land"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Description *</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Describe the property features and amenities" required="true"></asp:TextBox>
                        </div>

                        <div class="row">
                            <div class="col-md-8">
                                <div class="form-group">
                                    <label>Address *</label>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Street address" required="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Zip Code *</label>
                                    <asp:TextBox ID="txtZipCode" runat="server" CssClass="form-control" placeholder="12345" required="true"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>City *</label>
                                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="City name" required="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>State *</label>
                                    <asp:TextBox ID="txtState" runat="server" CssClass="form-control" placeholder="State" required="true"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Price *</label>
                                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="0.00" TextMode="Number" step="0.01" required="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Property Status *</label>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" required="true">
                                        <asp:ListItem Value="ForSale" Text="For Sale" Selected="True"></asp:ListItem>
                                        <asp:ListItem Value="ForRent" Text="For Rent"></asp:ListItem>
                                        <asp:ListItem Value="Sold" Text="Sold"></asp:ListItem>
                                        <asp:ListItem Value="Pending" Text="Pending"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Bedrooms</label>
                                    <asp:TextBox ID="txtBedrooms" runat="server" CssClass="form-control" placeholder="0" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Bathrooms</label>
                                    <asp:TextBox ID="txtBathrooms" runat="server" CssClass="form-control" placeholder="0" TextMode="Number" step="0.5"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Square Feet</label>
                                    <asp:TextBox ID="txtSquareFeet" runat="server" CssClass="form-control" placeholder="0" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Year Built</label>
                                    <asp:TextBox ID="txtYearBuilt" runat="server" CssClass="form-control" placeholder="2020" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Lot Size</label>
                                    <asp:TextBox ID="txtLotSize" runat="server" CssClass="form-control" placeholder="0.25 acres"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Main Image URL *</label>
                            <asp:TextBox ID="txtImageUrl" runat="server" CssClass="form-control" placeholder="https://example.com/image.jpg" required="true"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label>Additional Image URLs (one per line)</label>
                            <asp:TextBox ID="txtAdditionalImages" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="https://example.com/image1.jpg&#10;https://example.com/image2.jpg&#10;https://example.com/image3.jpg"></asp:TextBox>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Agent Name *</label>
                                    <asp:TextBox ID="txtAgentName" runat="server" CssClass="form-control" placeholder="Agent name" required="true"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Agent Phone *</label>
                                    <asp:TextBox ID="txtAgentPhone" runat="server" CssClass="form-control" placeholder="(555) 123-4567" required="true"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Agent Email *</label>
                            <asp:TextBox ID="txtAgentEmail" runat="server" CssClass="form-control" placeholder="agent@example.com" TextMode="Email" required="true"></asp:TextBox>
                        </div>

                        <div class="amenities-section">
                            <h4>Amenities</h4>
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkHasGarage" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label" for="<%= chkHasGarage.ClientID %>">Has Garage</label>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkHasPool" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label" for="<%= chkHasPool.ClientID %>">Has Pool</label>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-check">
                                        <asp:CheckBox ID="chkHasGarden" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label" for="<%= chkHasGarden.ClientID %>">Has Garden</label>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <asp:CheckBox ID="chkIsFeatured" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label" for="<%= chkIsFeatured.ClientID %>">Featured Property</label>
                        </div>

                        <div class="form-actions">
                            <asp:Button ID="btnSave" runat="server" Text="Save Property" CssClass="btn btn-primary btn-lg" OnClick="btnSave_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" CausesValidation="false" />
                        </div>

                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-success mt-3" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </main>
</asp:Content>

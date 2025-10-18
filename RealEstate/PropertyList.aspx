<%@ Page Title="Property Listings" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PropertyList.aspx.cs" Inherits="RealEstate.PropertyList" %>

<asp:Content ID="FullWidthContent" ContentPlaceHolderID="FullWidthContent" runat="server">
    <!-- Property Listings Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1>Property Listings</h1>
            <p class="lead">Find your perfect property from our extensive collection</p>
        </div>
    </section>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <section class="py-5">
            <div class="container">
                <div class="row">
                    <!-- Search & Filter Sidebar -->
                    <div class="col-lg-3">
                        <div class="search-filter-card">
                            <h3><i class="bi bi-funnel"></i> Search & Filter</h3>
                            
                            <div class="form-group">
                                <label>City, Address, etc.</label>
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Enter location..."></asp:TextBox>
                                <div id="location-suggestions" class="list-group position-absolute w-100" style="z-index:1000; display:none;"></div>
                            </div>

                            <div class="form-group">
                                <label>Property Type</label>
                                <asp:DropDownList ID="ddlPropertyType" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="" Text="All Types" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="House" Text="House"></asp:ListItem>
                                    <asp:ListItem Value="Apartment" Text="Apartment"></asp:ListItem>
                                    <asp:ListItem Value="Condo" Text="Condo"></asp:ListItem>
                                    <asp:ListItem Value="Townhouse" Text="Townhouse"></asp:ListItem>
                                    <asp:ListItem Value="Villa" Text="Villa"></asp:ListItem>
                                    <asp:ListItem Value="Land" Text="Land"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="form-group">
                                <label>Status</label>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="" Text="All Status" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="ForSale" Text="For Sale"></asp:ListItem>
                                    <asp:ListItem Value="ForRent" Text="For Rent"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="form-group">
                                <label>Price Range</label>
                                <asp:DropDownList ID="ddlPriceRange" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="" Text="Any Price" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="0-500000" Text="$0 - $500,000"></asp:ListItem>
                                    <asp:ListItem Value="500000-1000000" Text="$500,000 - $1,000,000"></asp:ListItem>
                                    <asp:ListItem Value="1000000-2000000" Text="$1,000,000 - $2,000,000"></asp:ListItem>
                                    <asp:ListItem Value="2000000-999999999" Text="$2,000,000+"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="form-group">
                                <label>Bedrooms</label>
                                <asp:DropDownList ID="ddlBedrooms" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="" Text="Any" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="1" Text="1+"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="2+"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="3+"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="4+"></asp:ListItem>
                                    <asp:ListItem Value="5" Text="5+"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="filter-actions">
                                <asp:Button ID="btnSearch" runat="server" Text="Apply Filters" CssClass="btn btn-primary w-100" OnClick="btnSearch_Click" />
                                <asp:Button ID="btnClear" runat="server" Text="Clear Filters" CssClass="btn btn-outline-secondary w-100 mt-2" OnClick="btnClear_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Property Listings -->
                    <div class="col-lg-9">
                        <!-- Results Header -->
                        <div class="results-header">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h4>Showing <asp:Literal ID="litResultCount" runat="server"></asp:Literal> properties</h4>
                                </div>
                                <div class="sort-dropdown">
                                    <label>Sort by:</label>
                                    <asp:DropDownList ID="ddlSortBy" runat="server" CssClass="form-control form-control-sm" OnSelectedIndexChanged="ddlSortBy_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="featured" Text="Featured" Selected="True"></asp:ListItem>
                                        <asp:ListItem Value="price-low" Text="Price: Low to High"></asp:ListItem>
                                        <asp:ListItem Value="price-high" Text="Price: High to Low"></asp:ListItem>
                                        <asp:ListItem Value="newest" Text="Newest First"></asp:ListItem>
                                        <asp:ListItem Value="oldest" Text="Oldest First"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <!-- Property Grid -->
                        <div class="row">
                            <asp:Repeater ID="rptProperties" runat="server" OnItemDataBound="rptProperties_ItemDataBound">
                                <ItemTemplate>
                                    <div class="col-lg-4 col-md-6 mb-4">
                                        <div class="property-card">
                                            <div class="property-image">
                                                <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Title") %>' class="img-fluid" />
                                                <div class="property-badges">
                                                    <span class="property-badge for-sale">
                                                        <i class="bi bi-tag"></i> <%# Eval("Status") %>
                                                    </span>
                                                    <span class="property-badge featured" style="display: none;"><i class="bi bi-star-fill"></i> Featured</span>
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
                                                        <asp:Literal ID="litPrice" runat="server"></asp:Literal>
                                                    </div>
                                                    <div class="property-type"><i class="bi bi-building"></i> <%# Eval("Type") %></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <!-- No Results -->
                        <asp:Panel ID="pnlNoResults" runat="server" Visible="false">
                            <div class="no-results">
                                <div class="no-results-icon">
                                    <i class="bi bi-search"></i>
                                </div>
                                <h4>No properties found</h4>
                                <p>Try adjusting your search criteria or browse all properties.</p>
                                <asp:Button ID="btnViewAll" runat="server" Text="View All Properties" CssClass="btn btn-primary" OnClick="btnViewAll_Click" />
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <script type="text/javascript">
    (function () {
        var input = document.getElementById('<%= txtSearch.ClientID %>');
        var box = document.getElementById('location-suggestions');

        if (!input || !box) return;

        var debounceTimer = null;
        function debounce(fn, wait) {
            return function () {
                var ctx = this, args = arguments;
                clearTimeout(debounceTimer);
                debounceTimer = setTimeout(function () { fn.apply(ctx, args); }, wait);
            };
        }

        function clearSuggestions() {
            box.innerHTML = '';
            box.style.display = 'none';
        }

        function renderSuggestions(items) {
            if (!items || !items.length) { clearSuggestions(); return; }
            box.innerHTML = '';
            items.forEach(function (t) {
                var el = document.createElement('a');
                el.className = 'list-group-item list-group-item-action';
                el.textContent = t;
                el.onclick = function () {
                    input.value = t;
                    clearSuggestions();
                };
                box.appendChild(el);
            });
            box.style.display = 'block';
        }

        function callServer(term, cb) {
            if (window.PageMethods && typeof PageMethods.GetLocationSuggestions === 'function') {
                PageMethods.GetLocationSuggestions(term, 7, function (res) { cb(res); }, function () { cb([]); });
            } else {
                $.ajax({
                    type: 'POST',
                    url: 'PropertyList.aspx/GetLocationSuggestions',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    data: JSON.stringify({ term: term, max: 7 }),
                    success: function (d) { cb(d.d || []); },
                    error: function () { cb([]); }
                });
            }
        }

        var onInput = debounce(function () {
            var term = input.value || '';
            if (term.length < 2) { clearSuggestions(); return; }
            callServer(term, function (res) {
                var items = res;
                if (typeof items === 'string') {
                    try { items = JSON.parse(items); } catch (e) { items = []; }
                }
                if (!Array.isArray(items)) { items = []; }
                renderSuggestions(items);
            });
        }, 200);

        input.addEventListener('input', onInput);
        document.addEventListener('click', function (e) {
            if (!box.contains(e.target) && e.target !== input) clearSuggestions();
        });
    })();
    </script>
</asp:Content>
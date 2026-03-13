<%@ Page Title="Shop - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeFile="Products.aspx.cs" Inherits="SastoSaleNepal.Guest.Products"
    MaintainScrollPositionOnPostback="true" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true"></asp:ScriptManager>
        <div class="section">
            <div class="container">
                <div class="row g-5">
                    <!-- Sidebar Filters -->
                    <div class="col-lg-3">
                        <div class="filter-sidebar">
                            <div class="filter-group mb-5">
                                <h5 class="filter-title">Categories</h5>
                                <div class="filter-list">
                                    <asp:HyperLink ID="lnkAll" runat="server" NavigateUrl="~/Guest/Products.aspx"
                                        CssClass="category-link">All Collections</asp:HyperLink>
                                    <asp:Repeater ID="rptCategories" runat="server">
                                        <ItemTemplate>
                                            <a href='Products.aspx?cat=<%# Eval("CategoryId") %>'
                                                class='<%# Request.QueryString["cat"] == Eval("CategoryId").ToString() ? "active" : "" %>'>
                                                <%# Eval("CategoryName") %>
                                            </a>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>

                            <div class="filter-group">
                                <h5 class="filter-title">Price Range</h5>
                                <asp:DropDownList ID="ddlPrice" runat="server" CssClass="form-control-premium w-100"
                                    AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed">
                                    <asp:ListItem Text="All Prices" Value="0-999999"></asp:ListItem>
                                    <asp:ListItem Text="Under Rs. 1,000" Value="0-1000"></asp:ListItem>
                                    <asp:ListItem Text="Rs. 1,000 - 5,000" Value="1000-5000"></asp:ListItem>
                                    <asp:ListItem Text="Rs. 5,000 - 15,000" Value="5000-15000"></asp:ListItem>
                                    <asp:ListItem Text="Over Rs. 15,000" Value="15000-999999"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>

                    <!-- Product Content -->
                    <div class="col-lg-9">
                        <div class="d-flex justify-content-between align-items-center mb-5">
                            <h2 class="title-thin text-uppercase tracking-widest fs-4 m-0">
                                <asp:Literal ID="litTitle" runat="server" Text="Our Collection"></asp:Literal>
                            </h2>
                            <div class="d-flex gap-3 align-items-center">
                                <span class="small text-muted text-uppercase tracking-widest"
                                    style="font-size: 10px;">Sort By:</span>
                                <asp:DropDownList ID="ddlSort" runat="server"
                                    CssClass="form-control-premium py-2 border-0 bg-soft small" AutoPostBack="true"
                                    OnSelectedIndexChanged="Filter_Changed">
                                    <asp:ListItem Text="Newest Arrivals" Value="Newest"></asp:ListItem>
                                    <asp:ListItem Text="Price: Low to High" Value="PriceAsc"></asp:ListItem>
                                    <asp:ListItem Text="Price: High to Low" Value="PriceDesc"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="product-grid">
                            <asp:Repeater ID="rptProducts" runat="server">
                                <ItemTemplate>
                                    <div class="product-card-rich">
                                        <div class="card-image-wrapper">
                                            <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                                <img src='<%# SafeAttribute(Eval("ImageUrl")) %>'
                                                    alt='<%# SafeAttribute(Eval("Name")) %>' class="rich-img-main" />
                                            </a>

                                            <div class="card-side-actions">
                                                <!-- AFFORDANCE & MENTAL MODELS: Icons with tooltips -->
                                                <asp:LinkButton ID="btnWishlist" runat="server"
                                                    CssClass="action-btn tooltip-hint" data-tooltip="Add to Wishlist"
                                                    CommandArgument='<%# Eval("ProductId") %>'
                                                    data-product-id='<%# Eval("ProductId") %>'
                                                    OnClientClick="return toggleWishlist(this);"
                                                    aria-label="Add to Wishlist">
                                                    <i class="bi bi-heart"></i>
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="btnQuickAdd" runat="server"
                                                    CssClass="action-btn tooltip-hint" data-tooltip="Quick Add to Cart"
                                                    CommandArgument='<%# Eval("ProductId") %>'
                                                    data-product-id='<%# Eval("ProductId") %>'
                                                    OnClientClick="return quickAdd(this);" aria-label="Add to Cart">
                                                    <i class="bi bi-bag-plus"></i>
                                                </asp:LinkButton>
                                                <a href="javascript:void(0)" class="action-btn qv-trigger tooltip-hint"
                                                    data-tooltip="Quick View" data-id='<%# Eval("ProductId") %>'
                                                    data-name='<%# Eval("Name").ToString().Replace("\"", "&quot;") %>'
                                                    data-price='<%# Eval("Price") %>'
                                                    data-img='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                                    data-desc='<%# Eval("Description") != null ? Eval("Description").ToString().Replace("\"", "&quot;") : "Experience premium comfort and style with this exclusively crafted piece from SastoSale." %>'
                                                    data-category='<%# Eval("CategoryId") %>'
                                                    data-rating='<%# Eval("AvgRating") %>'
                                                    data-reviews='<%# Eval("ReviewCount") %>'>
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                            </div>
                                        </div>
                                        <div class="card-details">
                                            <h3 class="card-title text-uppercase tracking-widest small fw-bold mb-1">
                                                <%# Eval("Name") %>
                                            </h3>
                                            <p class="text-muted small mb-1 text-uppercase tracking-widest"
                                                style="font-size: 9px;">
                                                <%# Eval("CategoryName") %>
                                            </p>
                                            <div class="product-rating small mb-2 d-flex align-items-center gap-1"
                                                style="font-size: 10px;">
                                                <div class="stars">
                                                    <%# GetStars(Eval("AvgRating")) %>
                                                </div>
                                                <span class="text-muted">(<%# Eval("ReviewCount") %>)</span>
                                            </div>
                                            <span class="card-price">Rs. <%# Eval("Price", "{0:N0}" ) %></span>
                                            <div class="swatches-size" runat="server"
                                                visible='<%# Eval("CategoryId").ToString() != "1" %>'>
                                                <button type="button" class="size-box"
                                                    onclick="selectSize(this); event.stopPropagation();">S</button>
                                                <button type="button" class="size-box"
                                                    onclick="selectSize(this); event.stopPropagation();">M</button>
                                                <button type="button" class="size-box"
                                                    onclick="selectSize(this); event.stopPropagation();">L</button>
                                                <button type="button" class="size-box"
                                                    onclick="selectSize(this); event.stopPropagation();">XL</button>
                                            </div>
                                            <asp:LinkButton ID="btnQuickAddLarge" runat="server"
                                                CssClass="btn-add-cart-full" CommandArgument='<%# Eval("ProductId") %>'
                                                data-product-id='<%# Eval("ProductId") %>' OnClick="btnQuickAdd_Click"
                                                OnClientClick="return quickAdd(this);">
                                                <i class="bi bi-bag"></i> Add To Cart
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                            <div class="text-center py-5">
                                <i class="bi bi-search display-1 text-light mb-4 d-block"></i>
                                <h4 class="title-thin">No items found matching your filters.</h4>
                                <a href="Products.aspx" class="btn-premium mt-4">Clear All Filters</a>
                            </div>
                        </asp:PlaceHolder>
                    </div>
                </div>
            </div>
        </div>
    </asp:Content>
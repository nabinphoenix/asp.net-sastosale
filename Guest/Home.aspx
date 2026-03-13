<%@ Page Title="Home - SastoSale Nepal" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="SastoSaleNepal.Guest.Home"
    MaintainScrollPositionOnPostback="true" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>


        <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
            <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true"></asp:ScriptManager>



            <section class="hero-slider">
                <div class="slider-container">
                    <div class="slide active"
                        style="background-image: url('../Assets/images/banners/index_v11_1a.jpg');">
                        <div class="slide-content">
                            <span class="slide-subtitle">New Collection</span>
                            <h2 class="slide-title">Summer Sale Up To 50% Off</h2>
                            <asp:HyperLink ID="lnkShopSlide1" runat="server" NavigateUrl="~/Guest/Products.aspx?cat=2"
                                CssClass="hero-btn">Shop Women</asp:HyperLink>
                        </div>
                    </div>
                    <div class="slide"
                        style="background-image: url('https://images.unsplash.com/photo-1490367532201-b9bc1dc483f6?q=80&w=2070&auto=format&fit=crop');">
                        <div class="slide-content">
                            <span class="slide-subtitle">Modern Gentleman</span>
                            <h2 class="slide-title">Premium Men's Wardrobe</h2>
                            <asp:HyperLink ID="lnkShopSlide2" runat="server" NavigateUrl="~/Guest/Products.aspx?cat=3"
                                CssClass="hero-btn">Explore Men</asp:HyperLink>
                        </div>
                    </div>
                    <div class="slide"
                        style="background-image: url('https://images.unsplash.com/photo-1498049794561-7780e7231661?q=80&w=2070&auto=format&fit=crop');">
                        <div class="slide-content">
                            <span class="slide-subtitle">Latest Tech</span>
                            <h2 class="slide-title">Cutting Edge Electronics</h2>
                            <asp:HyperLink ID="lnkShopSlide3" runat="server" NavigateUrl="~/Guest/Products.aspx?cat=1"
                                CssClass="hero-btn">Shop Tech</asp:HyperLink>
                        </div>
                    </div>
                </div>
                <div class="slider-controls">
                    <button type="button" class="prev-slide" aria-label="Previous Slide"
                        onclick="prevSlide()">&#10094;</button>
                    <button type="button" class="next-slide" aria-label="Next Slide"
                        onclick="nextSlide()">&#10095;</button>
                </div>
                <div class="slider-dots"></div>


            </section>

            <!-- Category Grid -->
            <section class="section">
                <div class="container">
                    <div class="text-center mb-5">
                        <h3 class="text-uppercase-wide title-thin fs-2">Shop By Category</h3>
                        <p class="text-muted">Curated selections for your style</p>
                    </div>
                    <div class="row g-4 justify-content-center">
                        <asp:Repeater ID="rptCategoryGrid" runat="server">
                            <ItemTemplate>
                                <div class="col-lg-2 col-md-4 col-6">
                                    <a href='Products.aspx?cat=<%# Eval("CategoryId") %>'
                                        class="d-block text-center text-dark">
                                        <div class="card-image-wrapper mb-3">
                                            <img src='<%# SafeAttribute(Eval("ImageUrl")) %>'
                                                alt='<%# Eval("CategoryName") %>' class="rich-img-main" />
                                        </div>
                                        <h6 class="text-uppercase-wide fs-6 small fw-bold">
                                            <%# Eval("CategoryName") %>
                                        </h6>
                                    </a>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </section>

            <!-- Trending Split Section -->
            <section class="section py-0 overflow-hidden">
                <div class="row g-0">
                    <div class="col-lg-5 position-relative">
                        <img src="https://images.unsplash.com/photo-1550246140-5119ae4790b8?q=80&w=2070&auto=format&fit=crop"
                            alt="Premium Tech" class="w-100 h-100 object-fit-cover" />
                        <div
                            class="position-absolute top-50 start-50 translate-middle text-center text-white w-100 px-4">
                            <span class="text-uppercase-wide small fw-bold mb-2 d-block">Tech Trend</span>
                            <h2 class="display-3 title-thin mb-4">Modern <br /> Lifestyle</h2>
                            <a href="Products.aspx?cat=1" class="btn-white-pill">Shop Electronics</a>
                        </div>
                    </div>
                    <div class="col-lg-7 bg-light p-5 p-lg-5 d-flex flex-column justify-content-center">
                        <div class="text-center mb-5">
                            <h3 class="text-uppercase-wide title-thin fs-2">Trending Now</h3>
                            <p class="text-muted">Most loved items this week</p>
                        </div>
                        <div class="row g-4">
                            <asp:Repeater ID="rptTrending" runat="server">
                                <ItemTemplate>
                                    <div class="col-md-4">
                                        <div class="product-card-rich">
                                            <div class="card-image-wrapper">
                                                <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                                    <img src='<%# SafeAttribute(Eval("ImageUrl")) %>'
                                                        class="rich-img-main" />
                                                </a>

                                                <div class="card-side-actions">
                                                    <asp:LinkButton ID="btnWishlist1" runat="server"
                                                        CssClass="action-btn" CommandArgument='<%# Eval("ProductId") %>'
                                                        data-product-id='<%# Eval("ProductId") %>'
                                                        OnClientClick="return toggleWishlist(this);"><i
                                                            class="bi bi-heart"></i>
                                                    </asp:LinkButton>
                                                    <a href="javascript:void(0)" class="action-btn qv-trigger"
                                                        data-id='<%# Eval("ProductId") %>'
                                                        data-name='<%# Eval("Name").ToString().Replace("\"", "&quot;") %>'
                                                        data-price='<%# Eval("Price") %>'
                                                        data-img='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                                        data-desc='Premium quality product from SastoSale.'
                                                        data-category='<%# Eval("CategoryId") %>'
                                                        data-rating='<%# Eval("AvgRating") %>'
                                                        data-reviews='<%# Eval("ReviewCount") %>'>
                                                        <i class="bi bi-eye"></i>
                                                    </a>
                                                </div>
                                            </div>
                                            <div class="card-details">
                                                <span class="card-title">
                                                    <%# Eval("Name") %>
                                                </span>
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
                                                <asp:LinkButton ID="btnAddCart" runat="server"
                                                    CssClass="btn-add-cart-full"
                                                    CommandArgument='<%# Eval("ProductId") %>'
                                                    data-product-id='<%# Eval("ProductId") %>'
                                                    OnClientClick="return quickAdd(this);">
                                                    <i class="bi bi-bag"></i> Add To Cart
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>

                            <%-- Fallback items for preview --%>
                                <% if(rptTrending.Items.Count==0) { %>
                                    <div class="col-md-4">
                                        <div class="product-card-rich">
                                            <div class="card-image-wrapper">
                                                <img src="../Assets/images/Regular_Fit_Brushed_Overshirt_1a_e48320ce-d4c1-4004-8111-baab6cf9fbdc_500x.jpg"
                                                    class="rich-img-main" />
                                                <div class="card-side-actions">
                                                    <button class="action-btn" type="button"><i
                                                            class="bi bi-heart"></i></button>
                                                    <button class="action-btn" type="button"><i
                                                            class="bi bi-eye"></i></button>
                                                </div>
                                            </div>
                                            <div class="card-details">
                                                <span class="card-title">Brushed Overshirt</span>
                                                <span class="card-price">Rs. 4,500</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="product-card-rich">
                                            <div class="card-image-wrapper">
                                                <img src="../Assets/images/Mini_Skirt_Ruffle_Gipe_1a_500x.jpg"
                                                    class="rich-img-main" />
                                                <div class="card-side-actions">
                                                    <button class="action-btn" type="button"><i
                                                            class="bi bi-heart"></i></button>
                                                    <button class="action-btn qv-trigger" type="button" data-id="0"
                                                        data-name="Premium Item" data-price="2900"
                                                        data-img="../Assets/images/Regular_Fit_Brushed_Overshirt_1a_e48320ce-d4c1-4004-8111-baab6cf9fbdc_500x.jpg">
                                                        <i class="bi bi-eye"></i>
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="card-details">
                                                <span class="card-title">Ruffle Gipe Skirt</span>
                                                <span class="card-price">Rs. 3,200</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="product-card-rich">
                                            <div class="card-image-wrapper">
                                                <img src="../Assets/images/Elastic_Waistband_Fabric_Pants_1a_12f266a0-7f44-4e63-8a2a-da44ab7152ac_500x.jpg"
                                                    class="rich-img-main" />
                                                <div class="card-side-actions">
                                                    <button class="action-btn" type="button"><i
                                                            class="bi bi-heart"></i></button>
                                                    <button class="action-btn qv-trigger" type="button" data-id="0"
                                                        data-name="Premium Item" data-price="2900"
                                                        data-img="../Assets/images/Regular_Fit_Brushed_Overshirt_1a_e48320ce-d4c1-4004-8111-baab6cf9fbdc_500x.jpg">
                                                        <i class="bi bi-eye"></i>
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="card-details">
                                                <span class="card-title">Waistband Pants</span>
                                                <span class="card-price">Rs. 2,900</span>
                                            </div>
                                        </div>
                                    </div>
                                    <% } %>
                        </div>
                    </div>
                </div>
            </section>

            <!-- New Arrivals Section -->
            <section class="section">
                <div class="container">
                    <div class="text-center mb-5">
                        <h3 class="text-uppercase-wide title-thin fs-2">New Arrivals</h3>
                        <p class="text-muted">Explore our latest additions</p>
                    </div>
                    <div class="product-grid">
                        <asp:Repeater ID="rptNewArrivals" runat="server">
                            <ItemTemplate>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                            <img src='<%# SafeAttribute(Eval("ImageUrl")) %>' class="rich-img-main" />
                                        </a>

                                        <div class="card-side-actions">
                                            <asp:LinkButton ID="btnWishlist2" runat="server" CssClass="action-btn"
                                                CommandArgument='<%# Eval("ProductId") %>'
                                                data-product-id='<%# Eval("ProductId") %>'
                                                OnClientClick="return toggleWishlist(this);">
                                                <i class="bi bi-heart"></i>
                                            </asp:LinkButton>
                                            <button type="button" class="action-btn qv-trigger"
                                                data-id='<%# Eval("ProductId") %>'
                                                data-name='<%# Eval("Name").ToString().Replace("\"", "&quot;") %>'
                                                data-price='<%# Eval("Price") %>'
                                                data-img='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                                data-desc="Experience premium comfort and style with this exclusively crafted piece from SastoSale. Designed for modern living using high-quality materials."
                                                data-category='<%# Eval("CategoryId") %>'
                                                data-rating='<%# Eval("AvgRating") %>'
                                                data-reviews='<%# Eval("ReviewCount") %>'>
                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">
                                            <%# Eval("Name") %>
                                        </span>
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
                                        <asp:LinkButton ID="btnAddCartNew" runat="server" CssClass="btn-add-cart-full"
                                            CommandArgument='<%# Eval("ProductId") %>'
                                            data-product-id='<%# Eval("ProductId") %>'
                                            OnClientClick="return quickAdd(this);">
                                            <i class="bi bi-bag"></i> Add To Cart
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <%-- Fallback static items if repeater is not bound --%>
                            <% if(rptNewArrivals.Items.Count==0) { %>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <span class="badge-sale">New</span>
                                        <img src="../Assets/images/Ribbed_Tank_Top_1a_6a08b494-53de-40ad-87c0-c22c690760a6_500x.jpg"
                                            class="rich-img-main" />
                                        <div class="card-side-actions">
                                            <button class="action-btn" type="button"><i
                                                    class="bi bi-heart"></i></button>
                                            <button class="action-btn" type="button"><i class="bi bi-eye"></i></button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">Ribbed Tank Top</span>
                                        <span class="card-price">Rs. 1,500</span>
                                    </div>
                                </div>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <img src="../Assets/images/Tie_Neck_Sleeveless_T_Shirt_1a_500x.jpg"
                                            class="rich-img-main" />
                                        <div class="card-side-actions">
                                            <button class="action-btn" type="button"><i
                                                    class="bi bi-heart"></i></button>
                                            <button class="action-btn" type="button"><i class="bi bi-eye"></i></button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">Sleeveless T-Shirt</span>
                                        <span class="card-price">Rs. 1,800</span>
                                    </div>
                                </div>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <img src="../Assets/images/Wide_Leg_Pants_With_Slit_1a_500x.jpg"
                                            class="rich-img-main" />
                                        <div class="card-side-actions">
                                            <button class="action-btn" type="button"><i
                                                    class="bi bi-heart"></i></button>
                                            <button class="action-btn" type="button"><i class="bi bi-eye"></i></button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">Wide Leg Pants</span>
                                        <span class="card-price">Rs. 3,500</span>
                                    </div>
                                </div>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <img src="../Assets/images/High_Waisted_Running_Shorts_1a_f2cda8ac-506b-4466-9ca8-89ca170fd421_500x.jpg"
                                            class="rich-img-main" />
                                        <div class="card-side-actions">
                                            <button class="action-btn" type="button"><i
                                                    class="bi bi-heart"></i></button>
                                            <button class="action-btn" type="button"><i class="bi bi-eye"></i></button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">Running Shorts</span>
                                        <span class="card-price">Rs. 2,200</span>
                                    </div>
                                </div>
                                <% } %>
                    </div>
                </div>
            </section>



            <!-- Women's Fashion Section -->
            <section class="section border-top">
                <div class="container">
                    <div class="d-flex justify-content-between align-items-end mb-5">
                        <div>
                            <h3 class="text-uppercase-wide title-thin fs-2">Women's Collection</h3>
                            <p class="text-muted m-0">Grace and Style</p>
                        </div>
                        <a href="Products.aspx?cat=2"
                            class="text-dark text-uppercase-wide border-bottom pb-1 small">View
                            All</a>
                    </div>
                    <div class="product-grid">
                        <asp:Repeater ID="rptWomenFashion" runat="server">
                            <ItemTemplate>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                            <img src='<%# SafeAttribute(Eval("ImageUrl")) %>' class="rich-img-main" />
                                        </a>

                                        <div class="card-side-actions">
                                            <asp:LinkButton ID="btnWishlist3" runat="server" CssClass="action-btn"
                                                CommandArgument='<%# Eval("ProductId") %>'
                                                data-product-id='<%# Eval("ProductId") %>'
                                                OnClientClick="return toggleWishlist(this);">
                                                <i class="bi bi-heart"></i>
                                            </asp:LinkButton>
                                            <button type="button" class="action-btn qv-trigger"
                                                data-id='<%# Eval("ProductId") %>'
                                                data-name='<%# Eval("Name").ToString().Replace("\"", "&quot;") %>'
                                                data-price='<%# Eval("Price") %>'
                                                data-img='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                                data-desc="Experience premium comfort and style with this exclusively crafted piece from SastoSale. Designed for modern living using high-quality materials."
                                                data-category='<%# Eval("CategoryId") %>'
                                                data-rating='<%# Eval("AvgRating") %>'
                                                data-reviews='<%# Eval("ReviewCount") %>'>
                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">
                                            <%# Eval("Name") %>
                                        </span>
                                        <div class="product-rating small mb-2 d-flex align-items-center gap-1"
                                            style="font-size: 10px;">
                                            <div class="stars">
                                                <%# GetStars(Eval("AvgRating")) %>
                                            </div>
                                            <span class="text-muted">(<%# Eval("ReviewCount") %>)</span>
                                        </div>
                                        <span class="card-price">Rs. <%# Eval("Price", "{0:N0}" ) %></span>
                                        <div class="swatches-size">
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">S</button>
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">M</button>
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">L</button>
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">XL</button>
                                        </div>
                                        <asp:LinkButton ID="btnAddCart" runat="server" CssClass="btn-add-cart-full"
                                            CommandArgument='<%# Eval("ProductId") %>'
                                            data-product-id='<%# Eval("ProductId") %>'
                                            OnClientClick="return quickAdd(this);">
                                            <i class="bi bi-bag"></i> Add To Cart
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </section>

            <!-- Men's Fashion Section -->
            <section class="section border-top">
                <div class="container">
                    <div class="d-flex justify-content-between align-items-end mb-5">
                        <div>
                            <h3 class="text-uppercase-wide title-thin fs-2">Men's Wardrobe</h3>
                            <p class="text-muted m-0">Modern and Minimal</p>
                        </div>
                        <a href="Products.aspx?cat=3"
                            class="text-dark text-uppercase-wide border-bottom pb-1 small">View
                            All</a>
                    </div>
                    <div class="product-grid">
                        <asp:Repeater ID="rptMenFashion" runat="server">
                            <ItemTemplate>
                                <div class="product-card-rich">
                                    <div class="card-image-wrapper">
                                        <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                            <img src='<%# SafeAttribute(Eval("ImageUrl")) %>' class="rich-img-main" />
                                        </a>

                                        <div class="card-side-actions">
                                            <asp:LinkButton ID="btnWishlist4" runat="server" CssClass="action-btn"
                                                CommandArgument='<%# Eval("ProductId") %>'
                                                data-product-id='<%# Eval("ProductId") %>'
                                                OnClientClick="return toggleWishlist(this);">
                                                <i class="bi bi-heart"></i>
                                            </asp:LinkButton>
                                            <button type="button" class="action-btn qv-trigger"
                                                data-id='<%# Eval("ProductId") %>'
                                                data-name='<%# Eval("Name").ToString().Replace("\"", "&quot;") %>'
                                                data-price='<%# Eval("Price") %>'
                                                data-img='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                                data-desc="Experience premium comfort and style with this exclusively crafted piece from SastoSale. Designed for modern living using high-quality materials."
                                                data-category='<%# Eval("CategoryId") %>'
                                                data-rating='<%# Eval("AvgRating") %>'
                                                data-reviews='<%# Eval("ReviewCount") %>'>
                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </div>
                                    </div>
                                    <div class="card-details">
                                        <span class="card-title">
                                            <%# Eval("Name") %>
                                        </span>
                                        <div class="product-rating small mb-2 d-flex align-items-center gap-1"
                                            style="font-size: 10px;">
                                            <div class="stars">
                                                <%# GetStars(Eval("AvgRating")) %>
                                            </div>
                                            <span class="text-muted">(<%# Eval("ReviewCount") %>)</span>
                                        </div>
                                        <span class="card-price">Rs. <%# Eval("Price", "{0:N0}" ) %></span>
                                        <div class="swatches-size">
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">S</button>
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">M</button>
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">L</button>
                                            <button type="button" class="size-box"
                                                onclick="selectSize(this); event.stopPropagation();">XL</button>
                                        </div>
                                        <asp:LinkButton ID="btnAddCart" runat="server" CssClass="btn-add-cart-full"
                                            CommandArgument='<%# Eval("ProductId") %>'
                                            data-product-id='<%# Eval("ProductId") %>'
                                            OnClientClick="return quickAdd(this);">
                                            <i class="bi bi-bag"></i> Add To Cart
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </section>

            <!-- Summer Selling Points Section -->
            <section class="section bg-soft">
                <div class="container">
                    <div class="text-center mb-5">
                        <span class="text-uppercase-wide small fw-bold text-muted">The Beach Ready Narrative</span>
                        <h3 class="display-5 title-thin mt-2">Effortless Summer Elegance</h3>
                        <p class="text-muted mx-auto" style="max-width: 600px;">
                            We don't just sell clothes; we sell the feeling of a perfect summer day.
                            Our collection is built for the sunny side of life.
                        </p>
                    </div>

                    <div class="summer-features-grid">
                        <div class="summer-feature-card">
                            <div class="feature-icon-wrapper">
                                <i class="bi bi-wind"></i>
                            </div>
                            <h5 class="text-uppercase-wide small fw-bold">Ultra Breathable</h5>
                            <p class="text-muted small">Crafted from 100% premium linen that keeps you sweat-free even
                                in
                                30°C heat.</p>
                            <span class="benefit-tag">Summer Breeze Effect</span>
                        </div>

                        <div class="summer-feature-card">
                            <div class="feature-icon-wrapper">
                                <i class="bi bi-droplets"></i>
                            </div>
                            <h5 class="text-uppercase-wide small fw-bold">Quick-Dry Tech</h5>
                            <p class="text-muted small">From the waves to the beach-side cafe in minutes. Comfort that
                                moves
                                with you.</p>
                            <span class="benefit-tag">Wave to Cafe</span>
                        </div>

                        <div class="summer-feature-card">
                            <div class="feature-icon-wrapper">
                                <i class="bi bi-stars"></i>
                            </div>
                            <h5 class="text-uppercase-wide small fw-bold">Premium Fit</h5>
                            <p class="text-muted small">Modern tailored cuts that look sharp in every holiday photo.
                                Clean
                                and minimalist.</p>
                            <span class="benefit-tag">Holiday Ready</span>
                        </div>
                    </div>

                    <div class="row mt-5 pt-5 align-items-center">
                        <div class="col-lg-6 mb-4 mb-lg-0">
                            <img src="https://images.unsplash.com/photo-1519085185966-70e0cd26438e?q=80&w=2070&auto=format&fit=crop"
                                class="w-100 rounded shadow-sm" alt="Men's Beach Fashion" />
                        </div>
                        <div class="col-lg-6 ps-lg-5">
                            <h4 class="title-thin mb-4">Why Choose Our Collection?</h4>
                            <div class="table-responsive">
                                <table class="table benefit-table">
                                    <thead>
                                        <tr>
                                            <th>What it is</th>
                                            <th>What it does for you</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td><strong>Natural Linen</strong></td>
                                            <td>Naturally moisture-wicking and eco-friendly comfort.</td>
                                        </tr>
                                        <tr>
                                            <td><strong>Tailored Modern Cut</strong></td>
                                            <td>Ensures you look sharp, not baggy, in high heat.</td>
                                        </tr>
                                        <tr>
                                            <td><strong>Neutral Earth Tones</strong></td>
                                            <td>Easy to mix and match. One outfit, endless styles.</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="mt-4">
                                <p class="small text-muted mb-4"><em>"This isn't just a shirt; it's a summer breeze you
                                        can
                                        wear."</em></p>
                                <a href="Products.aspx?cat=2" class="btn-premium">Explore Collection</a>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Lookbook Section -->
            <section class="section py-0">
                <div class="row g-0">
                    <div class="col-md-6 position-relative">
                        <img src="https://images.unsplash.com/photo-1552374196-1ab2a1c593e8?q=80&w=1974&auto=format&fit=crop"
                            alt="Men's Lookbook" class="w-100 object-fit-cover" style="height: 600px;" />
                        <div class="position-absolute bottom-0 start-0 p-5 text-white">
                            <span class="text-uppercase-wide small fw-bold mb-2 d-block">Premium Menswear</span>
                            <h3 class="display-5 title-thin mb-4">Tailored <br /> For Excellence</h3>
                            <p class="mb-4 small opacity-75 d-none d-md-block" style="max-width: 300px;">Redefine your
                                style
                                with our signature tailored collection for the modern man.</p>
                            <a href="Products.aspx?cat=3" class="text-white text-uppercase-wide border-bottom pb-2">Shop
                                Men's</a>
                        </div>
                    </div>
                    <div class="col-md-6 position-relative">
                        <img src="https://images.unsplash.com/photo-1468495244123-6c6c332eeece?q=80&w=2042&auto=format&fit=crop"
                            alt="Electronics Lookbook" class="w-100 object-fit-cover" style="height: 600px;" />
                        <div class="position-absolute bottom-0 start-0 p-5 text-white">
                            <span class="text-uppercase-wide small fw-bold mb-2 d-block">Smart Innovation</span>
                            <h3 class="display-5 title-thin mb-4">Evolve <br /> Your Space</h3>
                            <p class="mb-4 small opacity-75 d-none d-md-block" style="max-width: 300px;">Discover
                                technology
                                that fits seamlessly into your minimalist lifestyle.</p>
                            <a href="Products.aspx?cat=1" class="text-white text-uppercase-wide border-bottom pb-2">Shop
                                Electronics</a>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Social Proof Section -->
            <section class="section text-center bg-white">
                <div class="container">
                    <h4 class="text-uppercase-wide small fw-bold mb-5">Follow Us @SastoSale</h4>
                    <div class="row g-2">
                        <div class="col-lg-2 col-4"><img
                                src="../Assets/images/Gallery_1_f0ca4322-3a33-499c-8a3f-898beb53c930_450x600.jpg"
                                class="w-100" /></div>
                        <div class="col-lg-2 col-4"><img
                                src="../Assets/images/Gallery_2_59c86603-49dc-42d9-91a6-5b5f314b0017_450x600.jpg"
                                class="w-100" /></div>
                        <div class="col-lg-2 col-4"><img
                                src="../Assets/images/Gallery_3_47758e14-1b3c-45d2-a4db-834292d6c60f_450x600.jpg"
                                class="w-100" /></div>
                        <div class="col-lg-2 col-4"><img
                                src="../Assets/images/Gallery_4_00924806-7824-4234-b02b-f95fc59c0a74_450x600.jpg"
                                class="w-100" /></div>
                        <div class="col-lg-2 col-4"><img
                                src="../Assets/images/Gallery_5_a1da57de-0c69-4212-9e6a-e098b2681c6a_450x600.jpg"
                                class="w-100" /></div>
                        <div class="col-lg-2 col-4"><img
                                src="../Assets/images/Gallery_6_a7dc110d-a080-4c2d-9b0f-1b9a874dfd2d_450x600.jpg"
                                class="w-100" /></div>
                    </div>
                </div>
            </section>


        </asp:Content>
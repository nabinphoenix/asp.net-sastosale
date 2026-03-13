<%@ Page Title="Product Details - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="SastoSaleNepal.Guest.ProductDetails" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .product-image-gallery {
                position: sticky;
                top: 100px;
            }

            .main-img-wrapper {
                background: var(--soft-gray);
                aspect-ratio: 4/5;
                margin-bottom: 20px;
                overflow: hidden;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .main-img-wrapper img {
                max-width: 100%;
                max-height: 100%;
                object-fit: contain;
                transition: transform 0.8s ease;
            }

            .main-img-wrapper:hover img {
                transform: scale(1.05);
            }

            .details-col {
                padding-left: 50px;
            }

            @media (max-width: 991px) {
                .details-col {
                    padding-left: 12px;
                    margin-top: 40px;
                }
            }

            .breadcrumb-minimal {
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 2px;
                margin-bottom: 40px;
            }

            .product-title-large {
                font-size: 36px;
                font-weight: 300;
                margin-bottom: 15px;
                letter-spacing: 1px;
            }

            .product-price-large {
                font-size: 24px;
                font-weight: 600;
                margin-bottom: 40px;
                display: block;
            }

            .selector-label {
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-bottom: 15px;
                display: block;
                color: #666;
            }

            .quantity-spinner {
                display: flex;
                align-items: center;
                border: 1px solid var(--border-color);
                width: fit-content;
                margin-bottom: 40px;
            }

            .qty-btn {
                border: none;
                background: none;
                padding: 10px 20px;
                cursor: pointer;
                font-size: 18px;
                color: #666;
                transition: var(--transition);
            }

            .qty-btn:hover {
                color: var(--primary);
            }

            .qty-input {
                width: 60px;
                text-align: center;
                border: none;
                border-left: 1px solid var(--border-color);
                border-right: 1px solid var(--border-color);
                font-weight: 600;
                height: 45px;
            }

            .accordion-button::after {
                background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16' fill='%23000'%3e%3cpath fill-rule='evenodd' d='M1.646 4.646a.5.5 0 0 1 .708 0L8 10.293l5.646-5.647a.5.5 0 0 1 .708.708l-6 6a.5.5 0 0 1-.708 0l-6-6a.5.5 0 0 1 0-.708z'/%3e%3c/svg%3e");
            }

            /* Review Mode Flex System */
            /* Review Mode Layout */
            /* Review Mode Layout */
            @media (min-width: 992px) {
                .is-review-mode .main-content-row {
                    display: none !important;
                }

                .is-review-mode .reviews-full-section {
                    margin-top: 30px !important;
                    padding-top: 0 !important;
                    border-top: none !important;
                }

                .is-review-mode .product-anchor-box {
                    background: #fff;
                    padding: 40px;
                    border: 1px solid #f0f0f0;
                    border-radius: 12px;
                    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.04);
                    transition: all 0.6s cubic-bezier(0.165, 0.84, 0.44, 1);
                }

                .is-review-mode .product-anchor-box:hover {
                    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.08);
                    transform: translateY(-8px);
                }

                .is-review-mode .review-item {
                    background: #fff;
                    padding: 30px;
                    border: 1px solid #f5f5f5;
                    border-radius: 8px;
                    margin-bottom: 30px !important;
                    transition: var(--transition);
                }

                .is-review-mode .review-item:hover {
                    border-color: var(--primary);
                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.02);
                }
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ScriptManager runat="server" EnablePageMethods="true" />
        <div class="section">
            <div id="mainContainer" runat="server" class="container">
                <!-- Breadcrumbs -->
                <nav class="breadcrumb-minimal">
                    <a href="Home.aspx" class="text-muted">Home</a> /
                    <a href="Products.aspx" class="text-muted">Shop</a> /
                    <span class="text-dark">
                        <asp:Literal ID="litBreadcrumbName" runat="server"></asp:Literal>
                    </span>
                </nav>

                <div class="row main-content-row">
                    <!-- Image Gallery -->
                    <div class="col-lg-6 left-column">
                        <div class="product-image-gallery">
                            <div class="main-img-wrapper">
                                <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid" />
                            </div>
                        </div>
                    </div>

                    <!-- Product Content -->
                    <div class="col-lg-6 right-column">
                        <div class="details-col">
                            <span class="text-muted text-uppercase tracking-widest small d-block mb-2"
                                style="font-size: 10px;">
                                <asp:Literal ID="litCategory" runat="server"></asp:Literal>
                            </span>
                            <h1 class="product-title-large">
                                <asp:Literal ID="litName" runat="server"></asp:Literal>
                            </h1>
                            <span class="product-price-large">
                                Rs. <asp:Literal ID="litPrice" runat="server"></asp:Literal>
                            </span>

                            <div class="border-top border-bottom py-5 mb-5">
                                <p class="text-muted mb-0 lh-lg">
                                    <asp:Literal ID="litDescription" runat="server"></asp:Literal>
                                </p>
                            </div>

                            <div class="mb-5" id="sizeSelectorArea" runat="server">
                                <span class="selector-label">Select Size</span>
                                <div class="swatches-size justify-content-start">
                                    <button type="button" class="size-box"
                                        onclick="selectSize(this); event.stopPropagation();">S</button>
                                    <button type="button" class="size-box"
                                        onclick="selectSize(this); event.stopPropagation();">M</button>
                                    <button type="button" class="size-box"
                                        onclick="selectSize(this); event.stopPropagation();">L</button>
                                    <button type="button" class="size-box"
                                        onclick="selectSize(this); event.stopPropagation();">XL</button>
                                </div>
                                <asp:HiddenField ID="hfSelectedSize" runat="server" />
                            </div>

                            <div class="mb-5" id="shoppingControlsArea" runat="server">
                                <span class="selector-label">Quantity</span>
                                <div class="quantity-spinner">
                                    <button type="button" class="qty-btn" onclick="updateQty(-1)">-</button>
                                    <asp:TextBox ID="txtQty" runat="server" TextMode="Number" Text="1"
                                        CssClass="qty-input"></asp:TextBox>
                                    <button type="button" class="qty-btn" onclick="updateQty(1)">+</button>
                                </div>
                                <div class="mb-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="chkPdTerms">
                                        <label class="form-check-label small text-muted" for="chkPdTerms">
                                            I agree with the <a href="#"
                                                class="text-dark text-decoration-underline">terms and conditions</a>
                                        </label>
                                    </div>
                                </div>

                                <div class="d-grid gap-3 mb-5">
                                    <asp:LinkButton ID="btnAddToCart" runat="server"
                                        CssClass="btn-premium py-3 text-center text-white"
                                        OnClientClick="return validateAndAdd();" style="text-decoration: none;">
                                        Add to Shopping Bag
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnAddToWishlist" runat="server"
                                        CssClass="btn btn-outline-dark rounded-0 py-3 text-uppercase fw-bold"
                                        data-product-id='<%= Request.QueryString["id"] %>'
                                        OnClientClick="return toggleWishlist(this);"
                                        style="letter-spacing: 1px; font-size: 0.85rem;">
                                        Add to Wishlist
                                    </asp:LinkButton>
                                </div>

                                <!-- Info Toggles -->
                                <div class="accordion accordion-flush mt-5" id="productAccordion">
                                    <div class="accordion-item bg-transparent">
                                        <h2 class="accordion-header">
                                            <button
                                                class="accordion-button collapsed bg-transparent text-uppercase tracking-widest small fw-bold px-0 shadow-none"
                                                type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne">
                                                Product Details
                                            </button>
                                        </h2>
                                        <div id="collapseOne" class="accordion-collapse collapse"
                                            data-bs-parent="#productAccordion">
                                            <div class="accordion-body px-0 text-muted small lh-lg py-4">
                                                <asp:Literal ID="litSpecs" runat="server"></asp:Literal>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="accordion-item bg-transparent">
                                        <h2 class="accordion-header">
                                            <button
                                                class="accordion-button collapsed bg-transparent text-uppercase tracking-widest small fw-bold px-0 shadow-none"
                                                type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo">
                                                Shipping & Returns
                                            </button>
                                        </h2>
                                        <div id="collapseTwo" class="accordion-collapse collapse"
                                            data-bs-parent="#productAccordion">
                                            <div class="accordion-body px-0 text-muted small lh-lg py-4">
                                                Complimentary standard delivery on all domestic orders over Rs. 3,000.
                                                Returns may be initiated within 7 days of delivery.
                                                Items must be in original condition with all tags attached.
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Reviews Section -->
                <div class="section mt-5 border-top pt-5 reviews-full-section">
                    <div class="d-flex justify-content-between align-items-center mb-5">
                        <h2 class="title-thin text-uppercase tracking-widest fs-4 m-0">Customer Reviews</h2>
                        <div class="d-flex align-items-center gap-3">
                            <span class="fs-4 title-thin">
                                <asp:Literal ID="litAvgRating" runat="server">0</asp:Literal>
                            </span>
                            <div class="text-dark small"><i class="bi bi-star-fill"></i></div>
                            <span class="small text-muted text-uppercase tracking-widest" style="font-size: 10px;">(
                                <asp:Literal ID="litReviewCount" runat="server">0
                                </asp:Literal> reviews)
                            </span>
                        </div>
                    </div>

                    <div class="row g-5 align-items-start">
                        <!-- Left Column (Product Anchor) -->
                        <div class="col-lg-4">
                            <div class="product-anchor-box" style="position: sticky; top: 100px;">
                                <div class="main-img-wrapper"
                                    style="aspect-ratio: 4/5; background: var(--soft-gray); display: flex; align-items: center; justify-content: center; overflow: hidden; margin-bottom: 25px; border-radius: 4px;">
                                    <asp:Image ID="imgReviewProduct" runat="server" CssClass="img-fluid"
                                        style="max-width: 100%; max-height: 100%; object-fit: contain; transition: transform 0.8s ease;" />
                                </div>
                                <div class="px-2">
                                    <h3 class="fs-5 title-thin mb-2" style="font-weight: 400; letter-spacing: 0.5px;">
                                        <asp:Literal ID="litReviewProductName" runat="server"></asp:Literal>
                                    </h3>
                                    <div class="fw-bold fs-5 text-dark">
                                        Rs. <asp:Literal ID="litReviewProductPrice" runat="server"></asp:Literal>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Right Column (Review Forms and List) -->
                        <div class="col-lg-8">
                            <asp:Panel ID="pnlAddReview" runat="server" CssClass="mb-5 p-5 bg-soft" Visible="false">
                                <h6 class="text-uppercase tracking-widest small fw-bold mb-4">Share Your Experience
                                </h6>
                                <div class="row g-4">
                                    <div class="col-md-6">
                                        <label class="form-label-premium">Rating</label>
                                        <asp:DropDownList ID="ddlRating" runat="server"
                                            CssClass="form-control-premium w-100">
                                            <asp:ListItem Value="5">5 Stars</asp:ListItem>
                                            <asp:ListItem Value="4">4 Stars</asp:ListItem>
                                            <asp:ListItem Value="3">3 Stars</asp:ListItem>
                                            <asp:ListItem Value="2">2 Stars</asp:ListItem>
                                            <asp:ListItem Value="1">1 Star</asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label-premium">Your Comments</label>
                                        <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" Rows="4"
                                            CssClass="form-control-premium w-100"
                                            placeholder="Tell us what you think about this product...">
                                        </asp:TextBox>
                                    </div>
                                    <div class="col-12">
                                        <asp:Button ID="btnSubmitReview" runat="server" Text="Submit Review"
                                            CssClass="btn-premium btn-sm" OnClick="btnSubmitReview_Click" />
                                    </div>
                                </div>
                            </asp:Panel>

                            <asp:Panel ID="pnlLoginToReview" runat="server" Visible="false"
                                CssClass="mb-5 p-4 text-center bg-soft">
                                <p class="small text-muted text-uppercase tracking-widest m-0" style="font-size: 10px;">
                                    Please <a href="../Account/Login.aspx"
                                        class="fw-bold text-dark border-bottom">Login</a> to share your review.</p>
                            </asp:Panel>

                            <asp:Panel ID="pnlPurchaseRequired" runat="server" Visible="false"
                                CssClass="mb-5 p-4 text-center bg-soft">
                                <p class="small text-muted text-uppercase tracking-widest m-0" style="font-size: 10px;">
                                    Only customers who have <span class="text-dark fw-bold">purchased</span> this
                                    item
                                    and had it <span class="text-dark fw-bold">delivered</span> can leave a review.
                                </p>
                            </asp:Panel>

                            <div class="reviews-list">
                                <asp:Repeater ID="rptReviews" runat="server">
                                    <ItemTemplate>
                                        <div class="review-item mb-5 border-bottom pb-4">
                                            <div class="d-flex justify-content-between mb-3">
                                                <h6 class="fw-bold m-0 text-uppercase tracking-widest small">
                                                    <%# Eval("FullName") %>
                                                </h6>
                                                <span class="text-muted small text-uppercase tracking-widest"
                                                    style="font-size: 9px;">
                                                    <%# Eval("CreatedAt", "{0:MMM dd, yyyy}" ) %>
                                                </span>
                                            </div>
                                            <div class="text-dark small mb-3">
                                                <%# GetStars(Eval("Rating")) %>
                                            </div>
                                            <p class="text-muted mb-0 small lh-lg">
                                                <%# Eval("Comment") %>
                                            </p>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                                <asp:Panel ID="pnlNoReviews" runat="server" Visible="false" CssClass="text-center py-5">
                                    <p class="text-muted italic small">No reviews yet for this product.</p>
                                </asp:Panel>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function updateQty(delta) {
                const input = document.getElementById('<%= txtQty.ClientID %>');
                let val = parseInt(input.value) + delta;
                if (val < 1) val = 1;
                input.value = val;
            }

            function validateAndAdd() {
                const hfSize = document.getElementById('<%= hfSelectedSize.ClientID %>');
                const qtyInput = document.getElementById('<%= txtQty.ClientID %>');
                const productId = '<%= Request.QueryString["id"] %>';
                const sizeArea = document.getElementById('<%= sizeSelectorArea.ClientID %>');

                // If size selector is visible and no size chosen, block
                if (sizeArea && sizeArea.style.display !== 'none' && hfSize && !hfSize.value) {
                    showToast('Selection Required', 'Please select a size first', 'error');
                    return false;
                }

                const termsChk = document.getElementById('chkPdTerms');
                if (termsChk && !termsChk.checked) {
                    showToast('Terms Required', 'Please agree to the terms and conditions', 'warning');
                    return false;
                }

                if (typeof PageMethods !== 'undefined' && PageMethods.AddToCart) {
                    const qty = parseInt(qtyInput ? qtyInput.value : 1) || 1;
                    const size = hfSize ? hfSize.value : null;

                    PageMethods.AddToCart(parseInt(productId), qty, size, function (result) {
                        if (result.success) {
                            updateCartCount(result.cartCount);
                            // Get product name, image, price from the page
                            var pName = document.querySelector('[id*="litName"]') ? document.querySelector('[id*="litName"]').innerText.trim() : 'Product';
                            var pImg = document.getElementById('<%= imgProduct.ClientID %>') ? document.getElementById('<%= imgProduct.ClientID %>').src : '';

                            // More robust parsing: remove anything NOT a digit or dot. 
                            // If the result has multiple dots (thousands?), remove all but the last one? 
                            // Or just remove all commas and then parse.
                            var pPriceText = document.querySelector('[id*="litPrice"]') ? document.querySelector('[id*="litPrice"]').innerText : '0';
                            var cleanPrice = pPriceText.replace(/,/g, '').replace(/[^\d.]/g, '');
                            var pPrice = parseFloat(cleanPrice) || 0;

                            var catId = result.categoryId || 0;
                            openAddToCartModalWithTotal(pName, pImg, pPrice, size, qty, result.cartTotal, productId, catId);
                        } else {
                            if (result.requireLogin) {
                                window.location.href = '../Account/Login.aspx?ReturnUrl=' + encodeURIComponent(window.location.pathname + window.location.search);
                            } else {
                                showToast('Error', result.message, 'error');
                            }
                        }
                    });
                }
                return false;
            }

        </script>
    </asp:Content>
<%@ Page Title="My Wishlist - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeFile="Wishlist.aspx.cs" Inherits="SastoSaleNepal.Customer.Wishlist" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .profile-wrapper {
                display: flex;
                gap: 2rem;
                margin-top: 3rem;
                margin-bottom: 3rem;
            }

            .profile-sidebar {
                width: 250px;
                flex-shrink: 0;
                display: none;
            }

            .profile-nav-link {
                display: block;
                padding: 12px 0;
                color: #666;
                text-decoration: none;
                border-bottom: 1px solid #eee;
                transition: all 0.3s;
                font-size: 0.95rem;
            }

            .profile-nav-link:hover,
            .profile-nav-link.active {
                color: #000;
                padding-left: 10px;
            }

            .profile-content {
                flex-grow: 1;
            }

            @media(min-width: 992px) {
                .profile-sidebar {
                    display: block;
                }
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="container">
            <div class="profile-wrapper">
                <aside class="profile-sidebar">
                    <h3 class="fw-light mb-4 text-uppercase fw-bold small" style="letter-spacing: 1px;">Account</h3>
                    <nav>
                        <a href="Profile.aspx" class="profile-nav-link">Personal Info</a>
                        <a href="Orders.aspx" class="profile-nav-link">My Orders</a>
                        <a href="Wishlist.aspx" class="profile-nav-link active">Wishlist</a>
                        <a href="../Account/Logout.aspx" class="profile-nav-link">Logout</a>
                    </nav>
                </aside>

                <main class="profile-content">
                    <h2 class="fw-light mb-5 fs-3">My Wishlist</h2>

                    <asp:Repeater ID="rptWishlist" runat="server">
                        <ItemTemplate>
                            <div class="row align-items-center mb-4 pb-4 border-bottom">
                                <div class="col-3 col-md-2">
                                    <a href='/Guest/ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                        <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                            alt='<%# Eval("Name") %>' class="img-fluid" />
                                    </a>
                                </div>
                                <div class="col-9 col-md-6">
                                    <h5 class="mb-1"><a href='/Guest/ProductDetails.aspx?id=<%# Eval("ProductId") %>'
                                            class="text-dark text-decoration-none">
                                            <%# Eval("Name") %>
                                        </a></h5>
                                    <p class="mb-0 fw-bold">Rs. <%# Eval("Price", "{0:N0}" ) %>
                                    </p>
                                </div>
                                <div class="col-12 col-md-4 mt-3 mt-md-0 d-flex gap-2 justify-content-md-end">
                                    <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart"
                                        CssClass="btn btn-dark rounded-0 px-4 tooltip-hint" data-tooltip="Move to cart"
                                        OnCommand="AddToCart" CommandArgument='<%# Eval("ProductId") %>' />
                                    <!-- METAPHOR: Trash icon = delete, CONSTRAINTS: Custom confirm modal -->
                                    <asp:LinkButton ID="btnRemove" runat="server"
                                        CssClass="btn btn-outline-danger rounded-0 tooltip-hint wishlist-remove-btn"
                                        data-tooltip="Remove from wishlist" OnCommand="RemoveFromWishlist"
                                        CommandArgument='<%# Eval("WishlistId") %>'>
                                        <i class="bi bi-trash"></i>
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="pnlNoItems" runat="server" Visible="false" CssClass="empty-state">
                        <i class="bi bi-heart"></i>
                        <h3>Your wishlist is empty</h3>
                        <p>Save items you love to your wishlist. They'll be waiting for you when you're ready.</p>
                        <a href="../Guest/Products.aspx" class="btn-premium"
                            style="display:inline-block; padding:14px 28px;">Browse Products</a>
                    </asp:Panel>
                </main>
            </div>
        </div>

        <!-- Custom confirm modal for wishlist removal -->
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                document.querySelectorAll('.wishlist-remove-btn').forEach(function (btn) {
                    // Store the original href (contains __doPostBack call)
                    var postbackRef = btn.getAttribute('href');
                    // Remove the href so clicking doesn't auto-postback
                    btn.removeAttribute('href');
                    btn.style.cursor = 'pointer';

                    btn.addEventListener('click', function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        showConfirm(
                            'Remove from Wishlist',
                            'Are you sure you want to remove this item from your wishlist?',
                            function () {
                                // Execute the original ASP.NET postback
                                if (postbackRef && postbackRef.indexOf('__doPostBack') > -1) {
                                    eval(postbackRef.replace('javascript:', ''));
                                }
                            }
                        );
                        return false;
                    });
                });
            });
        </script>
    </asp:Content>
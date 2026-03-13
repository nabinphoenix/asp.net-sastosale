<%@ Page Title="My Shopping Bag - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="SastoSaleNepal.Customer.Cart" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="cart-section container">
            <!-- MAPPING: Back button points left = go back -->
            <a href="../Guest/Products.aspx" class="btn-back mb-3">
                <i class="bi bi-arrow-left"></i> Continue Shopping
            </a>
            <div class="cart-header">
                <h2 class="title-thin">Shopping Bag</h2>
            </div>

            <div class="row g-5">
                <div class="col-lg-8">
                    <div class="cart-items-scrollable">
                        <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                            <HeaderTemplate>
                                <div class="table-responsive">
                                    <table class="table cart-table align-middle mb-0">
                                        <thead class="sticky-top bg-white" style="z-index: 10;">
                                            <tr>
                                                <th colspan="2" style="border-top: none;">Product</th>
                                                <th style="border-top: none;">Price</th>
                                                <th class="text-center" style="border-top: none;">Quantity</th>
                                                <th class="text-end" style="border-top: none;">Total</th>
                                                <th style="border-top: none;"></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr class="cart-item">
                                    <td class="position-relative">
                                        <img src='<%# SafeAttribute(Eval("ImageUrl")) %>'
                                            alt='<%# SafeAttribute(Eval("Name")) %>' class="cart-item-img" />
                                        <a href="javascript:void(0)"
                                            class="qv-trigger position-absolute bottom-0 end-0 bg-white rounded-circle shadow-sm d-flex align-items-center justify-content-center"
                                            style="width: 36px; height: 36px; font-size: 16px; margin-bottom: 8px; margin-right: 8px; z-index: 100; border: 1px solid var(--border-color); color: var(--primary); text-decoration: none;"
                                            title="Quick View" data-id='<%# Eval("ProductId") %>'
                                            data-name='<%# SafeAttribute(Eval("Name")) %>'
                                            data-price='<%# Eval("Price") %>'
                                            data-img='<%# SafeAttribute(Eval("ImageUrl")) %>'
                                            data-desc='Premium quality product from SastoSale.'
                                            data-category='<%# Eval("CategoryId") %>'
                                            data-rating='<%# Eval("AvgRating") %>'
                                            data-reviews='<%# Eval("ReviewCount") %>'>
                                            <i class="bi bi-eye" style="pointer-events: none;"></i>
                                        </a>
                                    </td>
                                    <td>
                                        <div class="cart-item-info">
                                            <h4>
                                                <%# Eval("Name") %>
                                            </h4>
                                            <p class="text-muted small text-uppercase tracking-widest mb-1"
                                                style="font-size: 9px;">
                                                <%# Eval("CategoryName") %>
                                                    <%# Eval("Size").ToString() !="" ? " | Size: " + Eval("Size") : ""
                                                        %>
                                            </p>
                                            <span class="text-uppercase tracking-widest" style="font-size: 10px;">ID:
                                                #SS-
                                                <%# Eval("ProductId") %>
                                            </span>
                                        </div>
                                    </td>
                                    <td>
                                        <span>Rs. <%# Eval("Price", "{0:N0}" ) %></span>
                                    </td>
                                    <td class="text-center">
                                        <div class="qty-control mx-auto">
                                            <asp:LinkButton ID="btnMinus" runat="server" CommandName="UpdateQty"
                                                CommandArgument='<%# Eval("CartId") + "|-1" %>'><i
                                                    class="bi bi-dash"></i>
                                            </asp:LinkButton>
                                            <asp:TextBox ID="txtQty" runat="server" Text='<%# Eval("Quantity") %>'
                                                ReadOnly="true">
                                            </asp:TextBox>
                                            <asp:LinkButton ID="btnPlus" runat="server" CommandName="UpdateQty"
                                                CommandArgument='<%# Eval("CartId") + "|1" %>'><i
                                                    class="bi bi-plus"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </td>
                                    <td class="text-end">
                                        <span class="fw-bold">Rs. <%# (Convert.ToDecimal(Eval("Price")) *
                                                Convert.ToInt32(Eval("Quantity"))).ToString("N0") %></span>
                                    </td>
                                    <td class="text-end">
                                        <!-- AFFORDANCE: Tooltip on remove + CONSTRAINTS: Custom confirm modal -->
                                        <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove"
                                            CommandArgument='<%# Eval("CartId") %>'
                                            CssClass="text-muted tooltip-hint cart-remove-btn"
                                            data-tooltip="Remove item">
                                            <i class="bi bi-trash"></i>
                                        </asp:LinkButton>
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </tbody>
                                </table>
                    </div>
                    </FooterTemplate>
                    </asp:Repeater>
                </div>

                <asp:PlaceHolder ID="phEmptyCart" runat="server" Visible="false">
                    <div class="empty-state">
                        <i class="bi bi-bag-x"></i>
                        <h3>Your bag is empty</h3>
                        <p>Looks like you haven't added anything yet. Explore our collection and find something you
                            love.</p>
                        <a href="../Guest/Products.aspx" class="btn-premium"
                            style="display:inline-block; padding:14px 28px;">Explore Shop</a>
                    </div>
                </asp:PlaceHolder>
            </div>

            <div class="col-lg-4">
                <div class="cart-summary">
                    <h3 class="title-thin">Summary</h3>
                    <div class="d-flex justify-content-between mb-3 text-uppercase tracking-widest small">
                        <span class="text-muted">Subtotal</span>
                        <span class="fw-bold">Rs. <asp:Literal ID="litSubtotal" runat="server" Text="0">
                            </asp:Literal></span>
                    </div>
                    <div class="d-flex justify-content-between mb-4 text-uppercase tracking-widest small">
                        <span class="text-muted">Shipping</span>
                        <span class="text-dark">Calculated at checkout</span>
                    </div>
                    <div class="border-top pt-4 mb-4">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 mb-0 title-thin">Total</span>
                            <span class="h4 mb-0 fw-bold">Rs. <asp:Literal ID="litTotal" runat="server" Text="0">
                                </asp:Literal></span>
                        </div>
                    </div>

                    <asp:Button ID="btnCheckout" runat="server" Text="Checkout" CssClass="btn-premium w-100 mb-4"
                        OnClick="btnCheckout_Click" />

                    <div class="text-center">
                        <p class="small text-muted text-uppercase tracking-widest" style="font-size: 8px;">
                            <i class="bi bi-shield-check me-1"></i>Secure checkout ensured
                        </p>
                    </div>
                </div>
            </div>
        </div>
        </div>
        <!-- Custom confirm modal for cart removal -->
        <script>
            function toggleRegPass(id, btn) {
                const input = document.getElementById(id);
                if (input) {
                    const isPass = input.getAttribute('type') === 'password';
                    input.setAttribute('type', isPass ? 'text' : 'password');
                    const icon = btn.querySelector('i');
                    if (icon) {
                        icon.classList.toggle('bi-eye-slash');
                        icon.classList.toggle('bi-eye');
                    }
                }
            }

            document.addEventListener('DOMContentLoaded', function () {
                document.querySelectorAll('.cart-remove-btn').forEach(function (btn) {
                    // Capture the href before any manipulation - contains __doPostBack(...)
                    var postbackRef = btn.getAttribute('href') || '';
                    btn.style.cursor = 'pointer';

                    btn.addEventListener('click', function (e) {
                        e.preventDefault();
                        e.stopPropagation();

                        var capturedRef = postbackRef;
                        showConfirm(
                            'Remove Item',
                            'Are you sure you want to remove this item from your bag?',
                            function () {
                                // Execute the original ASP.NET postback
                                if (capturedRef && capturedRef.indexOf('__doPostBack') > -1) {
                                    // Extract event target and event argument from __doPostBack('target','argument')
                                    var match = capturedRef.match(/__doPostBack\('([^']+)','([^']*)'\)/);
                                    if (match) {
                                        __doPostBack(match[1], match[2]);
                                    }
                                }
                            }
                        );
                        return false;
                    });
                });
            });
        </script>
    </asp:Content>
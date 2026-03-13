<%@ Page Title="My Orders - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="SastoSaleNepal.Customer.Orders" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .status-badge {
                font-size: 9px;
                padding: 4px 12px;
                border-radius: 50px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            .status-pending {
                background: #fffbeb;
                color: #b45309;
            }

            .status-completed {
                background: #f0fdf4;
                color: #15803d;
            }

            .status-cancelled {
                background: #fef2f2;
                color: #b91c1c;
            }

            .order-item-card {
                padding: 25px;
                border-bottom: 1px solid var(--border-color);
                transition: var(--transition);
            }

            .order-item-card:hover {
                background: var(--soft-gray);
            }

            .order-item-card:last-child {
                border-bottom: none;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="container">
            <div class="profile-wrapper">
                <aside class="profile-sidebar">
                    <h3 class="title-thin mb-4">Account</h3>
                    <nav>
                        <a href="Profile.aspx" class="profile-nav-link">Personal Info</a>
                        <a href="Orders.aspx" class="profile-nav-link active">My Orders</a>
                        <a href="Wishlist.aspx" class="profile-nav-link">Wishlist</a>
                        <a href="../Account/Logout.aspx" class="profile-nav-link">Logout</a>
                    </nav>
                </aside>

                <main class="profile-content">
                    <div class="profile-content-card p-0">
                        <div class="p-4 border-bottom">
                            <h2 class="title-thin mb-0">Order History</h2>
                        </div>

                        <asp:Repeater ID="rptOrders" runat="server">
                            <ItemTemplate>
                                <div class="order-item-card">
                                    <div class="row align-items-center">
                                        <div class="col-md-3">
                                            <span class="text-muted text-uppercase tracking-widest d-block mb-1"
                                                style="font-size: 8px;">Order Date</span>
                                            <span class="fw-bold small">
                                                <%# Eval("OrderDate", "{0:MMM dd, yyyy}" ) %>
                                            </span>
                                        </div>
                                        <div class="col-md-3">
                                            <span class="text-muted text-uppercase tracking-widest d-block mb-1"
                                                style="font-size: 8px;">Order Reference</span>
                                            <span class="fw-bold small">#SS-ORD-<%# Eval("OrderId") %></span>
                                        </div>
                                        <div class="col-md-2">
                                            <span class="text-muted text-uppercase tracking-widest d-block mb-1"
                                                style="font-size: 8px;">Total</span>
                                            <span class="fw-bold small">Rs. <%# Eval("TotalAmount", "{0:N0}" ) %></span>
                                        </div>
                                        <div class="col-md-2 text-center">
                                            <span
                                                class='<%# "status-badge status-" + Eval("Status").ToString().ToLower() %>'>
                                                <%# Eval("Status") %>
                                            </span>
                                        </div>
                                        <div class="col-md-2 text-end">
                                            <a href='OrderDetails.aspx?id=<%# Eval("OrderId") %>'
                                                class="btn-premium btn-sm py-2 px-3 text-uppercase tracking-widest"
                                                style="font-size: 9px;">Details</a>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:PlaceHolder ID="phNoOrders" runat="server" Visible="false">
                            <div class="text-center py-5">
                                <i class="bi bi-bag-x display-1 text-light mb-4 d-block"></i>
                                <h4 class="title-thin">You haven't placed any orders yet.</h4>
                                <a href="../Guest/Products.aspx" class="btn-premium mt-4">Browse Collection</a>
                            </div>
                        </asp:PlaceHolder>
                    </div>
                </main>
            </div>
        </div>
    </asp:Content>
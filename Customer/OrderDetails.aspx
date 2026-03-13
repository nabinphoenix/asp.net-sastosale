<%@ Page Title="Order Details - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="OrderDetails.aspx.cs" Inherits="SastoSaleNepal.Customer.OrderDetails" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .order-item-detail {
                display: flex;
                align-items: center;
                gap: 20px;
                padding: 15px 0;
                border-bottom: 1px solid var(--border-color);
            }

            .order-item-detail:last-child {
                border-bottom: none;
            }

            .order-item-img {
                width: 60px;
                height: 60px;
                object-fit: cover;
                background: var(--soft-gray);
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
                    <div class="mb-4">
                        <a href="Orders.aspx"
                            class="text-muted text-uppercase tracking-widest small text-decoration-none">
                            <i class="bi bi-arrow-left me-2"></i>Back to History
                        </a>
                    </div>

                    <div class="row g-4">
                        <div class="col-lg-7">
                            <div class="profile-content-card">
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <h4 class="title-thin mb-0">Items in Order</h4>
                                    <asp:Label ID="lblStatus" runat="server"
                                        CssClass="badge bg-dark text-uppercase tracking-widest p-2"
                                        style="font-size: 9px;"></asp:Label>
                                </div>
                                <div class="order-items-list">
                                    <asp:Repeater ID="rptOrderItems" runat="server">
                                        <ItemTemplate>
                                            <div class="order-item-detail">
                                                <a href='../Guest/ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                                    <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Name") %>'
                                                        class="order-item-img" />
                                                </a>
                                                <div class="flex-grow-1">
                                                    <h6 class="fw-bold small mb-1">
                                                        <a href='../Guest/ProductDetails.aspx?id=<%# Eval("ProductId") %>'
                                                            class="text-dark text-decoration-none">
                                                            <%# Eval("Name") %>
                                                        </a>
                                                    </h6>
                                                    <span class="text-muted small text-uppercase tracking-widest"
                                                        style="font-size: 9px;">
                                                        Qty: <%# Eval("Quantity") %> x Rs. <%#
                                                                Eval("UnitPrice", "{0:N0}" ) %>
                                                                <%# Eval("Size").ToString() !="" ? " | Size: " +
                                                                    Eval("Size") : "" %>
                                                    </span>
                                                    <asp:Panel runat="server"
                                                        Visible='<%# Eval("Status").ToString() == "Delivered" %>'
                                                        style="margin-top: 5px;">
                                                        <a href='../Guest/ProductDetails.aspx?id=<%# Eval("ProductId") %>&mode=review#reviews'
                                                            class="btn btn-outline-primary"
                                                            style="font-size: 10px; padding: 2px 8px; border-radius: 4px;">Write
                                                            Review</a>
                                                    </asp:Panel>
                                                </div>
                                                <div class="fw-bold small text-end">
                                                    Rs. <%# (Convert.ToDecimal(Eval("UnitPrice")) *
                                                        Convert.ToInt32(Eval("Quantity"))).ToString("N0") %>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-5">
                            <div class="profile-content-card mb-4">
                                <h4 class="title-thin mb-4">Delivery Details</h4>
                                <div class="mb-3">
                                    <label class="text-muted text-uppercase tracking-widest small d-block mb-1"
                                        style="font-size: 8px;">Shipping Address</label>
                                    <p class="fw-bold small mb-0">
                                        <asp:Literal ID="litAddress" runat="server"></asp:Literal>
                                    </p>
                                </div>
                                <div>
                                    <label class="text-muted text-uppercase tracking-widest small d-block mb-1"
                                        style="font-size: 8px;">Payment via</label>
                                    <p class="fw-bold small mb-0">
                                        <asp:Literal ID="litPaymentMethod" runat="server"></asp:Literal>
                                    </p>
                                </div>
                            </div>

                            <div class="profile-content-card">
                                <h4 class="title-thin mb-4">Summary</h4>
                                <div class="d-flex justify-content-between mb-2 small text-uppercase tracking-widest">
                                    <span class="text-muted">Subtotal</span>
                                    <span>Rs. <asp:Literal ID="litSubtotal" runat="server"></asp:Literal></span>
                                </div>
                                <div class="d-flex justify-content-between mb-3 small text-uppercase tracking-widest">
                                    <span class="text-muted">Shipping</span>
                                    <span class="text-success fw-bold">FREE</span>
                                </div>
                                <hr />
                                <div class="d-flex justify-content-between align-items-center pt-2">
                                    <span class="h5 mb-0 title-thin">Total Paid</span>
                                    <span class="h4 mb-0 fw-bold">Rs. <asp:Literal ID="litTotal" runat="server">
                                        </asp:Literal></span>
                                </div>
                            </div>

                            <!-- NEW: Order Feedback Section -->
                            <asp:Panel ID="pnlOrderFeedback" runat="server" CssClass="profile-content-card mt-4"
                                Visible="false">
                                <h4 class="title-thin mb-3">Order Experience</h4>
                                <p class="text-muted small mb-4">How was your overall experience with this order?</p>

                                <div class="mb-3">
                                    <label class="form-label-premium">Rating</label>
                                    <asp:DropDownList ID="ddlOrderRating" runat="server"
                                        CssClass="form-control-premium">
                                        <asp:ListItem Value="5">5 - Excellent</asp:ListItem>
                                        <asp:ListItem Value="4">4 - Very Good</asp:ListItem>
                                        <asp:ListItem Value="3">3 - Good</asp:ListItem>
                                        <asp:ListItem Value="2">2 - Fair</asp:ListItem>
                                        <asp:ListItem Value="1">1 - Poor</asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label-premium">Comment</label>
                                    <asp:TextBox ID="txtOrderComment" runat="server" TextMode="MultiLine" Rows="3"
                                        CssClass="form-control-premium w-100"
                                        placeholder="e.g. Fast delivery, great packaging..."></asp:TextBox>
                                </div>

                                <asp:Button ID="btnSubmitOrderFeedback" runat="server" Text="Submit Feedback"
                                    CssClass="btn-premium w-100 py-3" OnClick="btnSubmitOrderFeedback_Click" />
                            </asp:Panel>

                            <asp:Panel ID="pnlFeedbackSubmitted" runat="server"
                                CssClass="profile-content-card mt-4 bg-light shadow-none" Visible="false">
                                <div class="text-center py-3">
                                    <i class="bi bi-check-circle-fill text-success fs-2 mb-2"></i>
                                    <h6 class="fw-bold small mb-1">Feedback Received</h6>
                                    <p class="text-muted small m-0">Thank you for helping us improve!</p>
                                </div>
                            </asp:Panel>
                        </div>
                    </div>
                </main>
            </div>
        </div>
    </asp:Content>
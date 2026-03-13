<%@ Page Title="Order Confirmed - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="SastoSaleNepal.Customer.OrderSuccess" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .success-container {
                max-width: 600px;
                margin: 0 auto;
                text-align: center;
                padding: 100px 20px;
            }

            .success-icon-wrapper {
                margin-bottom: 40px;
            }

            .success-icon-wrapper i {
                font-size: 80px;
                color: var(--primary);
                opacity: 0.8;
            }

            .order-number-badge {
                display: inline-block;
                padding: 10px 20px;
                background: var(--soft-gray);
                border: 1px solid var(--border-color);
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 2px;
                font-weight: 700;
                margin: 30px 0;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="container">
            <div class="success-container animate__animated animate__fadeIn">
                <% if (Request.QueryString["status"]=="failed" ) { %>
                    <div class="success-icon-wrapper">
                        <i class="bi bi-exclamation-circle text-danger"></i>
                    </div>
                    <h1 class="title-thin mb-4">Payment Unsuccessful</h1>
                    <p class="text-muted lh-lg">
                        We encountered an issue while processing your payment for order
                        <span class="text-dark fw-bold">#SS-ORD-<%= Request.QueryString["oid"] %></span>.
                        Please review your payment details and attempt again from your order history.
                    </p>
                    <div class="order-number-badge text-danger border-danger-subtle">Processing Error</div>
                    <% } else { %>
                        <div class="success-icon-wrapper">
                            <i class="bi bi-bag-check"></i>
                        </div>
                        <h1 class="title-thin mb-4">Thank You For Your Order</h1>
                        <p class="text-muted lh-lg">
                            Your purchase has been confirmed and is now being prepared for shipment.
                            A confirmation email with tracking details will be sent shortly.
                        </p>
                        <div class="order-number-badge">Reference: #SS-ORD-<%= Request.QueryString["oid"] %>
                        </div>
                        <% } %>

                            <div class="d-flex flex-column flex-md-row justify-content-center gap-3 mt-5">
                                <a href="../Guest/Products.aspx" class="btn-premium px-5">Continue Shopping</a>
                                <a href="Orders.aspx" class="btn-premium btn-soft px-5">View My Orders</a>
                            </div>
            </div>
        </div>
    </asp:Content>
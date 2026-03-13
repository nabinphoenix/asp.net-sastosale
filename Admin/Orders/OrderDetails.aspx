<%@ Page Title="Order Processing - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="OrderDetails.aspx.cs" Inherits="SastoSaleNepal.Admin.Orders.OrderDetails" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        Process Order #SS-<asp:Literal ID="litOrderIdTitle" runat="server"></asp:Literal>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="row g-4">
            <div class="col-lg-8">
                <div class="admin-card mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h5 class="fw-bold mb-0 text-uppercase small" style="letter-spacing: 1px;">Order Manifesto</h5>
                        <span
                            class='badge px-3 py-2 rounded-0 text-uppercase <asp:Literal ID="litStatusClass" runat="server"></asp:Literal>'
                            style="font-size: 10px; letter-spacing: 1px;">
                            <asp:Literal ID="litStatus" runat="server"></asp:Literal>
                        </span>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-borderless table-premium align-middle">
                            <thead>
                                <tr class="smaller text-uppercase text-muted"
                                    style="font-size: 10px; letter-spacing: 1px;">
                                    <th class="ps-0">Product Spec</th>
                                    <th class="text-center">Rate</th>
                                    <th class="text-center">Qty</th>
                                    <th class="text-end pe-0">Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptItems" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="ps-0">
                                                <div class="d-flex align-items-center gap-3">
                                                    <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt=""
                                                        class="border"
                                                        style="width: 48px; height: 60px; object-fit: cover; opacity: 0.9;" />
                                                    <div>
                                                        <div class="fw-bold text-uppercase small"
                                                            style="letter-spacing: 0.5px;">
                                                            <%# Eval("Name") %>
                                                        </div>
                                                        <div class="text-muted smaller" style="font-size: 11px;">CAT ID:
                                                            <%# Eval("CategoryId") %>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="text-center small">Rs. <%# Eval("UnitPrice", "{0:N0}" ) %>
                                            </td>
                                            <td class="text-center small">
                                                <%# Eval("Quantity") %>
                                            </td>
                                            <td class="text-end pe-0 fw-bold small">Rs. <%# Eval("Subtotal", "{0:N0}" )
                                                    %>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                            <tfoot>
                                <tr class="border-top border-dark">
                                    <td colspan="3" class="ps-0 pt-3 fw-bold text-uppercase small"
                                        style="letter-spacing: 1px;">Invoice Aggregate</td>
                                    <td class="text-end pe-0 pt-3 fw-bold text-primary fs-5">Rs. <asp:Literal
                                            ID="litGrandTotal" runat="server"></asp:Literal>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>

                <div class="admin-card">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Logistics Context</h5>
                    <div class="row g-4">
                        <div class="col-md-6">
                            <label class="label-caption mb-2">Recipient</label>
                            <h6 class="fw-bold text-uppercase small mb-1" style="letter-spacing: 0.5px;">
                                <asp:Literal ID="litCustomerName" runat="server"></asp:Literal>
                            </h6>
                            <p class="text-muted smaller mb-1"><i class="bi bi-envelope me-2"></i>
                                <asp:Literal ID="litCustomerEmail" runat="server"></asp:Literal>
                            </p>
                            <p class="text-muted smaller mb-0"><i class="bi bi-phone me-2"></i>
                                <asp:Literal ID="litCustomerPhone" runat="server"></asp:Literal>
                            </p>
                        </div>
                        <div class="col-md-6 border-start">
                            <label class="label-caption mb-2">Fulfillment Point</label>
                            <p class="mb-0 small fw-medium">
                                <asp:Literal ID="litAddress" runat="server"></asp:Literal>
                            </p>
                            <div class="mt-3 d-flex align-items-center gap-2 text-muted smaller"
                                style="font-size: 10px;">
                                <i class="bi bi-truck"></i> VERIFIED EXPEDITED SHIPPING
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="admin-card mb-4 border-primary">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Lifecycle Management</h5>
                    <div class="mb-4">
                        <label class="label-caption mb-2">Operational Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control-premium w-100">
                            <asp:ListItem Text="Pending Approval" Value="Pending"></asp:ListItem>
                            <asp:ListItem Text="Processing Order" Value="Processing"></asp:ListItem>
                            <asp:ListItem Text="Shipped to Customer" Value="Shipped"></asp:ListItem>
                            <asp:ListItem Text="Successfully Delivered" Value="Delivered"></asp:ListItem>
                            <asp:ListItem Text="Cancelled Order" Value="Cancelled"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <asp:Button ID="btnUpdateStatus" runat="server" Text="Update Order State"
                        CssClass="btn-premium w-100 py-3 mb-3" OnClick="btnUpdateStatus_Click" />
                    <p class="smaller text-muted text-center" style="font-size: 10px;">Last Sync: <asp:Literal
                            ID="litLastUpdate" runat="server"></asp:Literal>
                    </p>
                </div>

                <div class="admin-card text-center bg-soft">
                    <h6 class="fw-bold text-uppercase small mb-3" style="letter-spacing: 1px;">Documentation</h6>
                    <p class="smaller text-muted mb-4" style="font-size: 11px;">Generate a formal invoice for this
                        commercial transaction.</p>
                    <button type="button" class="btn btn-outline-dark w-100 py-2 text-uppercase fw-bold"
                        style="font-size: 11px; letter-spacing: 1px;">
                        <i class="bi bi-printer me-2"></i> PRINT RECORD
                    </button>
                </div>
            </div>
        </div>
    </asp:Content>
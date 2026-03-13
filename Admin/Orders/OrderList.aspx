<%@ Page Title="Manage Orders - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="OrderList.aspx.cs" Inherits="SastoSaleNepal.Admin.Orders.OrderList"
    MaintainScrollPositionOnPostback="true" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        Order Processing
    </asp:Content>

    <asp:Content ID="Content0" ContentPlaceHolderID="head" runat="server">
        <style>
            .pagination table {
                margin-bottom: 0;
            }

            .pagination td {
                padding: 0 2px;
                border: none;
            }

            .pagination a,
            .pagination span {
                display: block;
                padding: 6px 12px;
                border-radius: 0;
                text-decoration: none;
                font-weight: 700;
                font-size: 10px;
                text-transform: uppercase;
                letter-spacing: 1px;
                transition: var(--transition);
            }

            .pagination a {
                background: var(--white);
                color: var(--text-dark);
                border: 1px solid var(--border-color);
            }

            .pagination a:hover {
                background: var(--bg-soft);
                color: var(--primary);
            }

            .pagination span {
                background: var(--text-dark);
                color: var(--white);
                border: 1px solid var(--text-dark);
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="admin-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase" style="font-size: 14px; letter-spacing: 1px;">Lifecycle Tracking
                </h5>
                <asp:UpdatePanel ID="upFilter" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        <div class="d-flex gap-3 align-items-center">
                            <span class="label-caption" style="font-size: 10px;">Filter:</span>
                            <asp:DropDownList ID="ddlStatusFilter" runat="server"
                                CssClass="form-control-premium py-2 px-3" style="font-size: 11px; width: auto;"
                                AutoPostBack="true" OnSelectedIndexChanged="FilterOrders">
                                <asp:ListItem Text="All Orders" Value="All"></asp:ListItem>
                                <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                                <asp:ListItem Text="Processing" Value="Processing"></asp:ListItem>
                                <asp:ListItem Text="Shipped" Value="Shipped"></asp:ListItem>
                                <asp:ListItem Text="Delivered" Value="Delivered"></asp:ListItem>
                                <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>

            <div class="table-responsive table-responsive-stack">
                <asp:UpdatePanel ID="upOrders" runat="server">
                    <ContentTemplate>
                        <asp:GridView ID="gvOrders" runat="server"
                            CssClass="table table-borderless table-premium align-middle mb-0"
                            AutoGenerateColumns="False" gridlines="None" AllowPaging="True" PageSize="5"
                            OnPageIndexChanging="gvOrders_PageIndexChanging" PagerStyle-CssClass="pagination-row">
                            <Columns>
                                <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="ps-0"
                                    ItemStyle-CssClass="ps-0 fw-bold">
                                    <ItemTemplate>
                                        #SS-<%# Eval("OrderId") %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Customer">
                                    <ItemTemplate>
                                        <div class="fw-bold">
                                            <%# Eval("FullName") %>
                                        </div>
                                        <div class="text-muted smaller" style="font-size: 11px;">
                                            <%# Eval("Email") %>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Amount" HeaderStyle-CssClass="text-end"
                                    ItemStyle-CssClass="text-end fw-bold">
                                    <ItemTemplate>
                                        Rs. <%# Eval("TotalAmount", "{0:N0}" ) %>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-center"
                                    ItemStyle-CssClass="text-center">
                                    <ItemTemplate>
                                        <span
                                            class='badge px-3 py-2 rounded-pill <%# GetStatusClass(Eval("Status").ToString()) %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="OrderDate" HeaderText="Date"
                                    DataFormatString="{0:MMM dd, yyyy HH:mm}" HeaderStyle-CssClass="text-muted"
                                    ItemStyle-CssClass="text-muted small" />

                                <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-end pe-0"
                                    ItemStyle-CssClass="text-end pe-0">
                                    <ItemTemplate>
                                        <a href='OrderDetails.aspx?id=<%# Eval("OrderId") %>'
                                            class="btn-premium py-2 px-3" style="font-size: 10px; letter-spacing: 1px;">
                                            DETAILS <i class="bi bi-arrow-right ms-1"></i>
                                        </a>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerSettings Mode="NumericFirstLast" PageButtonCount="5" FirstPageText="&laquo; First"
                                LastPageText="Last &raquo;" />
                        </asp:GridView>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="ddlStatusFilter" EventName="SelectedIndexChanged" />
                    </Triggers>
                </asp:UpdatePanel>
            </div>
        </div>
    </asp:Content>
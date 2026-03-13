<%@ Page Title="Dashboard - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="SastoSaleNepal.Admin.Dashboard"
    MaintainScrollPositionOnPostback="true" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .stat-card {
                background: var(--white);
                border: 1px solid var(--border-color);
                padding: 30px;
                transition: var(--transition);
                height: 100%;
                position: relative;
                overflow: hidden;
            }

            .stat-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.05);
            }

            .stat-header {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 20px;
            }

            .stat-icon {
                font-size: 1.5rem;
                color: var(--primary);
                width: 48px;
                height: 48px;
                background: var(--soft-gray);
                display: flex;
                align-items: center;
                justify-content: center;
                transition: var(--transition);
            }

            .stat-label {
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 1px;
                color: var(--text-muted);
                font-weight: 700;
                margin-top: 5px;
            }

            .stat-value {
                font-size: 28px;
                font-weight: 300;
                color: var(--primary);
                margin-bottom: 5px;
            }

            .stat-card:hover .stat-icon {
                background: var(--primary);
                color: var(--white);
            }

            .trend-indicator {
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                gap: 4px;
                color: var(--text-muted);
            }

            .quick-action-btn {
                display: flex;
                align-items: center;
                padding: 20px;
                background: var(--white);
                border: 1px solid var(--border-color);
                color: var(--primary);
                text-decoration: none;
                transition: var(--transition);
                margin-bottom: 15px;
            }

            .quick-action-btn:hover {
                transform: translateX(5px);
                border-color: var(--primary);
                background: var(--soft-gray);
            }

            .quick-action-icon {
                width: 40px;
                height: 40px;
                background: var(--soft-gray);
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 15px;
                transition: var(--transition);
            }

            .quick-action-btn:hover .quick-action-icon {
                background: var(--primary);
                color: var(--white);
            }

            /* GridView Styling */
            .orders-grid {
                width: 100%;
                border-collapse: collapse;
            }

            .orders-grid th {
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 1px;
                font-weight: 700;
                color: var(--text-muted);
                border-bottom: 2px solid var(--border-color);
                padding: 12px 10px;
                background: transparent;
            }

            .orders-grid td {
                padding: 14px 10px;
                border-bottom: 1px solid var(--border-color);
                font-size: 14px;
                vertical-align: middle;
            }

            .orders-grid tr:hover td {
                background: var(--soft-gray);
            }

            .orders-grid .status-badge {
                font-size: 11px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                border: none;
                padding: 6px 14px;
                font-weight: 700;
                cursor: pointer;
                transition: var(--transition);
                min-width: 120px;
                text-align: center;
            }

            /* Pagination */
            .orders-grid td[colspan] {
                padding: 15px 10px;
            }

            .orders-grid .pagination-row td {
                text-align: center;
                padding: 15px 10px;
                border-bottom: none;
            }

            .orders-grid a,
            .orders-grid span {
                display: inline-block;
                padding: 6px 12px;
                margin: 0 2px;
                font-size: 12px;
                font-weight: 600;
                text-decoration: none;
                border: 1px solid var(--border-color);
                color: var(--primary);
                transition: var(--transition);
            }

            .orders-grid span {
                background: var(--primary);
                color: var(--white);
                border-color: var(--primary);
            }

            .orders-grid a:hover {
                background: var(--soft-gray);
            }
        </style>
    </asp:Content>



    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="row g-4 mb-5">
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-header">
                        <div>
                            <div class="stat-label">Total Revenue</div>
                            <div class="stat-value">Rs. <asp:Literal ID="litRevenue" runat="server">0</asp:Literal>
                            </div>
                        </div>
                        <div class="stat-icon"><i class="bi bi-wallet2"></i></div>
                    </div>
                    <div class="trend-indicator">
                        <i class="bi bi-arrow-up-right"></i> All time earnings
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-header">
                        <div>
                            <div class="stat-label">Total Orders</div>
                            <div class="stat-value">
                                <asp:Literal ID="litOrders" runat="server">0</asp:Literal>
                            </div>
                        </div>
                        <div class="stat-icon"><i class="bi bi-bag"></i></div>
                    </div>
                    <div class="trend-indicator">
                        <i class="bi bi-check-circle"></i> Completed transactions
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-header">
                        <div>
                            <div class="stat-label">Total Customers</div>
                            <div class="stat-value">
                                <asp:Literal ID="litUsers" runat="server">0</asp:Literal>
                            </div>
                        </div>
                        <div class="stat-icon"><i class="bi bi-people"></i></div>
                    </div>
                    <div class="trend-indicator">
                        <i class="bi bi-person-plus"></i> Registered accounts
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="stat-header">
                        <div>
                            <div class="stat-label">Active Products</div>
                            <div class="stat-value">
                                <asp:Literal ID="litProducts" runat="server">0</asp:Literal>
                            </div>
                        </div>
                        <div class="stat-icon"><i class="bi bi-box-seam"></i></div>
                    </div>
                    <div class="trend-indicator">
                        <i class="bi bi-info-circle"></i> In catalog
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4 mb-4" id="divLowStock" runat="server" visible="false">
            <div class="col-12">
                <div
                    class="p-3 border border-warning bg-warning-subtle text-warning-emphasis d-flex align-items-center justify-content-between">
                    <div class="d-flex align-items-center gap-2 flex-grow-1">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                        <div>
                            <span class="fw-medium small text-uppercase" style="letter-spacing: 1px;">Attention:
                                <asp:Literal ID="litLowStockCount" runat="server">0</asp:Literal> product(s) low in
                                stock
                            </span>
                            <div class="small fw-normal text-warning-emphasis mt-1" style="font-size: 11px;">
                                Items: <asp:Repeater ID="rptLowStock" runat="server">
                                    <ItemTemplate><span class="badge bg-warning text-dark me-1">
                                            <%# Eval("Name") %> (<%# Eval("StockQuantity") %>)
                                        </span></ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                    <a href='<%= ResolveUrl("~/Admin/Products/StockManagement.aspx?filter=Low") %>'
                        class="btn btn-sm btn-outline-warning text-uppercase fw-bold ms-3"
                        style="font-size: 10px; letter-spacing: 1px; white-space: nowrap;">Review Stock</a>
                </div>
            </div>
        </div>

        <div class="row g-4 mb-4" id="divLowStockError" runat="server" visible="false">
            <div class="col-12">
                <div
                    class="p-3 border border-danger bg-danger-subtle text-danger-emphasis d-flex align-items-center gap-2">
                    <i class="bi bi-x-circle-fill"></i>
                    <span class="fw-medium small text-uppercase" style="letter-spacing: 1px;">
                        <asp:Literal ID="litLowStockError" runat="server">Unable to check inventory status.
                        </asp:Literal>
                    </span>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-lg-8">
                <div class="admin-card h-100">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <div class="d-flex align-items-center gap-3">
                            <h5 class="mb-0 text-uppercase" style="font-size: 14px; letter-spacing: 1px;">Recent Orders
                            </h5>
                            <asp:DropDownList ID="ddlDashboardStatusFilter" runat="server"
                                CssClass="form-select form-select-sm border-0 bg-light fw-bold text-uppercase"
                                style="font-size: 10px; width: auto; letter-spacing: 0.5px;" AutoPostBack="true"
                                OnSelectedIndexChanged="ddlDashboardStatusFilter_SelectedIndexChanged">
                                <asp:ListItem Text="All Status" Value="All"></asp:ListItem>
                                <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                                <asp:ListItem Text="Processing" Value="Processing"></asp:ListItem>
                                <asp:ListItem Text="Shipped" Value="Shipped"></asp:ListItem>
                                <asp:ListItem Text="Delivered" Value="Delivered"></asp:ListItem>
                                <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <a href="../Orders/OrderList.aspx"
                            class="text-decoration-none small text-uppercase fw-bold text-muted border-bottom border-secondary pb-1">View
                            All</a>
                    </div>
                    <div class="table-responsive">
                        <asp:UpdatePanel ID="upOrders" runat="server">
                            <ContentTemplate>
                                <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False"
                                    CssClass="orders-grid w-100" GridLines="None" AllowPaging="True" PageSize="5"
                                    OnPageIndexChanging="gvOrders_PageIndexChanging"
                                    OnRowDataBound="gvOrders_RowDataBound" EmptyDataText="No orders found."
                                    PagerSettings-FirstPageText="&laquo; First"
                                    PagerSettings-LastPageText="Last &raquo;" PagerStyle-CssClass="pagination-row">
                                    <Columns>
                                        <asp:BoundField DataField="OrderId" HeaderText="Order ID"
                                            ItemStyle-CssClass="fw-bold ps-0" HeaderStyle-CssClass="ps-0"
                                            DataFormatString="#{0}" />
                                        <asp:TemplateField HeaderText="Customer">
                                            <ItemTemplate>
                                                <div class="fw-medium">
                                                    <%# Eval("FullName") %>
                                                </div>
                                                <div class="text-muted" style="font-size: 12px;">
                                                    <%# Eval("Email") %>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="TotalAmount" HeaderText="Amount"
                                            DataFormatString="Rs. {0:N0}" HeaderStyle-CssClass="text-end"
                                            ItemStyle-CssClass="text-end fw-medium" />
                                        <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-center"
                                            ItemStyle-CssClass="text-center">
                                            <ItemTemplate>
                                                <asp:HiddenField ID="hfOrderId" runat="server"
                                                    Value='<%# Eval("OrderId") %>' />
                                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="status-badge"
                                                    AutoPostBack="true"
                                                    OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                                                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                                    <asp:ListItem Value="Processing">Processing</asp:ListItem>
                                                    <asp:ListItem Value="Shipped">Shipped</asp:ListItem>
                                                    <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
                                                    <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                                                </asp:DropDownList>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="OrderDate" HeaderText="Date"
                                            DataFormatString="{0:MMM dd}" HeaderStyle-CssClass="text-end pe-0"
                                            ItemStyle-CssClass="text-end text-muted small pe-0" />
                                    </Columns>
                                </asp:GridView>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="admin-card h-100 p-0 border-0 bg-transparent">
                    <h5 class="mb-4 text-uppercase" style="font-size: 14px; letter-spacing: 1px; padding: 0 10px;">Quick
                        Actions</h5>

                    <a href='<%= ResolveUrl("~/Admin/Products/AddEditProduct.aspx") %>' class="quick-action-btn">
                        <div class="quick-action-icon"><i class="bi bi-plus-lg fs-5"></i></div>
                        <div>
                            <div class="fw-bold small text-uppercase" style="letter-spacing: 0.5px;">Add New Product
                            </div>
                            <div class="text-muted smaller mt-1">Create a new item listing</div>
                        </div>
                    </a>

                    <a href='<%= ResolveUrl("~/Admin/Categories/AddEditCategory.aspx") %>' class="quick-action-btn">
                        <div class="quick-action-icon"><i class="bi bi-folder-plus fs-5"></i></div>
                        <div>
                            <div class="fw-bold small text-uppercase" style="letter-spacing: 0.5px;">Add Category</div>
                            <div class="text-muted smaller mt-1">Organize your catalog</div>
                        </div>
                    </a>

                    <a href='<%= ResolveUrl("~/Admin/Orders/OrderList.aspx") %>' class="quick-action-btn">
                        <div class="quick-action-icon"><i class="bi bi-box-seam fs-5"></i></div>
                        <div>
                            <div class="fw-bold small text-uppercase" style="letter-spacing: 0.5px;">Manage Orders</div>
                            <div class="text-muted smaller mt-1">View and manage all orders</div>
                        </div>
                    </a>

                    <a href='<%= ResolveUrl("~/Admin/Products/StockManagement.aspx") %>' class="quick-action-btn">
                        <div class="quick-action-icon"><i class="bi bi-graph-down fs-5"></i></div>
                        <div>
                            <div class="fw-bold small text-uppercase" style="letter-spacing: 0.5px;">Stock Management
                            </div>
                            <div class="text-muted smaller mt-1">Monitor inventory levels</div>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </asp:Content>
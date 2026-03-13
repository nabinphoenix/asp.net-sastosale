<%@ Page Title="Inventory Control - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="StockManagement.aspx.cs" Inherits="SastoSaleNepal.Admin.Products.StockManagement"
    %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .stock-badge-premium {
                padding: 4px 12px;
                font-size: 10px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
        Inventory Control
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <div class="row g-4 mb-4">
            <div class="col-md-4">
                <div class="stat-card border-0 shadow-sm">
                    <div class="stat-header">
                        <span class="stat-label fw-bold">Low Stock Items</span>
                        <div class="stat-icon" style="background: transparent; color: var(--bs-warning);">
                            <i class="bi bi-exclamation-triangle fs-3"></i>
                        </div>
                    </div>
                    <div class="stat-value">
                        <asp:Literal ID="litLowStock" runat="server">0</asp:Literal>
                    </div>
                    <div class="stat-meta text-muted small">Items below threshold</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card border-0 shadow-sm">
                    <div class="stat-header">
                        <span class="stat-label fw-bold">Total Stock</span>
                        <div class="stat-icon" style="background: transparent; color: var(--bs-primary);">
                            <i class="bi bi-box-seam fs-3"></i>
                        </div>
                    </div>
                    <div class="stat-value">
                        <asp:Literal ID="litTotalStock" runat="server">0</asp:Literal> <span
                            class="fs-6 fw-normal text-muted">units</span>
                    </div>
                    <div class="stat-meta text-muted small">Total units across catalog</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card border-0 shadow-sm">
                    <div class="stat-header">
                        <span class="stat-label fw-bold">Out of Stock</span>
                        <div class="stat-icon" style="background: transparent; color: var(--bs-danger);">
                            <i class="bi bi-slash-circle fs-3"></i>
                        </div>
                    </div>
                    <div class="stat-value">
                        <asp:Literal ID="litOutOfStock" runat="server">0</asp:Literal>
                    </div>
                    <div class="stat-meta text-muted small">Current zero-quantity items</div>
                </div>
            </div>
        </div>

        <div class="admin-card">
            <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase small" style="letter-spacing: 1px;">Inventory Audit</h5>
                <div class="d-flex gap-3 align-items-center">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control-premium px-3 py-2"
                        style="font-size: 11px; width: 200px;" placeholder="Filter by product name..."
                        AutoPostBack="true" OnTextChanged="Filter_Changed">
                    </asp:TextBox>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control-premium px-3 py-2"
                        style="font-size: 11px; width: auto;" AutoPostBack="true"
                        OnSelectedIndexChanged="Filter_Changed">
                        <asp:ListItem Value="All">All Inventory</asp:ListItem>
                        <asp:ListItem Value="Low">Low Stock</asp:ListItem>
                        <asp:ListItem Value="Out">Out of Stock</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <asp:UpdatePanel ID="upStock" runat="server">
                <ContentTemplate>
                    <div id="divMsg" runat="server" visible="false" class="alert alert-info py-2 small mb-3">
                        <asp:Literal ID="litMsg" runat="server"></asp:Literal>
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="gvInventory" runat="server" AutoGenerateColumns="False"
                            CssClass="table table-borderless table-premium align-middle mb-0" GridLines="None"
                            AllowPaging="True" PageSize="5" OnPageIndexChanging="gvInventory_PageIndexChanging"
                            OnRowCommand="gvInventory_RowCommand" DataKeyNames="ProductId"
                            PagerStyle-CssClass="pagination-row">
                            <Columns>
                                <asp:TemplateField HeaderText="Inventory Item" HeaderStyle-CssClass="ps-0"
                                    ItemStyle-CssClass="ps-0">
                                    <ItemTemplate>
                                        <div class="fw-bold text-uppercase small" style="letter-spacing: 0.5px;">
                                            <%# Eval("Name") %>
                                        </div>
                                        <div class="text-muted smaller" style="font-size: 10px;">PID: #<%#
                                                Eval("ProductId") %>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="CategoryName" HeaderText="Segment"
                                    ItemStyle-CssClass="small text-muted" />

                                <asp:TemplateField HeaderText="Available" HeaderStyle-CssClass="text-center"
                                    ItemStyle-CssClass="text-center">
                                    <ItemTemplate>
                                        <span class="fw-bold small fs-6 px-2">
                                            <%# Eval("StockQuantity") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="LowStockThreshold" HeaderText="Threshold"
                                    HeaderStyle-CssClass="text-center"
                                    ItemStyle-CssClass="text-center small text-muted" />

                                <asp:TemplateField HeaderText="Condition" HeaderStyle-CssClass="text-center"
                                    ItemStyle-CssClass="text-center">
                                    <ItemTemplate>
                                        <span
                                            class='stock-badge-premium badge rounded-pill <%# GetStatusClass(Eval("StockQuantity"), Eval("LowStockThreshold")) %>'>
                                            <%# GetStatusText(Eval("StockQuantity"), Eval("LowStockThreshold")) %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Management" HeaderStyle-CssClass="text-end pe-0"
                                    ItemStyle-CssClass="text-end pe-0">
                                    <ItemTemplate>
                                        <div class="d-flex justify-content-end align-items-center gap-1">
                                            <asp:TextBox ID="txtAdjust" runat="server"
                                                CssClass="form-control-premium text-center py-1"
                                                style="width: 50px; font-size: 11px;" placeholder="Qty"></asp:TextBox>

                                            <asp:LinkButton ID="btnAdd" runat="server"
                                                CssClass="btn btn-sm btn-outline-success border-0 px-2"
                                                CommandName="AddStock" CommandArgument='<%# Container.DataItemIndex %>'
                                                ToolTip="Increase Stock">
                                                <i class="bi bi-plus-square-fill"></i>
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="btnSub" runat="server"
                                                CssClass="btn btn-sm btn-outline-danger border-0 px-2"
                                                CommandName="SubStock" CommandArgument='<%# Container.DataItemIndex %>'
                                                ToolTip="Decrease Stock">
                                                <i class="bi bi-dash-square-fill"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerSettings Mode="NumericFirstLast" PageButtonCount="5" FirstPageText="&laquo; First"
                                LastPageText="Last &raquo;" />
                            <EmptyDataTemplate>
                                <div class="text-center py-5 text-muted">No products found matching the criteria.</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </asp:Content>
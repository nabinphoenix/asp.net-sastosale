<%@ Page Title="Manage Products - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="ProductList.aspx.cs" Inherits="SastoSaleNepal.Admin.Products.ProductList"
    MaintainScrollPositionOnPostback="true" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        Product Management
    </asp:Content>

    <asp:Content ID="Content0" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="admin-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase small" style="letter-spacing: 1px;">Asset Inventory
                </h5>
                <a href="AddEditProduct.aspx" class="btn-premium px-3 py-2"
                    style="font-size: 11px; letter-spacing: 1px;">
                    <i class="bi bi-plus-lg me-2"></i> ADD PRODUCT
                </a>
            </div>

            <div class="table-responsive">
                <asp:UpdatePanel ID="upProducts" runat="server">
                    <ContentTemplate>
                        <asp:GridView ID="gvProducts" runat="server"
                            CssClass="table table-borderless table-premium align-middle mb-0"
                            AutoGenerateColumns="False" gridlines="None" AllowPaging="True" PageSize="5"
                            OnPageIndexChanging="gvProducts_PageIndexChanging" OnRowCommand="gvProducts_RowCommand"
                            DataKeyNames="ProductId" PagerStyle-CssClass="pagination-row">
                            <Columns>
                                <asp:TemplateField HeaderText="Product Core"
                                    HeaderStyle-CssClass="ps-0 small text-uppercase text-muted"
                                    ItemStyle-CssClass="ps-0">
                                    <ItemTemplate>
                                        <div class="d-flex align-items-center gap-3">
                                            <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt=""
                                                class="rounded-0"
                                                style="width: 48px; height: 60px; object-fit: cover; opacity: 0.9;" />
                                            <div>
                                                <div class="fw-bold text-dark text-uppercase small"
                                                    style="letter-spacing: 0.5px;">
                                                    <%# Eval("Name") %>
                                                </div>
                                                <div class="text-muted smaller" style="font-size: 11px;">ID: #P-<%#
                                                        Eval("ProductId") %>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="CategoryName" HeaderText="Segment"
                                    HeaderStyle-CssClass="small text-uppercase text-muted"
                                    ItemStyle-CssClass="text-secondary small" />

                                <asp:BoundField DataField="Price" HeaderText="Valuation" DataFormatString="Rs. {0:N0}"
                                    HeaderStyle-CssClass="text-end small text-uppercase text-muted"
                                    ItemStyle-CssClass="text-end fw-medium small" />

                                <asp:TemplateField HeaderText="Reserves"
                                    HeaderStyle-CssClass="text-center small text-uppercase text-muted"
                                    ItemStyle-CssClass="text-center small">
                                    <ItemTemplate>
                                        <%# Eval("StockQuantity") %> units
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Lifecycle"
                                    HeaderStyle-CssClass="text-center small text-uppercase text-muted"
                                    ItemStyle-CssClass="text-center">
                                    <ItemTemplate>
                                        <span
                                            class='badge rounded-0 fw-bold px-2 py-1 <%# Convert.ToBoolean(Eval("IsActive")) ? "bg-success-subtle text-success" : "bg-danger-subtle text-danger" %>'
                                            style="font-size: 9px; letter-spacing: 0.5px;">
                                            <%# Convert.ToBoolean(Eval("IsActive")) ? "ACTIVE" : "INACTIVE" %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Management"
                                    HeaderStyle-CssClass="text-end pe-0 small text-uppercase text-muted"
                                    ItemStyle-CssClass="text-end pe-0">
                                    <ItemTemplate>
                                        <div class="d-flex gap-2 justify-content-end">
                                            <a href='AddEditProduct.aspx?id=<%# Eval("ProductId") %>'
                                                class="btn btn-sm text-dark border-0 p-1" title="Edit">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteProduct"
                                                CommandArgument='<%# Eval("ProductId") %>'
                                                CssClass="btn btn-sm text-danger border-0 p-1"
                                                OnClientClick="return confirm('Are you sure you want to delete this product?');"
                                                title="Delete">
                                                <i class="bi bi-trash"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <PagerSettings Mode="NumericFirstLast" PageButtonCount="5" FirstPageText="&laquo; First"
                                LastPageText="Last &raquo;" />
                        </asp:GridView>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>

    </asp:Content>
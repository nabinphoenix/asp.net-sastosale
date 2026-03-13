<%@ Page Title="Manage Categories - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="CategoryList.aspx.cs" Inherits="SastoSaleNepal.Admin.Categories.CategoryList" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        Category Management
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="admin-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase small" style="letter-spacing: 1px;">Category Taxonomy
                </h5>
                <a href="AddEditCategory.aspx" class="btn-premium px-3 py-2"
                    style="font-size: 11px; letter-spacing: 1px;">
                    <i class="bi bi-folder-plus me-2"></i> ADD CATEGORY
                </a>
            </div>

            <div class="table-responsive">
                <table class="table table-borderless table-premium align-middle mb-0" id="categoryTable">
                    <thead>
                        <tr class="smaller text-uppercase text-muted" style="font-size: 10px; letter-spacing: 1px;">
                            <th class="ps-0">Taxon Name</th>
                            <th>Parentage</th>
                            <th>Context</th>
                            <th class="text-center">Count</th>
                            <th class="text-end pe-0">Management</th>
                        </tr>
                    </thead>
                    <tbody id="skeletonBody">
                        <% for(int i=0; i<5; i++) { %>
                            <tr class="skeleton-row">
                                <td class="ps-0">
                                    <div class="skeleton-loading" style="width: 120px; height: 14px;"></div>
                                </td>
                                <td>
                                    <div class="skeleton-loading" style="width: 80px; height: 14px;"></div>
                                </td>
                                <td>
                                    <div class="skeleton-loading" style="width: 200px; height: 14px;"></div>
                                </td>
                                <td class="text-center">
                                    <div class="skeleton-loading mx-auto" style="width: 30px; height: 14px;"></div>
                                </td>
                                <td class="text-end pe-0">
                                    <div class="skeleton-loading ms-auto" style="width: 60px; height: 14px;"></div>
                                </td>
                            </tr>
                            <% } %>
                    </tbody>
                    <tbody id="realBody" style="display:none;">
                        <asp:Repeater ID="rptCategories" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-0">
                                        <div class="d-flex align-items-center gap-2">
                                            <i class='bi <%# Eval("ParentCategoryName").ToString() == "Root" ? "bi-folder-fill text-muted" : "bi-folder2 text-secondary ms-3" %>'
                                                style="font-size: 12px;"></i>
                                            <span class="fw-bold">
                                                <%# Eval("CategoryName") %>
                                            </span>
                                        </div>
                                    </td>
                                    <td>
                                        <span
                                            class='badge px-2 py-1 rounded-0 text-uppercase <%# Eval("ParentCategoryName").ToString() == "Root" ? "bg-soft text-dark" : "bg-dark text-white" %>'
                                            style="font-size: 8px; letter-spacing: 0.5px;">
                                            <%# Eval("ParentCategoryName") %>
                                        </span>
                                    </td>
                                    <td class="text-muted small">
                                        <%# Eval("Description") %>
                                    </td>
                                    <td class="text-center fw-bold small">
                                        <%# Eval("ProductCount") %>
                                    </td>
                                    <td class="text-end pe-0">
                                        <div class="d-flex gap-2 justify-content-end">
                                            <a href='AddEditCategory.aspx?id=<%# Eval("CategoryId") %>'
                                                class="btn btn-sm text-dark border-0 p-1"><i
                                                    class="bi bi-pencil"></i></a>
                                            <asp:LinkButton ID="btnDelete" runat="server"
                                                CssClass="btn btn-sm text-danger border-0 p-1"
                                                OnCommand="DeleteCategory" CommandArgument='<%# Eval("CategoryId") %>'
                                                OnClientClick="return confirm('Are you sure?');"><i
                                                    class="bi bi-trash"></i></asp:LinkButton>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                setTimeout(function () {
                    const skeleton = document.getElementById('skeletonBody');
                    const real = document.getElementById('realBody');
                    if (skeleton) skeleton.style.display = 'none';
                    if (real) real.style.display = 'table-row-group';
                }, 500);
            });
        </script>
    </asp:Content>
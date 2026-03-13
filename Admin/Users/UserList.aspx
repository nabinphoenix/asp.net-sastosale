<%@ Page Title="Manage Users - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="UserList.aspx.cs" Inherits="SastoSaleNepal.Admin.Users.UserList"
    MaintainScrollPositionOnPostback="true" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        User Administration
    </asp:Content>

    <asp:Content ID="Content0" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="admin-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase small" style="letter-spacing: 1px;">Platform Personnel
                </h5>
                <a href="AddEditUser.aspx" class="btn-premium px-3 py-2" style="font-size: 11px; letter-spacing: 1px;">
                    <i class="bi bi-person-plus me-2"></i> ADD USER
                </a>
            </div>

            <div class="table-responsive pagination-container">
                <asp:UpdatePanel ID="upUsers" runat="server">
                    <ContentTemplate>
                        <asp:GridView ID="gvUsers" runat="server"
                            CssClass="table table-borderless table-premium align-middle mb-0"
                            AutoGenerateColumns="False" gridlines="None" AllowPaging="True" PageSize="5"
                            OnPageIndexChanging="gvUsers_PageIndexChanging" OnRowCommand="gvUsers_RowCommand"
                            DataKeyNames="UserId" PagerStyle-CssClass="pagination-row">
                            <Columns>
                                <asp:TemplateField HeaderText="User" HeaderStyle-CssClass="ps-0 small text-uppercase"
                                    ItemStyle-CssClass="ps-0">
                                    <ItemTemplate>
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="rounded-circle d-flex align-items-center justify-content-center fw-bold text-white"
                                                style="width: 32px; height: 32px; background: var(--text-dark); font-size: 11px;">
                                                <%# Eval("FullName").ToString().Substring(0, 1).ToUpper() %>
                                            </div>
                                            <div class="fw-bold text-dark small text-uppercase"
                                                style="letter-spacing: 0.5px;">
                                                <%# Eval("FullName") %>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="Email" HeaderText="Email"
                                    HeaderStyle-CssClass="small text-uppercase" ItemStyle-CssClass="small text-muted" />

                                <asp:TemplateField HeaderText="Authority"
                                    HeaderStyle-CssClass="text-center smaller text-uppercase text-muted"
                                    ItemStyle-CssClass="text-center">
                                    <ItemTemplate>
                                        <span
                                            class='badge px-2 py-1 rounded-0 text-uppercase <%# Eval("Role").ToString() == "Admin" ? "bg-dark text-white" : "bg-soft text-dark border" %>'
                                            style="font-size: 8px; letter-spacing: 0.5px;">
                                            <%# Eval("Role") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:BoundField DataField="CreatedAt" HeaderText="Joined"
                                    DataFormatString="{0:MMM dd, yyyy}"
                                    HeaderStyle-CssClass="text-center small text-uppercase"
                                    ItemStyle-CssClass="text-center small text-muted" />

                                <asp:TemplateField HeaderText="Actions"
                                    HeaderStyle-CssClass="text-end pe-0 small text-uppercase"
                                    ItemStyle-CssClass="text-end pe-0">
                                    <ItemTemplate>
                                        <div class="d-flex justify-content-end gap-2">
                                            <a href='AddEditUser.aspx?id=<%# Eval("UserId") %>'
                                                class="btn btn-sm text-dark border-0 p-1" title="Edit">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <asp:LinkButton runat="server" CommandName="DeleteUser"
                                                CommandArgument='<%# Eval("UserId") %>'
                                                CssClass="btn btn-sm text-danger border-0 p-1"
                                                OnClientClick="return confirm('Delete user?');">
                                                <i class="bi bi-trash"></i>
                                            </asp:LinkButton>
                                            <div class="dropdown d-inline-block">
                                                <button class="btn btn-sm text-dark border-0 p-1" type="button"
                                                    data-bs-toggle="dropdown">
                                                    <i class="bi bi-shield-lock"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end border-0 shadow-sm p-1"
                                                    style="font-size: 11px;">
                                                    <li>
                                                        <asp:LinkButton runat="server"
                                                            CssClass="dropdown-item rounded-1" CommandName="MakeAdmin"
                                                            CommandArgument='<%# Eval("UserId") %>'>
                                                            Promote to Admin</asp:LinkButton>
                                                    </li>
                                                    <li>
                                                        <asp:LinkButton runat="server"
                                                            CssClass="dropdown-item rounded-1"
                                                            CommandName="MakeCustomer"
                                                            CommandArgument='<%# Eval("UserId") %>'>
                                                            Demote to Customer</asp:LinkButton>
                                                    </li>
                                                </ul>
                                            </div>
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
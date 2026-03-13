<%@ Page Title="Add/Edit User - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="AddEditUser.aspx.cs" Inherits="SastoSaleNepal.Admin.Users.AddEditUser" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        <asp:Literal ID="litTitle" runat="server">Add New User</asp:Literal>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="admin-card">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">User Information</h5>

                    <div class="row g-4">
                        <div class="col-md-6">
                            <label class="label-caption mb-2">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-premium w-100"
                                placeholder="John Doe"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName"
                                ErrorMessage="Name is required" CssClass="text-danger small mt-1" Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <label class="label-caption mb-2">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-premium w-100"
                                placeholder="user@example.com" TextMode="Email"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                ErrorMessage="Email is required" CssClass="text-danger small mt-1" Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <label class="label-caption mb-2">Password</label>
                            <div class="position-relative">
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control-premium w-100 pe-5"
                                    placeholder="Password" TextMode="Password"></asp:TextBox>
                                <i class="bi bi-eye-slash position-absolute top-50 end-0 translate-middle-y me-3 cursor-pointer text-muted"
                                    id="togglePass"></i>
                            </div>
                            <script>
                                document.getElementById('togglePass').addEventListener('click', function () {
                                    const pass = document.getElementById('<%= txtPassword.ClientID %>');
                                    const type = pass.getAttribute('type') === 'password' ? 'text' : 'password';
                                    pass.setAttribute('type', type);
                                    this.classList.toggle('bi-eye');
                                    this.classList.toggle('bi-eye-slash');
                                });
                            </script>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                                ErrorMessage="Password is required for new users" CssClass="text-danger small mt-1"
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                            <asp:Literal ID="litPassNote" runat="server">
                                <div class="text-muted smaller mt-2" style="font-size: 10px;">Leave blank to keep
                                    current password if editing.
                                </div>
                            </asp:Literal>
                        </div>

                        <div class="col-md-6">
                            <label class="label-caption mb-2">Account Role</label>
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control-premium w-100">
                                <asp:ListItem Text="Customer" Value="Customer"></asp:ListItem>
                                <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-12 mt-4 pt-4 border-top d-flex gap-3">
                            <asp:Button ID="btnSave" runat="server" Text="Save User" CssClass="btn-premium px-5 py-3"
                                OnClick="btnSave_Click" />
                            <a href="UserList.aspx"
                                class="btn btn-outline-dark px-4 py-3 border-0 fw-bold text-uppercase"
                                style="font-size: 11px; letter-spacing: 1px;">Cancel</a>
                        </div>
                    </div>

                    <asp:Literal ID="lblMessage" runat="server"></asp:Literal>
                </div>
            </div>
        </div>
    </asp:Content>
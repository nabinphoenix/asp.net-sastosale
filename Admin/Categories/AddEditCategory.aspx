<%@ Page Title="Category Editor - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="AddEditCategory.aspx.cs"
    Inherits="SastoSaleNepal.Admin.Categories.AddEditCategory" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        <asp:Literal ID="litPageTitle" runat="server">Add Category</asp:Literal>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="row">
            <div class="col-lg-7 mx-auto">
                <div class="admin-card">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Category Details</h5>

                    <div class="mb-4">
                        <label class="label-caption mb-2">Category Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control-premium w-100"
                            placeholder="e.g. Electronics"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            ErrorMessage="Category name is required" CssClass="text-danger small mt-1"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-4">
                        <label class="label-caption mb-2">Parent Category</label>
                        <asp:DropDownList ID="ddlParent" runat="server" CssClass="form-control-premium w-100">
                        </asp:DropDownList>
                        <p class="smaller text-muted mt-2" style="font-size: 10px;">Leave as Root for main categories
                        </p>
                    </div>

                    <div class="mb-4">
                        <label class="label-caption mb-2">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control-premium w-100"
                            TextMode="MultiLine" Rows="4" placeholder="Briefly describe this category..."></asp:TextBox>
                    </div>

                    <div class="pt-4 border-top d-flex gap-3">
                        <asp:Button ID="btnSave" runat="server" Text="Save Category" CssClass="btn-premium px-5 py-3"
                            OnClick="btnSave_Click" />
                        <a href="CategoryList.aspx"
                            class="btn btn-outline-dark px-4 py-3 border-0 fw-bold text-uppercase"
                            style="font-size: 11px; letter-spacing: 1px;">Cancel</a>
                    </div>

                    <asp:Literal ID="lblMessage" runat="server"></asp:Literal>
                </div>
            </div>
        </div>
    </asp:Content>
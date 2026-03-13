<%@ Page Title="Product Editor - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="AddEditProduct.aspx.cs" Inherits="SastoSaleNepal.Admin.Products.AddEditProduct"
    %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        <asp:Literal ID="litPageTitle" runat="server">Add New Product</asp:Literal>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="row">
            <div class="col-lg-8">
                <div class="admin-card mb-4">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Basic Information</h5>

                    <div class="mb-4">
                        <label class="label-caption mb-2">Product Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control-premium w-100"
                            placeholder="e.g. Premium Leather Watch"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            ErrorMessage="Name is required" CssClass="text-danger small mt-1" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="mb-4">
                        <label class="label-caption mb-2">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control-premium w-100"
                            TextMode="MultiLine" Rows="5" placeholder="Detailed product description..."></asp:TextBox>
                    </div>

                    <div class="row g-4">
                        <div class="col-md-6">
                            <label class="label-caption mb-2">Category</label>
                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control-premium w-100">
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory"
                                InitialValue="0" ErrorMessage="Category is required" CssClass="text-danger small mt-1"
                                Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-6">
                            <label class="label-caption mb-2">Price (Rs.)</label>
                            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control-premium w-100"
                                placeholder="0.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice"
                                ErrorMessage="Price is required" CssClass="text-danger small mt-1" Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>
                    </div>
                </div>

                <div class="admin-card mb-4">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Inventory & Tracking</h5>
                    <div class="row g-4">
                        <div class="col-md-6">
                            <label class="label-caption mb-2">Stock Quantity</label>
                            <asp:TextBox ID="txtStock" runat="server" CssClass="form-control-premium w-100"
                                TextMode="Number" Text="0"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label class="label-caption mb-2">Low Stock Alert Level</label>
                            <asp:TextBox ID="txtThreshold" runat="server" CssClass="form-control-premium w-100"
                                TextMode="Number" Text="5"></asp:TextBox>
                        </div>
                        <div class="col-12">
                            <div class="form-check form-switch mt-2">
                                <asp:CheckBox ID="chkActive" runat="server" CssClass="form-check-input"
                                    Checked="true" />
                                <label class="fw-bold small text-uppercase tracking-widest ms-2"
                                    for='<%= chkActive.ClientID %>' style="font-size: 10px;">Product is
                                    visible to customers</label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="admin-card mb-4">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Product Image</h5>
                    <div class="text-center mb-3 p-3 border bg-soft">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="~/Assets/images/placeholder-product.png"
                            CssClass="img-fluid mb-3" style="max-height: 200px;" />
                        <asp:FileUpload ID="fuProduct" runat="server" CssClass="form-control-premium w-100" />
                        <p class="smaller text-muted mt-2" style="font-size: 10px;">Recommended size: 800x800px</p>
                    </div>
                </div>

                <div class="admin-card">
                    <h5 class="fw-bold mb-4 text-uppercase small" style="letter-spacing: 1px;">Save Changes</h5>
                    <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn-premium w-100 py-3 mb-3"
                        OnClick="btnSave_Click" />
                    <a href="ProductList.aspx" class="btn btn-outline-dark w-100 py-2 border-0 fw-bold text-uppercase"
                        style="font-size: 11px; letter-spacing: 1px;">Discard &
                        Go Back</a>
                    <asp:Literal ID="lblMessage" runat="server"></asp:Literal>
                </div>
            </div>
        </div>
    </asp:Content>
<%@ Page Title="My Profile - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="SastoSaleNepal.Customer.Profile" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="container">
            <div class="profile-wrapper">
                <aside class="profile-sidebar">
                    <h3 class="title-thin mb-4">Account</h3>
                    <nav>
                        <a href="Profile.aspx" class="profile-nav-link active">Personal Info</a>
                        <a href="Orders.aspx" class="profile-nav-link">My Orders</a>
                        <a href="Wishlist.aspx" class="profile-nav-link">Wishlist</a>
                        <a href="../Account/Logout.aspx" class="profile-nav-link">Logout</a>
                    </nav>
                </aside>

                <main class="profile-content">
                    <div class="profile-content-card">
                        <div class="d-flex justify-content-between align-items-center mb-5">
                            <h2 class="title-thin mb-0">Personal Details</h2>
                            <asp:Image ID="imgProfile" runat="server" ImageUrl="~/Assets/images/default-user.png"
                                style="width: 80px; height: 80px; object-fit: cover; border-radius: 50%;" />
                        </div>

                        <asp:Panel ID="pnlMessage" runat="server" Visible="false">
                            <div class="alert alert-dark small text-uppercase tracking-widest mb-4">
                                <i class="bi bi-info-circle me-2"></i>
                                <asp:Literal ID="litMsg" runat="server"></asp:Literal>
                            </div>
                        </asp:Panel>

                        <div class="row g-4">
                            <div class="col-md-6">
                                <label class="form-label-premium">Full Name</label>
                                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-premium w-100"
                                    placeholder="Full Name"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-premium">Phone Number</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control-premium w-100"
                                    placeholder="+977-98XXXXXXXX"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-premium">Email Address</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-premium w-100"
                                    TextMode="Email"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-premium">Username</label>
                                <asp:TextBox ID="txtUsername" runat="server"
                                    CssClass="form-control-premium w-100 bg-soft" Enabled="false"></asp:TextBox>
                            </div>
                            <div class="col-12">
                                <label class="form-label-premium">Delivery Address</label>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control-premium w-100"
                                    TextMode="MultiLine" Rows="2" placeholder="Street, City, Ward No."></asp:TextBox>
                            </div>

                            <div class="col-12 mt-5">
                                <h4 class="title-thin mb-4">Security</h4>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label-premium">New Password</label>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control-premium w-100"
                                    TextMode="Password" placeholder="Enter to change"></asp:TextBox>
                                <small class="text-muted small">Leave blank if no change is needed</small>
                            </div>

                            <div class="col-12 mt-4 text-center">
                                <label class="form-label-premium d-block mb-3">Profile Photo</label>
                                <asp:FileUpload ID="fuProfile" runat="server"
                                    CssClass="form-control-premium d-inline-block w-auto" />
                            </div>

                            <div class="col-12 mt-5">
                                <asp:Button ID="btnUpdate" runat="server" Text="Save Changes"
                                    CssClass="btn-premium w-100" OnClick="btnUpdate_Click" />
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </div>
    </asp:Content>
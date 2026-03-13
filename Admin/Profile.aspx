<%@ Page Title="Admin Profile - SastoSale" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="SastoSaleNepal.Admin.AdminProfile" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .profile-card {
                max-width: 700px;
                margin: 0 auto;
                background: var(--white);
                padding: 40px;
                border: 1px solid var(--border-color);
            }

            .profile-avatar-container {
                position: relative;
                width: 100px;
                height: 100px;
                margin: 0 auto 20px;
                border: 1px solid var(--border-color);
                padding: 5px;
            }

            .profile-img-preview {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
        My Profile
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <div class="profile-card">
            <div class="text-center mb-5">
                <div class="profile-avatar-container">
                    <img src="https://ui-avatars.com/api/?name=Admin+User&background=000000&color=fff"
                        class="profile-img-preview" alt="Profile" />
                </div>
                <h5 class="fw-bold mb-1">System Administrator</h5>
                <p class="text-muted small">Manage your account credentials</p>
            </div>

            <div class="row g-4">
                <div class="col-12">
                    <div class="form-group mb-4">
                        <label class="label-caption mb-2">Display Name</label>
                        <asp:TextBox ID="txtAdminName" runat="server" CssClass="form-control-premium w-100"
                            value="System Admin"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-4">
                        <label class="label-caption mb-2">Email Address</label>
                        <asp:TextBox ID="txtAdminEmail" runat="server" CssClass="form-control-premium w-100"
                            value="admin@sastosale.com"></asp:TextBox>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-group mb-4">
                        <label class="label-caption mb-2">Username</label>
                        <asp:TextBox ID="txtAdminUser" runat="server" CssClass="form-control-premium w-100"
                            value="admin_root" Enabled="false"></asp:TextBox>
                    </div>
                </div>
                <div class="col-12">
                    <div class="form-group mb-4">
                        <label class="label-caption mb-2">Change Password</label>
                        <asp:TextBox ID="txtAdminPass" runat="server" CssClass="form-control-premium w-100"
                            TextMode="Password" placeholder="Enter new password to update"></asp:TextBox>
                    </div>
                </div>
            </div>

            <asp:Button ID="btnUpdateAdmin" runat="server" Text="Save Changes" CssClass="btn-premium w-100 py-3 mt-3" />

            <div class="text-center mt-4">
                <p class="small text-muted mb-0" style="font-size: 11px;">
                    <i class="bi bi-shield-lock me-1"></i> Secure Admin Environment
                </p>
            </div>
        </div>
    </asp:Content>
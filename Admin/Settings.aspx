<%@ Page Title="System Settings - SastoSale" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="SastoSaleNepal.Admin.Settings" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .settings-card {
                max-width: 800px;
                margin: 0 auto;
                background: var(--white);
                padding: 40px;
                border: 1px solid var(--border-color);
            }

            .section-title {
                font-size: 14px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 2px;
                color: var(--primary);
                margin-bottom: 25px;
                padding-bottom: 10px;
                border-bottom: 2px solid var(--primary);
                display: inline-block;
            }
        </style>

        .env-badge {
        font-size: 10px;
        padding: 3px 8px;
        border-radius: 20px;
        font-weight: bold;
        text-transform: uppercase;
        }

        .env-sandbox {
        background: var(--settings-sandbox-border);
        color: var(--settings-sandbox-text);
        }

        .env-live {
        background: var(--settings-live-border);
        color: var(--settings-live-text);
        }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
        System Settings
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <div class="settings-card">
            <div class="mb-5">
                <h3 class="section-title">Khalti Configuration</h3>
                <p class="text-muted small mb-4">Manage your Khalti API keys and switch between Sandbox and Live
                    environments.</p>

                <div class="row g-4 mb-5">
                    <div class="col-md-6">
                        <label class="label-caption mb-2">Active Environment</label>
                        <asp:DropDownList ID="ddlEnvironment" runat="server" CssClass="form-control-premium w-100"
                            AutoPostBack="true">
                            <asp:ListItem Value="Sandbox">Sandbox (Testing)</asp:ListItem>
                            <asp:ListItem Value="Live">Live (Production)</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6 d-flex align-items-end">
                        <div class="mb-2">
                            <asp:Literal ID="litEnvStatus" runat="server"></asp:Literal>
                        </div>
                    </div>
                </div>

                <div class="row g-4">
                    <!-- Live Section -->
                    <div class="col-12">
                        <h5 class="fw-bold small text-uppercase tracking-widest mb-3 env-live-heading">
                            <i class="bi bi-shield-check me-2"></i>Live Credentials
                        </h5>
                        <div class="p-4 border rounded-0 mb-4 env-live-panel">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="label-caption mb-2 text-success">Live Public Key</label>
                                    <asp:TextBox ID="txtLivePublicKey" runat="server"
                                        CssClass="form-control-premium w-100" placeholder="622b044d..."></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="label-caption mb-2 text-success">Live Secret Key</label>
                                    <asp:TextBox ID="txtLiveSecretKey" runat="server"
                                        CssClass="form-control-premium w-100" placeholder="8888c66c..."></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Sandbox Section -->
                    <div class="col-12">
                        <h5 class="fw-bold small text-uppercase tracking-widest mb-3 env-sandbox-heading">
                            <i class="bi bi-bug me-2"></i>Sandbox Credentials
                        </h5>
                        <div class="p-4 border rounded-0 mb-4 env-sandbox-panel">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="label-caption mb-2 text-warning">Test Public Key</label>
                                    <asp:TextBox ID="txtTestPublicKey" runat="server"
                                        CssClass="form-control-premium w-100" placeholder="test_public_key_...">
                                    </asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="label-caption mb-2 text-warning">Test Secret Key</label>
                                    <asp:TextBox ID="txtTestSecretKey" runat="server"
                                        CssClass="form-control-premium w-100" placeholder="test_secret_key_...">
                                    </asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="pt-4 border-top">
                <asp:Button ID="btnSaveSettings" runat="server" Text="Update API Keys" CssClass="btn-premium px-4 py-3"
                    OnClick="btnSaveSettings_Click" />
                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
            </div>

            <div class="mt-4 p-3 bg-light border">
                <p class="small text-muted mb-0">
                    <i class="bi bi-info-circle me-1"></i> <strong>Note:</strong> Updating these keys will affect the
                    checkout process immediately. Ensure you use the correct keys for the selected environment.
                </p>
            </div>
        </div>
    </asp:Content>
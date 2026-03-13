<%@ Page Title="Track Your Order - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="TrackOrder.aspx.cs" Inherits="SastoSaleNepal.Customer.TrackOrder" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .track-container {
                max-width: 900px;
                margin: 0 auto;
                padding: 60px 20px;
            }

            .track-card {
                background: var(--white);
                border: 1px solid var(--border-color);
                padding: 50px;
            }

            .tracking-stepper {
                display: flex;
                justify-content: space-between;
                position: relative;
                margin: 60px 0;
            }

            .tracking-stepper::before {
                content: '';
                position: absolute;
                top: 15px;
                left: 0;
                right: 0;
                height: 1px;
                background: var(--border-color);
                z-index: 0;
            }

            .step-item {
                position: relative;
                z-index: 1;
                text-align: center;
                flex: 1;
            }

            .step-marker {
                width: 30px;
                height: 30px;
                background: var(--white);
                border: 1px solid var(--border-color);
                border-radius: 50%;
                margin: 0 auto 15px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 12px;
                transition: var(--transition);
            }

            .step-item.active .step-marker {
                background: var(--primary);
                border-color: var(--primary);
                color: var(--white);
            }

            .step-item.completed .step-marker {
                background: var(--secondary);
                border-color: var(--secondary);
                color: var(--white);
            }

            .step-label {
                font-size: 10px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 1px;
                color: #999;
            }

            .step-item.active .step-label {
                color: var(--primary);
            }

            .tracking-line-active {
                position: absolute;
                top: 15px;
                left: 0;
                height: 2px;
                background: var(--primary);
                z-index: 0;
                transition: width 0.8s ease;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="track-container">
            <div class="text-center mb-5">
                <h1 class="title-thin mb-3">Track Your Purchase</h1>
                <p class="text-muted small text-uppercase tracking-widest">Enter your order reference to see status</p>
            </div>

            <div class="track-card animate__animated animate__fadeIn">
                <div class="row justify-content-center mb-5">
                    <div class="col-lg-8">
                        <div class="d-flex gap-2">
                            <asp:TextBox ID="txtOrderId" runat="server" CssClass="form-control-premium flex-grow-1"
                                placeholder="Order ID (e.g. 101)"></asp:TextBox>
                            <asp:Button ID="btnTrack" runat="server" Text="Track" CssClass="btn-premium px-4"
                                OnClick="btnTrack_Click" />
                        </div>
                    </div>
                </div>

                <asp:Panel ID="pnlResults" runat="server" Visible="false">
                    <div class="row g-4 mb-5 text-center">
                        <div class="col-md-4">
                            <label class="text-muted text-uppercase tracking-widest small d-block mb-1"
                                style="font-size: 8px;">Order Reference</label>
                            <span class="fw-bold small">#SS-<asp:Literal ID="litOrderId" runat="server"></asp:Literal>
                                </span>
                        </div>
                        <div class="col-md-4">
                            <label class="text-muted text-uppercase tracking-widest small d-block mb-1"
                                style="font-size: 8px;">Current Status</label>
                            <span class="fw-bold small text-uppercase tracking-widest text-primary">
                                <asp:Literal ID="litStatus" runat="server"></asp:Literal>
                            </span>
                        </div>
                        <div class="col-md-4">
                            <label class="text-muted text-uppercase tracking-widest small d-block mb-1"
                                style="font-size: 8px;">Expected Arrival</label>
                            <span class="fw-bold small">
                                <asp:Literal ID="litDate" runat="server"></asp:Literal>
                            </span>
                        </div>
                    </div>

                    <div class="tracking-stepper">
                        <div id="lineProgress" class="tracking-line-active" runat="server"></div>

                        <div class="step-item" id="stepPending" runat="server">
                            <div class="step-marker"><i class="bi bi-clock"></i></div>
                            <span class="step-label">Acknowledged</span>
                        </div>
                        <div class="step-item" id="stepProcessing" runat="server">
                            <div class="step-marker"><i class="bi bi-box-seam"></i></div>
                            <span class="step-label">Processing</span>
                        </div>
                        <div class="step-item" id="stepShipped" runat="server">
                            <div class="step-marker"><i class="bi bi-truck"></i></div>
                            <span class="step-label">In Transit</span>
                        </div>
                        <div class="step-item" id="stepDelivered" runat="server">
                            <div class="step-marker"><i class="bi bi-house-door"></i></div>
                            <span class="step-label">Delivered</span>
                        </div>
                    </div>

                    <div class="p-4 bg-soft text-center mt-5">
                        <p class="small text-muted text-uppercase tracking-widest m-0" style="font-size: 9px;">
                            <i class="bi bi-info-circle me-2"></i>Status updates are refreshed every 4 hours
                        </p>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlNotFound" runat="server" Visible="false" CssClass="text-center py-5">
                    <i class="bi bi-question-circle display-4 text-light mb-4 d-block"></i>
                    <h5 class="title-thin">Reference Not Found</h5>
                    <p class="text-muted small">Please verify your Order ID and try again.</p>
                </asp:Panel>
            </div>
        </div>
    </asp:Content>
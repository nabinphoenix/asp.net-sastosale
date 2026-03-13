<%@ Page Title="Feedback - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="SastoSaleNepal.Customer.Feedback" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .feedback-page-header {
                background: linear-gradient(rgba(0, 0, 0, 0.02), rgba(0, 0, 0, 0.05));
                padding: 100px 0;
                text-align: center;
                margin-bottom: -60px;
            }

            .feedback-card-wrapper {
                max-width: 900px;
                margin: 0 auto;
                position: relative;
                z-index: 10;
            }

            .feedback-type-icon {
                font-size: 24px;
                width: 60px;
                height: 60px;
                display: flex;
                align-items: center;
                justify-content: center;
                background: var(--soft-gray);
                border-radius: 50%;
                margin-bottom: 15px;
                transition: var(--transition);
            }

            .feedback-card:hover .feedback-type-icon {
                background: var(--accent);
                color: var(--white);
            }

            .btn-submit-premium {
                height: 60px;
                font-size: 14px;
                font-weight: 700;
                letter-spacing: 2px;
                background: var(--primary);
                color: var(--white);
                border: none;
                transition: var(--transition);
                text-transform: uppercase;
            }

            .btn-submit-premium:hover {
                background: var(--accent);
                transform: translateY(-3px);
                box-shadow: 0 10px 30px rgba(90, 49, 244, 0.2);
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <section class="feedback-page-header">
            <div class="container">
                <span class="text-uppercase-wide small fw-bold text-muted mb-2 d-block">Customer Voice</span>
                <h1 class="display-4 title-thin mb-3">Your Thoughts Matter</h1>
                <p class="text-muted mx-auto" style="max-width: 600px;">
                    We are constantly evolving. Whether it's a compliment, a suggestion, or a concern,
                    your feedback helps us shape the future of SastoSale.
                </p>
            </div>
        </section>

        <div class="container pb-5 mb-5">
            <div class="feedback-card-wrapper">
                <div class="row g-4 mb-5">
                    <div class="col-md-4">
                        <div class="profile-content-card h-100 text-center feedback-card">
                            <div class="feedback-type-icon mx-auto"><i class="bi bi-chat-heart"></i></div>
                            <h6 class="fw-bold text-uppercase small">Suggestions</h6>
                            <p class="text-muted smaller mb-0">Feature requests or general improvements.</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="profile-content-card h-100 text-center feedback-card">
                            <div class="feedback-type-icon mx-auto"><i class="bi bi-shield-exclamation"></i></div>
                            <h6 class="fw-bold text-uppercase small">Report Issues</h6>
                            <p class="text-muted smaller mb-0">Bugs, broken links, or checkout problems.</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="profile-content-card h-100 text-center feedback-card">
                            <div class="feedback-type-icon mx-auto"><i class="bi bi-star"></i></div>
                            <h6 class="fw-bold text-uppercase small">Service Quality</h6>
                            <p class="text-muted smaller mb-0">Feedback on our support or store experience.</p>
                        </div>
                    </div>
                </div>

                <div class="profile-content-card p-4 p-md-5">
                    <asp:Panel ID="pnlMessage" runat="server" Visible="false"
                        CssClass="alert alert-success rounded-0 mb-5 border-0 bg-success-subtle text-success text-center px-4 py-3">
                        <i class="bi bi-check-circle-fill me-2"></i>
                        <asp:Literal ID="litMessage" runat="server"></asp:Literal>
                    </asp:Panel>

                    <div class="row g-4">
                        <div class="col-md-6">
                            <label class="form-label-premium">Full Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control-premium w-100"
                                placeholder="e.g. John Doe"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                                ErrorMessage="Please enter your name" CssClass="text-danger small mt-1 d-block"
                                Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-premium">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-premium w-100"
                                TextMode="Email" placeholder="e.g. john@example.com"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                ErrorMessage="Email is required" CssClass="text-danger small mt-1 d-block"
                                Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-12">
                            <label class="form-label-premium">Topic / Subject</label>
                            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control-premium w-100">
                                <asp:ListItem Value="General Suggestion">General Suggestion</asp:ListItem>
                                <asp:ListItem Value="Website Bug / Error">Website Bug / Error</asp:ListItem>
                                <asp:ListItem Value="Product Inquiry">Product Inquiry</asp:ListItem>
                                <asp:ListItem Value="Shipping / Delivery">Shipping / Delivery</asp:ListItem>
                                <asp:ListItem Value="Other">Other</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-12">
                            <label class="form-label-premium">Your Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control-premium w-100"
                                TextMode="MultiLine" Rows="6" placeholder="Be as detailed as possible..."></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage"
                                ErrorMessage="Please enter your feedback" CssClass="text-danger small mt-1 d-block"
                                Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-12 mt-5">
                            <asp:Button ID="btnSubmit" runat="server" Text="Send Message"
                                CssClass="btn-submit-premium w-100" OnClick="btnSubmit_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Focus first input on load if not mobile
                if (window.innerWidth > 768) {
                    const firstInput = document.getElementById('<%= txtName.ClientID %>');
                    if (firstInput) firstInput.focus();
                }

                // Add scroll animation to card
                const card = document.querySelector('.profile-content-card');
                if (card) {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(20px)';
                    card.style.transition = 'all 0.8s cubic-bezier(0.165, 0.84, 0.44, 1)';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, 100);
                }
            });
        </script>
    </asp:Content>
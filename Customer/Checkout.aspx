<%@ Page Title="Secure Checkout - SastoSale" Language="C#" MasterPageFile="~/MasterPages/CustomerMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="SastoSaleNepal.Customer.Checkout" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .payment-option {
                border: 1px solid var(--border-color);
                padding: 20px;
                cursor: pointer;
                transition: var(--transition);
                text-align: center;
                height: 100%;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
            }

            .payment-option:hover {
                border-color: var(--primary);
            }

            .payment-option.active {
                border-color: var(--primary);
                background: var(--soft-gray);
                border-width: 2px;
            }

            .checkout-step-title {
                font-size: 14px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 2px;
                margin-bottom: 30px;
                display: flex;
                align-items: center;
                gap: 15px;
            }

            .checkout-step-title span {
                width: 24px;
                height: 24px;
                background: var(--primary);
                color: var(--white);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 12px;
                border-radius: 50%;
            }

            .btn-premium-inactive {
                opacity: 0.5;
                cursor: not-allowed;
                pointer-events: auto !important;
                /* Allow click so validation message can show */
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="container py-5">

            <!-- VISIBILITY & MAPPING: Checkout Progress Steps -->
            <div class="checkout-progress">
                <div class="progress-step completed">
                    <span class="step-number"><i class="bi bi-check"></i></span>
                    <span class="d-none d-md-inline">Shopping Bag</span>
                </div>
                <div class="progress-connector done"></div>
                <div class="progress-step active">
                    <span class="step-number">2</span>
                    <span class="d-none d-md-inline">Checkout</span>
                </div>
                <div class="progress-connector"></div>
                <div class="progress-step">
                    <span class="step-number">3</span>
                    <span class="d-none d-md-inline">Confirmation</span>
                </div>
            </div>
            <div class="row g-5">
                <div class="col-lg-8">
                    <div class="profile-content-card">
                        <div class="checkout-step-title">
                            <span>1</span> Shipping Information
                        </div>
                        <div class="row g-4 mb-5">
                            <div class="col-12">
                                <asp:Literal ID="litError" runat="server"></asp:Literal>
                            </div>
                            <div class="col-12">
                                <label class="form-label-premium">Recipient Name</label>
                                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-premium w-100"
                                    placeholder="Full Name"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-premium">Phone Number</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control-premium w-100"
                                    placeholder="98XXXXXXXX"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-premium">City</label>
                                <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-control-premium w-100">
                                    <asp:ListItem Value="">-- Select City --</asp:ListItem>
                                    <asp:ListItem>Kathmandu</asp:ListItem>
                                    <asp:ListItem>Lalitpur</asp:ListItem>
                                    <asp:ListItem>Bhaktapur</asp:ListItem>
                                    <asp:ListItem>Pokhara</asp:ListItem>
                                    <asp:ListItem>Butwal</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-12">
                                <label class="form-label-premium">Detailed Address</label>
                                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2"
                                    CssClass="form-control-premium w-100" placeholder="Street, Ward, Landmark...">
                                </asp:TextBox>
                            </div>
                        </div>

                        <div class="checkout-step-title mt-5">
                            <span>2</span> Payment Method
                        </div>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <div class="payment-option" onclick="selectPayment(this, 'COD')">
                                    <img src="/Assets/images/cod.png" alt="COD" style="height: 55px; width: 65px;" class="mb-2" />
                                    <!-- <div class="small fw-bold text-uppercase tracking-widest">COD</div> -->
                                    <input type="radio" name="paymentOption" value="COD" class="d-none" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="payment-option" onclick="selectPayment(this, 'eSewa')">
                                    <img src="https://esewa.com.np/common/images/esewa-logo.png" alt="eSewa"
                                        style="height: 35px;" class="mb-2" />
                                    <!-- <div class="small fw-bold text-uppercase tracking-widest">eSewa</div> -->
                                    <input type="radio" name="paymentOption" value="eSewa" class="d-none" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="payment-option" onclick="selectPayment(this, 'Khalti')">
                                    <img src="/Assets/images/khalti-logo.png" alt="Khalti" style="height: 35px;"
                                        class="mb-2" />
                                    <!-- <div class="small fw-bold text-uppercase tracking-widest">Khalti</div> -->
                                    <input type="radio" name="paymentOption" value="Khalti" class="d-none" />
                                </div>
                            </div>
                        </div>
                        <asp:HiddenField ID="hfPaymentMethod" runat="server" Value="" />
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="cart-summary">
                        <h3 class="title-thin mb-4">Order Review</h3>
                        <div class="mb-4">
                            <asp:Repeater ID="rptReviewItems" runat="server">
                                <ItemTemplate>
                                    <div class="d-flex justify-content-between align-items-start mb-3">
                                        <div class="small">
                                            <span class="text-muted">
                                                <%# Eval("Quantity") %>x
                                            </span>
                                            <%# Eval("Name") %>
                                        </div>
                                        <div class="small fw-bold">Rs. <%# (Convert.ToDecimal(Eval("Price")) *
                                                Convert.ToInt32(Eval("Quantity"))).ToString("N0") %>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <div class="border-top pt-4">
                            <div class="d-flex justify-content-between mb-2 small text-uppercase tracking-widest">
                                <span class="text-muted">Subtotal</span>
                                <span>Rs. <asp:Literal ID="litSubtotal" runat="server"></asp:Literal></span>
                            </div>
                            <div class="d-flex justify-content-between mb-4 small text-uppercase tracking-widest">
                                <span class="text-muted">Shipping</span>
                                <span class="text-dark fw-bold">Free</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <span class="h5 mb-0 title-thin">Total</span>
                                <span class="h4 mb-0 fw-bold underline">Rs. <asp:Literal ID="litTotal" runat="server">
                                    </asp:Literal></span>
                            </div>
                        </div>

                        <asp:Button ID="btnPlaceOrder" runat="server" Text="Complete Purchase"
                            CssClass="btn-premium w-100 btn-premium-inactive" OnClick="btnPlaceOrder_Click"
                            OnClientClick="return validateCheckout();" />

                    </div>
                </div>
            </div>
        </div>

        <script>
            function selectPayment(element, method) {
                // FEEDBACK: Visual selection with checkmark
                document.querySelectorAll('.payment-option').forEach(opt => {
                    opt.classList.remove('active');
                    const check = opt.querySelector('.payment-check');
                    if (check) check.remove();
                });
                element.classList.add('active');
                // Add checkmark icon for visual feedback
                const check = document.createElement('i');
                check.className = 'bi bi-check-circle-fill payment-check';
                check.style.cssText = 'color: var(--success); font-size: 18px; margin-top: 8px;';
                element.appendChild(check);
                document.getElementById('<%= hfPaymentMethod.ClientID %>').value = method;
                element.querySelector('input[type="radio"]').checked = true;
                // CONSTRAINTS: Enable Place Order when payment is selected
                updateButtonState();
                showToast('Payment', method + ' selected', 'success');
            }



            // FEEDBACK: Validate form before submission
            function validateCheckout() {
                const btn = document.getElementById('<%= btnPlaceOrder.ClientID %>');
                const payment = document.getElementById('<%= hfPaymentMethod.ClientID %>').value;
                const name = document.getElementById('<%= txtFullName.ClientID %>').value.trim();
                const phone = document.getElementById('<%= txtPhone.ClientID %>').value.trim();
                const city = document.getElementById('<%= ddlCity.ClientID %>').value;
                const address = document.getElementById('<%= txtAddress.ClientID %>').value.trim();

                if (!name || !phone || !city || !address) {
                    showToast('Shipping Info', 'Please fill in all shipping details.', 'error');
                    return false;
                }

                if (!payment) {
                    showToast('Payment Method', 'Please select a payment method.', 'error');
                    return false;
                }

                showLoading('Placing your order...');
                return true;
            }

            // Simple visual check for fields
            function updateButtonState() {
                const name = document.getElementById('<%= txtFullName.ClientID %>').value.trim();
                const phone = document.getElementById('<%= txtPhone.ClientID %>').value.trim();
                const city = document.getElementById('<%= ddlCity.ClientID %>').value;
                const address = document.getElementById('<%= txtAddress.ClientID %>').value.trim();
                const payment = document.getElementById('<%= hfPaymentMethod.ClientID %>').value;
                const btn = document.getElementById('<%= btnPlaceOrder.ClientID %>');

                if (name && phone && city && address && payment) {
                    btn.classList.remove('btn-premium-inactive');
                } else {
                    btn.classList.add('btn-premium-inactive');
                }
            }

            // CONSTRAINTS: Monitor all required fields
            document.addEventListener('DOMContentLoaded', function () {
                const fields = ['<%= txtFullName.ClientID %>', '<%= txtPhone.ClientID %>', '<%= txtAddress.ClientID %>'];
                fields.forEach(id => {
                    const el = document.getElementById(id);
                    if (el) {
                        el.addEventListener('input', updateButtonState);
                        el.addEventListener('blur', function () {
                            validateField(this);
                        });
                    }
                });
                const ddl = document.getElementById('<%= ddlCity.ClientID %>');
                if (ddl) {
                    ddl.addEventListener('change', function () {
                        updateButtonState();
                        if (this.value) this.classList.add('is-valid');
                        else this.classList.remove('is-valid');
                    });
                }
                updateButtonState();
            });
        </script>
    </asp:Content>
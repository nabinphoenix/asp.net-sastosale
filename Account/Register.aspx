<%@ Page Title="Create Account - SastoSale" Language="C#" MasterPageFile="~/MasterPages/MinimalMaster.Master"
    AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="SastoSaleNepal.Account.Register" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .auth-page-wrapper {
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 40px 20px;
                background-color: var(--soft-gray);
            }

            .auth-card {
                background: var(--white);
                width: 100%;
                max-width: 1200px;
                display: flex;
                flex-direction: row;
                border: 1px solid var(--border-color);
                box-shadow: 0 40px 100px rgba(0, 0, 0, 0.08);
                border-radius: 8px;
                overflow: hidden;
                min-height: 800px;
            }

            .auth-side-brand {
                flex: 0 0 400px;
                background: linear-gradient(135deg, #111 0%, #000 100%);
                padding: 60px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                color: var(--white);
                position: relative;
            }

            .auth-side-brand h1 {
                font-size: 36px;
                font-weight: 300;
                margin-bottom: 20px;
                line-height: 1.2;
            }

            .auth-side-brand p {
                font-size: 16px;
                opacity: 0.6;
                line-height: 1.6;
            }

            .auth-form-side {
                flex: 1;
                padding: 60px 80px;
                background: var(--white);
            }

            @media (max-width: 992px) {
                .auth-side-brand {
                    display: none;
                }

                .auth-card {
                    max-width: 800px;
                }

                .auth-form-side {
                    padding: 50px 40px;
                }
            }

            @media (max-width: 576px) {
                .auth-card {
                    border: none;
                    box-shadow: none;
                    background: transparent;
                }

                .auth-form-side {
                    padding: 30px 15px;
                }
            }

            .auth-header {
                text-align: left;
                margin-bottom: 40px;
            }

            .auth-header h2 {
                font-size: 32px;
                font-weight: 300;
                margin-bottom: 8px;
                letter-spacing: -0.5px;
            }

            .auth-header p {
                color: var(--text-muted);
                font-size: 15px;
                font-weight: 400;
            }

            .form-label-premium {
                display: block;
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-bottom: 10px;
                color: var(--primary);
            }

            .form-control-premium {
                height: 55px;
                padding: 0 20px;
                font-size: 15px;
                border: 1px solid #ddd;
                transition: var(--transition);
                border-radius: 4px;
                width: 100%;
                background: #fbfbfb;
            }

            .form-control-premium:focus {
                border-color: var(--accent);
                background: var(--white);
                box-shadow: 0 0 0 1px var(--accent);
                outline: none;
            }

            .btn-premium {
                height: 60px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 13px;
                font-weight: 700;
                letter-spacing: 2px;
                margin-top: 10px;
                border-radius: 4px;
            }

            .btn-back {
                font-size: 12px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 1px;
                color: var(--text-muted);
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                margin-bottom: 30px;
                transition: var(--transition);
            }

            .btn-back:hover {
                color: var(--accent);
                transform: translateX(-5px);
            }

            .cursor-pointer {
                cursor: pointer !important;
            }

            /* --- Password Strength Meter --- */
            .password-strength {
                height: 4px;
                border-radius: 2px;
                background: var(--border-color);
                margin-top: 8px;
                overflow: hidden;
                transition: var(--transition);
            }

            .password-strength .strength-bar {
                height: 100%;
                border-radius: 2px;
                transition: width 0.4s ease, background 0.4s ease;
                width: 0;
            }

            .password-strength .strength-bar.weak {
                width: 25%;
                background: var(--danger);
            }

            .password-strength .strength-bar.fair {
                width: 50%;
                background: var(--warning);
            }

            .password-strength .strength-bar.good {
                width: 75%;
                background: var(--info);
            }

            .password-strength .strength-bar.strong {
                width: 100%;
                background: var(--success);
            }

            .strength-label {
                font-size: 10px;
                text-transform: uppercase;
                letter-spacing: 1px;
                margin-top: 4px;
                font-weight: 600;
            }

            .strength-label.weak {
                color: var(--danger);
            }

            .strength-label.fair {
                color: var(--warning);
            }

            .strength-label.good {
                color: var(--info);
            }

            .strength-label.strong {
                color: var(--success);
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="auth-page-wrapper">
            <div class="auth-card">
                <div class="auth-side-brand">
                    <div class="brand-logo mb-5">
                        <img src="/Assets/images/new_logo.png"
                            style="width: 220px; height: auto; filter: brightness(0) invert(1);" alt="SastoSale" />
                    </div>
                    <h1>Create Your <br />Premium Account</h1>
                    <p>Join thousands of satisfied shoppers. Get exclusive access to new arrivals, sales, and a seamless
                        checkout experience.</p>
                </div>

                <div class="auth-form-side">
                    <a href="../Guest/Home.aspx" class="btn-back">
                        <i class="bi bi-arrow-left"></i> Back to Home
                    </a>

                    <div class="auth-header">
                        <h2 class="title-thin">Register</h2>
                        <p>Sign up to start your shopping journey</p>
                    </div>

                    <div class="row g-4">
                        <div class="col-md-6 text-center">
                            <label class="form-label-premium">Profile Picture</label>
                            <div class="mb-3">
                                <i class="bi bi-person-circle display-4 text-muted"></i>
                            </div>
                            <asp:FileUpload ID="fuProfile" runat="server" CssClass="form-control-premium w-100" />
                            <div class="text-muted" style="font-size: 10px; margin-top: 5px;">Optional: You can add this
                                later</div>
                        </div>

                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label-premium">Account Role</label>
                                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control-premium w-100">
                                    <asp:ListItem Text="Customer (Buyer)" Value="Customer"></asp:ListItem>
                                    <asp:ListItem Text="Administrator (Staff)" Value="Admin"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="mb-3">
                                <label class="form-label-premium">Full Name</label>
                                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-premium w-100"
                                    placeholder="Enter your full name"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName"
                                    ErrorMessage="Name is required" CssClass="text-danger x-small" Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label-premium">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-premium w-100"
                                placeholder="name@example.com" TextMode="Email"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                ErrorMessage="Email is required" CssClass="text-danger x-small" Display="Dynamic">
                            </asp:RequiredFieldValidator>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label-premium">Password</label>
                            <div class="position-relative">
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control-premium w-100"
                                    placeholder="Create a password" TextMode="Password"></asp:TextBox>
                                <span
                                    class="position-absolute top-50 end-0 translate-middle-y me-3 cursor-pointer text-muted"
                                    style="z-index: 10;" onclick="toggleRegPass('<%= txtPassword.ClientID %>', this)">
                                    <i class="bi bi-eye-slash fs-5" style="pointer-events: none;"></i>
                                </span>
                            </div>
                            <!-- CONSTRAINTS: Password Strength Meter -->
                            <div class="password-strength" id="passwordStrength">
                                <div class="strength-bar" id="strengthBar"></div>
                            </div>
                            <div class="strength-label" id="strengthLabel"></div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label-premium">Confirm Password</label>
                            <div class="position-relative">
                                <asp:TextBox ID="txtConfirmPassword" runat="server"
                                    CssClass="form-control-premium w-100" placeholder="Re-enter password"
                                    TextMode="Password"></asp:TextBox>
                                <span
                                    class="position-absolute top-50 end-0 translate-middle-y me-3 cursor-pointer text-muted"
                                    style="z-index: 10;"
                                    onclick="toggleRegPass('<%= txtConfirmPassword.ClientID %>', this)">
                                    <i class="bi bi-eye-slash fs-5" style="pointer-events: none;"></i>
                                </span>
                            </div>
                            <!-- FEEDBACK: Password match indicator -->
                            <div class="validation-msg" id="matchIndicator" style="display:none;">
                                <i class="bi"></i> <span></span>
                            </div>
                        </div>

                        <div class="col-12">
                            <asp:CompareValidator ID="cvPassword" runat="server" ControlToCompare="txtPassword"
                                ControlToValidate="txtConfirmPassword" ErrorMessage="Passwords do not match"
                                CssClass="text-danger x-small" Display="Dynamic"></asp:CompareValidator>
                        </div>
                    </div>

                    <div class="mt-4 mb-4">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="terms" required checked>
                            <label class="small text-muted text-uppercase tracking-widest" style="font-size: 10px;"
                                for="terms">
                                I agree to the <a href="#" class="text-dark fw-bold">Terms & Conditions</a>
                            </label>
                        </div>
                    </div>

                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-premium w-100"
                        OnClick="btnRegister_Click" />

                    <div class="text-center mt-5 pt-4 border-top">
                        <p class="text-muted small text-uppercase tracking-widest" style="font-size: 10px;">Already have
                            an
                            account? <br />
                            <a href="Login.aspx" class="text-dark fw-bold mt-2 d-inline-block">Login Here</a>
                        </p>
                    </div>

                    <asp:Literal ID="lblMessage" runat="server"></asp:Literal>
                </div> <!-- End auth-form-side -->
            </div> <!-- End auth-card -->
        </div> <!-- End auth-page-wrapper -->

        <script>
            function toggleRegPass(id, btn) {
                const input = document.getElementById(id);
                if (input) {
                    const isPass = input.getAttribute('type') === 'password';
                    input.setAttribute('type', isPass ? 'text' : 'password');
                    const icon = btn.querySelector('i');
                    if (icon) {
                        icon.classList.toggle('bi-eye-slash');
                        icon.classList.toggle('bi-eye');
                    }
                }
            }

            document.addEventListener('DOMContentLoaded', function () {
                const nameInput = document.getElementById('<%= txtFullName.ClientID %>');
                const emailInput = document.getElementById('<%= txtEmail.ClientID %>');
                const passInput = document.getElementById('<%= txtPassword.ClientID %>');
                const confirmInput = document.getElementById('<%= txtConfirmPassword.ClientID %>');
                const registerBtn = document.getElementById('<%= btnRegister.ClientID %>');
                const strengthBar = document.getElementById('strengthBar');
                const strengthLabel = document.getElementById('strengthLabel');
                const matchIndicator = document.getElementById('matchIndicator');

                // CONSTRAINTS: Disable submit until form is valid
                function checkFormValidity() {
                    const nameValid = nameInput.value.trim() !== '';
                    const emailValid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailInput.value);
                    const passValid = passInput.value.length >= 6;
                    const matchValid = confirmInput.value === passInput.value && confirmInput.value !== '';
                    if (nameValid && emailValid && passValid && matchValid) {
                        registerBtn.classList.remove('btn-disabled');
                        registerBtn.disabled = false;
                    } else {
                        registerBtn.classList.add('btn-disabled');
                        registerBtn.disabled = true;
                    }
                }

                // FEEDBACK: Real-time validation on blur
                [nameInput, emailInput].forEach(input => {
                    input.addEventListener('blur', function () {
                        if (this.value.trim() !== '') validateField(this);
                    });
                    input.addEventListener('input', checkFormValidity);
                });

                // CONSTRAINTS: Password strength meter
                passInput.addEventListener('input', function () {
                    const strength = checkPasswordStrength(this.value);
                    strengthBar.className = 'strength-bar ' + strength;
                    strengthLabel.className = 'strength-label ' + strength;
                    const labels = { weak: 'Weak', fair: 'Fair', good: 'Good', strong: 'Strong' };
                    strengthLabel.textContent = this.value ? labels[strength] : '';
                    checkFormValidity();
                });

                // FEEDBACK: Password match indicator
                confirmInput.addEventListener('input', function () {
                    if (this.value === '') {
                        matchIndicator.style.display = 'none';
                    } else if (this.value === passInput.value) {
                        matchIndicator.style.display = 'flex';
                        matchIndicator.className = 'validation-msg success';
                        matchIndicator.querySelector('i').className = 'bi bi-check-circle-fill';
                        matchIndicator.querySelector('span').textContent = 'Passwords match';
                        confirmInput.classList.remove('is-invalid');
                        confirmInput.classList.add('is-valid');
                    } else {
                        matchIndicator.style.display = 'flex';
                        matchIndicator.className = 'validation-msg error';
                        matchIndicator.querySelector('i').className = 'bi bi-x-circle-fill';
                        matchIndicator.querySelector('span').textContent = 'Passwords do not match';
                        confirmInput.classList.remove('is-valid');
                        confirmInput.classList.add('is-invalid');
                    }
                    checkFormValidity();
                });

                // Initial state
                checkFormValidity();
            });
        </script>
    </asp:Content>
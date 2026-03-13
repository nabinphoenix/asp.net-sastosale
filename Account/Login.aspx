<%@ Page Title="Login - SastoSale" Language="C#" MasterPageFile="~/MasterPages/MinimalMaster.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SastoSaleNepal.Account.Login" %>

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
                max-width: 1100px;
                display: flex;
                flex-direction: row;
                border: 1px solid var(--border-color);
                box-shadow: 0 40px 100px rgba(0, 0, 0, 0.08);
                border-radius: 8px;
                overflow: hidden;
                min-height: 650px;
            }

            .auth-side-brand {
                flex: 1.1;
                background: linear-gradient(135deg, #1f2937 0%, #000000 100%);
                padding: 80px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                color: var(--white);
                position: relative;
            }

            .auth-side-brand::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: radial-gradient(circle at 20% 30%, rgba(90, 49, 244, 0.15) 0%, transparent 50%);
                pointer-events: none;
            }

            .auth-side-brand h1 {
                font-size: 48px;
                font-weight: 300;
                margin-bottom: 20px;
                line-height: 1.1;
            }

            .auth-side-brand p {
                font-size: 18px;
                opacity: 0.7;
                line-height: 1.6;
                max-width: 400px;
            }

            .auth-form-side {
                flex: 1.2;
                padding: 60px 80px;
                background: var(--white);
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            @media (max-width: 992px) {
                .auth-side-brand {
                    display: none;
                }

                .auth-card {
                    max-width: 550px;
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
                font-size: 36px;
                font-weight: 300;
                margin-bottom: 12px;
                letter-spacing: -1px;
            }

            .auth-header p {
                color: var(--text-muted);
                font-size: 16px;
                font-weight: 400;
            }

            .form-label-premium {
                display: block;
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 2px;
                margin-bottom: 12px;
                color: var(--primary);
            }

            .form-control-premium {
                height: 60px;
                padding: 0 24px;
                font-size: 16px;
                border: 1px solid #ddd;
                transition: var(--transition);
                border-radius: 4px;
                background: #fcfcfc;
            }

            .form-control-premium:focus {
                border-color: var(--accent);
                background: var(--white);
                box-shadow: 0 10px 20px rgba(90, 49, 244, 0.05);
            }

            .btn-premium {
                height: 60px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 14px;
                font-weight: 700;
                letter-spacing: 3px;
                margin-top: 20px;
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
                gap: 10px;
                margin-bottom: 40px;
                transition: var(--transition);
            }

            .btn-back:hover {
                color: var(--accent);
                transform: translateX(-5px);
            }

            .cursor-pointer {
                cursor: pointer !important;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="auth-page-wrapper">
            <div class="auth-card">
                <div class="auth-side-brand">
                    <div class="brand-logo-large mb-5">
                        <img src="/Assets/images/new_logo.png"
                            style="width: 280px; height: auto; filter: brightness(0) invert(1);" alt="SastoSale" />
                    </div>
                    <h1>Elevate Your <br />Shopping Experience.</h1>
                    <p>Access your personalized dashboard, track orders, and explore premium fashion curated just for
                        you.</p>
                </div>

                <div class="auth-form-side">
                    <a href="../Guest/Home.aspx" class="btn-back">
                        <i class="bi bi-arrow-left"></i> Back to Home
                    </a>

                    <div class="auth-header">
                        <h2 class="title-thin">Welcome Back</h2>
                        <p>Sign in to your account to continue</p>
                    </div>

                    <div class="mb-4">
                        <label class="form-label-premium">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control-premium w-100"
                            placeholder="name@example.com" TextMode="Email"></asp:TextBox>
                    </div>

                    <div class="mb-4">
                        <div class="d-flex justify-content-between">
                            <label class="form-label-premium">Password</label>
                            <a href="#" class="small text-muted text-uppercase tracking-widest"
                                style="font-size: 9px; font-weight: 700;">Forgot?</a>
                        </div>
                        <div class="position-relative">
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control-premium w-100"
                                placeholder="Password" TextMode="Password"></asp:TextBox>
                            <span
                                class="position-absolute top-50 end-0 translate-middle-y me-3 cursor-pointer text-muted"
                                style="z-index: 10;" onclick="toggleLoginPass('<%= txtPassword.ClientID %>', this)">
                                <i class="bi bi-eye-slash fs-5" style="pointer-events: none;"></i>
                            </span>
                        </div>
                    </div>

                    <div class="mb-4 d-flex align-items-center">
                        <asp:CheckBox ID="chkRemember" runat="server" CssClass="form-check-input me-3" />
                        <label class="small text-muted text-uppercase tracking-widest"
                            style="font-size: 10px; font-weight: 600;" for="MainContent_chkRemember">Keep me signed
                            in</label>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn-premium w-100"
                        OnClick="btnLogin_Click" />

                    <div class="text-center mt-5 pt-4 border-top">
                        <p class="text-muted small text-uppercase tracking-widest" style="font-size: 11px;">New to
                            SastoSale? <br />
                            <a href="Register.aspx" class="text-dark fw-bold mt-2 d-inline-block"
                                style="font-size: 14px; letter-spacing: 0.5px;">Create an account</a>
                        </p>
                    </div>

                    <asp:Literal ID="lblMessage" runat="server"></asp:Literal>
                </div>
            </div>
        </div>

        <script>
            function toggleLoginPass(id, btn) {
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
                const emailInput = document.getElementById('<%= txtEmail.ClientID %>');
                const passInput = document.getElementById('<%= txtPassword.ClientID %>');
                const loginBtn = document.getElementById('<%= btnLogin.ClientID %>');

                // CONSTRAINTS: Disable submit until both fields are filled
                function checkFormValidity() {
                    if (!emailInput || !passInput || !loginBtn) return;
                    const emailValid = emailInput.value.trim() !== '' && /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailInput.value);
                    const passValid = passInput.value.trim().length >= 1;
                    if (emailValid && passValid) {
                        loginBtn.classList.remove('btn-disabled');
                        loginBtn.disabled = false;
                        loginBtn.style.opacity = '1';
                    } else {
                        loginBtn.classList.add('btn-disabled');
                        loginBtn.disabled = true;
                        loginBtn.style.opacity = '0.6';
                    }
                }

                if (emailInput) {
                    emailInput.addEventListener('input', checkFormValidity);
                    emailInput.addEventListener('blur', checkFormValidity);
                }
                if (passInput) {
                    passInput.addEventListener('input', checkFormValidity);
                }

                // Initial state: disable button
                checkFormValidity();
            });
        </script>
    </asp:Content>
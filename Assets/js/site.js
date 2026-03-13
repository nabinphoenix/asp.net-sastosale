/* 
    -----------------------------------
    SastoSale Premium Design System
    Global JavaScript Logic
    v11
    -----------------------------------
*/

document.addEventListener('DOMContentLoaded', function () {
    const initModules = [
        { name: 'Active Nav', func: highlightActiveNav },
        { name: 'Scroll Effects', func: initScrollEffects },
        { name: 'Hero Slider', func: initHeroSlider },
        { name: 'Form Handlers', func: initFormHandlers },
        { name: 'Password Toggles', func: initPasswordToggles },
        { name: 'Keyboard Shortcuts', func: initKeyboardShortcuts },
        { name: 'Button Ripples', func: initButtonRipples },
        { name: 'Quick View', func: initQuickViewTriggers },
        { name: 'ATC Modal', func: initAtcModalUrls }
    ];

    initModules.forEach(mod => {
        try {
            mod.func();
        } catch (e) {
            console.error(`Module [${mod.name}] failed to initialize:`, e);
        }
    });
});

function highlightActiveNav() {
    const currentPath = window.location.pathname.toLowerCase();
    const currentSearch = window.location.search.toLowerCase();

    document.querySelectorAll('.nav-link, .sidebar-link').forEach(link => {
        link.classList.remove('active', 'current-page');
        let href = (link.getAttribute('href') || '').toLowerCase();

        // Normalize paths
        if (href.startsWith('..')) {
            href = href.substring(href.lastIndexOf('/') + 1);
        } else if (href.includes('/')) {
            href = href.split('/').pop();
        }

        const fileName = currentPath.split('/').pop();

        if (fileName === href) {
            // Check query strings for category pages
            if (href.includes('cat=')) {
                if (currentSearch.includes(href.split('?')[1])) {
                    link.classList.add('active', 'current-page');
                }
            } else if (!currentSearch.includes('cat=')) {
                link.classList.add('active', 'current-page');
            }
        }
    });
}

function initScrollEffects() {
    const header = document.querySelector('.site-header');
    const backToTopBtn = document.getElementById('backToTop');

    window.addEventListener('scroll', function () {
        if (header) {
            if (window.scrollY > 50) header.classList.add('sticky');
            else header.classList.remove('sticky');
        }

        if (backToTopBtn) {
            if (window.scrollY > 300) {
                backToTopBtn.style.opacity = '1';
                backToTopBtn.style.visibility = 'visible';
                backToTopBtn.style.pointerEvents = 'auto';
            } else {
                backToTopBtn.style.opacity = '0';
                backToTopBtn.style.visibility = 'hidden';
                backToTopBtn.style.pointerEvents = 'none';
            }
        }
    });
}

function scrollToTop() {
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// === TOAST SYSTEM ===
function showToast(title, message, type = 'success') {
    const toast = document.getElementById('globalToast');
    if (!toast) return;

    const titleEl = document.getElementById('toastTitle');
    const msgEl = document.getElementById('toastMessage');
    const icon = toast.querySelector('i');

    if (titleEl) titleEl.textContent = title;
    if (msgEl) msgEl.textContent = message;

    toast.className = 'toast-notification ' + type;
    if (icon) {
        if (type === 'success') icon.className = 'bi bi-check-circle-fill';
        else if (type === 'warning') icon.className = 'bi bi-exclamation-triangle-fill';
        else icon.className = 'bi bi-exclamation-circle-fill';
    }

    toast.classList.add('show');
    setTimeout(() => {
        toast.classList.remove('show');
    }, 3000);
}

function validateAtcTerms() {
    const chk = document.getElementById('atcTermsCheck');
    if (chk && !chk.checked) {
        showToast('Terms Required', 'Please agree to the terms and conditions before checking out.', 'warning');
        return false;
    }
    return true;
}

// === CONFIRM MODAL (for cart remove etc.) ===
function showConfirm(title, message, onConfirm) {
    const modal = document.getElementById('confirmModal');
    if (!modal) {
        // Fallback to browser confirm
        if (confirm(message)) onConfirm();
        return;
    }
    document.getElementById('confirmTitle').textContent = title || 'Are you sure?';
    document.getElementById('confirmMessage').textContent = message || 'This action cannot be undone.';
    const actionBtn = document.getElementById('confirmAction');
    // Remove old handler and set new
    const newBtn = actionBtn.cloneNode(true);
    actionBtn.parentNode.replaceChild(newBtn, actionBtn);
    newBtn.addEventListener('click', function () {
        closeConfirm();
        onConfirm();
    });
    modal.classList.add('active');
}

function closeConfirm() {
    const modal = document.getElementById('confirmModal');
    if (modal) modal.classList.remove('active');
}

// === BADGE UPDATES ===
function updateCartCount(count) {
    document.querySelectorAll('.cart-count-value').forEach(el => {
        el.textContent = count;
        el.parentElement.classList.add('pulse-animation');
        setTimeout(() => el.parentElement.classList.remove('pulse-animation'), 1000);
    });
}

function updateWishlistCount(count) {
    document.querySelectorAll('.wishlist-count-value').forEach(el => {
        el.textContent = count;
        el.parentElement.classList.add('pulse-animation');
        setTimeout(() => el.parentElement.classList.remove('pulse-animation'), 1000);
    });
}

// === PRODUCT ACTIONS ===
function toggleWishlist(btn) {
    const productId = btn.getAttribute('data-product-id');
    if (typeof PageMethods !== 'undefined' && PageMethods.AddToWishlist) {
        const icon = btn.querySelector('i');
        const origClass = icon.className;
        icon.className = 'bi bi-arrow-repeat';
        icon.style.animation = 'spin 0.6s linear infinite';

        PageMethods.AddToWishlist(productId, function (result) {
            icon.style.animation = '';
            if (result.success) {
                showToast('Wishlist', result.message, 'success');
                updateWishlistCount(result.wishlistCount);
                icon.className = 'bi bi-heart-fill';
                icon.style.color = 'var(--danger)';
                btn.classList.add('active');
            } else {
                icon.className = origClass;
                if (result.requireLogin) {
                    window.location.href = '/Account/Login.aspx?ReturnUrl=' + encodeURIComponent(window.location.pathname + window.location.search);
                } else {
                    showToast('Error', result.message, 'error');
                }
            }
        }, function () {
            icon.className = origClass;
            icon.style.animation = '';
            showToast('Error', 'Connection failed.', 'error');
        });
    }
    return false;
}

// === ATC MODAL STATE ===
var _atcCurrentProduct = null;
var _atcCurrentQty = 1;
var _atcUnitPrice = 0;
var _atcCartTotal = 0;

function initAtcModalUrls() {
    const cartUrlEl = document.getElementById('hfCartUrl');
    const checkoutUrlEl = document.getElementById('hfCheckoutUrl');
    const viewCartBtn = document.getElementById('atcViewCartBtn');
    const checkoutBtn = document.getElementById('atcCheckoutBtn');
    if (viewCartBtn && cartUrlEl) viewCartBtn.href = cartUrlEl.value;
    if (checkoutBtn && checkoutUrlEl) checkoutBtn.href = checkoutUrlEl.value;
}

function openAddToCartModal(productName, productImg, productPrice, size, qty, cartCount, productId, categoryId) {
    _atcCurrentProduct = { productId, categoryId, productName, productImg, productPrice, size };
    _atcCurrentQty = qty || 1;
    _atcUnitPrice = parseFloat(productPrice) || 0;

    const modal = document.getElementById('addToCartModal');
    if (!modal) return;

    // Set product info
    document.getElementById('atcProductImg').src = productImg || '';
    document.getElementById('atcProductName').textContent = productName || '';

    var metaParts = [];
    if (size) metaParts.push('Size: ' + size);
    document.getElementById('atcProductMeta').textContent = metaParts.join(' | ');

    document.getElementById('atcQtyDisplay').textContent = _atcCurrentQty;
    // Left: Always show Unit Price (for single quantity as requested)
    document.getElementById('atcProductPrice').textContent = 'Rs. ' + _atcUnitPrice.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });

    // Right: Show Item Subtotal (UnitPrice * Qty) - will "increase wisely"
    var itemSubtotal = _atcUnitPrice * _atcCurrentQty;
    document.getElementById('atcCartTotal').textContent = 'Rs. ' + (itemSubtotal).toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });

    modal.style.display = 'flex';
    document.body.style.overflow = 'hidden';

    // Load recommendations
    loadAtcRecommendations(productId, categoryId);
}

function openAddToCartModalWithTotal(productName, productImg, productPrice, size, qty, cartTotal, productId, categoryId) {
    _atcCurrentProduct = { productId, categoryId, productName, productImg, productPrice, size };
    _atcCurrentQty = qty || 1;
    _atcUnitPrice = parseFloat(productPrice) || 0;

    const modal = document.getElementById('addToCartModal');
    if (!modal) return;

    document.getElementById('atcProductImg').src = productImg || '';
    document.getElementById('atcProductName').textContent = productName || '';

    var metaParts = [];
    if (size) metaParts.push('Size: ' + size);
    document.getElementById('atcProductMeta').textContent = metaParts.join(' | ');

    document.getElementById('atcQtyDisplay').textContent = _atcCurrentQty;
    // Left: Single unit price
    document.getElementById('atcProductPrice').textContent = 'Rs. ' + _atcUnitPrice.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });

    // Right: Item Subtotal
    var itemSubtotal = _atcUnitPrice * _atcCurrentQty;
    document.getElementById('atcCartTotal').textContent = 'Rs. ' + itemSubtotal.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });

    modal.style.display = 'flex';
    document.body.style.overflow = 'hidden';

    loadAtcRecommendations(productId, categoryId);
}

function changeAtcQty(delta) {
    _atcCurrentQty = Math.max(1, _atcCurrentQty + delta);
    document.getElementById('atcQtyDisplay').textContent = _atcCurrentQty;
    if (_atcUnitPrice) {
        // Left: Unit Price (stays same)
        document.getElementById('atcProductPrice').textContent = 'Rs. ' + _atcUnitPrice.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });
        // Right: Subtotal (increases)
        document.getElementById('atcCartTotal').textContent = 'Rs. ' + (_atcUnitPrice * _atcCurrentQty).toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });
    }
}

function closeAddToCartModal() {
    const modal = document.getElementById('addToCartModal');
    if (modal) modal.style.display = 'none';
    document.body.style.overflow = '';
    const recSection = document.getElementById('atcRecommendations');
    if (recSection) recSection.style.display = 'none';
}

function loadAtcRecommendations(productId, categoryId) {
    const recSection = document.getElementById('atcRecommendations');
    const recGrid = document.getElementById('atcRecGrid');
    if (!recSection || !recGrid) return;

    recSection.style.display = 'none';
    recGrid.innerHTML = '';

    if (!categoryId || isNaN(parseInt(categoryId))) return;

    if (typeof PageMethods !== 'undefined' && PageMethods.GetRecommendations) {
        PageMethods.GetRecommendations(parseInt(productId), parseInt(categoryId), function (result) {
            if (result && result.success && result.products && result.products.length > 0) {
                var baseUrl = '';
                var hfBase = document.getElementById('hfProductBaseUrl');
                if (hfBase) baseUrl = hfBase.value;

                result.products.forEach(function (p) {
                    var wrapper = document.createElement('div');
                    wrapper.className = 'atc-rec-card-wrapper';
                    wrapper.style.position = 'relative';

                    var card = document.createElement('a');
                    card.href = baseUrl + '?id=' + p.productId;
                    card.className = 'atc-rec-card';
                    card.style.display = 'block';
                    card.style.textDecoration = 'none';
                    card.style.color = 'inherit';

                    var imgEl = document.createElement('img');
                    imgEl.src = p.imageUrl || '';
                    imgEl.alt = p.name;
                    imgEl.className = 'atc-rec-img';
                    card.appendChild(imgEl);

                    var infoEl = document.createElement('div');
                    infoEl.className = 'atc-rec-info';

                    var nameEl = document.createElement('div');
                    nameEl.className = 'atc-rec-name';
                    nameEl.textContent = p.name.length > 20 ? p.name.substring(0, 20) + '...' : p.name;
                    infoEl.appendChild(nameEl);

                    var priceEl = document.createElement('div');
                    priceEl.className = 'atc-rec-price';
                    if (p.oldPrice) {
                        priceEl.innerHTML = '<span class="atc-rec-old-price">Rs. ' + parseFloat(p.oldPrice).toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 }) + '</span> <span class="atc-rec-sale-price">Rs. ' + parseFloat(p.price).toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 }) + '</span>';
                    } else {
                        priceEl.innerHTML = '<span class="atc-rec-cur-price">Rs. ' + parseFloat(p.price).toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 }) + '</span>';
                    }
                    infoEl.appendChild(priceEl);
                    card.appendChild(infoEl);
                    wrapper.appendChild(card);

                    // Add Quick View Eye Icon
                    var qvBtn = document.createElement('button');
                    qvBtn.type = 'button';
                    qvBtn.className = 'atc-rec-qv-btn qv-trigger';
                    qvBtn.setAttribute('data-id', p.productId);
                    qvBtn.setAttribute('data-name', p.name);
                    qvBtn.setAttribute('data-price', p.price);
                    qvBtn.setAttribute('data-img', p.imageUrl);
                    qvBtn.setAttribute('data-category', categoryId);
                    qvBtn.setAttribute('data-desc', p.description || "Premium quality item from SastoSale.");
                    qvBtn.innerHTML = '<i class="bi bi-eye"></i>';
                    qvBtn.style.position = 'absolute';
                    qvBtn.style.top = '10px';
                    qvBtn.style.right = '10px';
                    qvBtn.style.background = 'white';
                    qvBtn.style.border = 'none';
                    qvBtn.style.borderRadius = '50%';
                    qvBtn.style.width = '30px';
                    qvBtn.style.height = '30px';
                    qvBtn.style.display = 'flex';
                    qvBtn.style.alignItems = 'center';
                    qvBtn.style.justifyContent = 'center';
                    qvBtn.style.boxShadow = '0 2px 5px rgba(0,0,0,0.1)';
                    qvBtn.style.zIndex = '10';
                    wrapper.appendChild(qvBtn);

                    // Add size selection for fashion categories
                    if (categoryId != 1) {
                        var swatchCont = document.createElement('div');
                        swatchCont.className = 'swatches-size mb-2';
                        swatchCont.style.gap = '5px';
                        swatchCont.style.padding = '0 10px';
                        ['S', 'M', 'L', 'XL'].forEach(function (s) {
                            var sbox = document.createElement('button');
                            sbox.type = 'button';
                            sbox.className = 'size-box';
                            sbox.style.width = '28px';
                            sbox.style.height = '28px';
                            sbox.style.fontSize = '10px';
                            sbox.textContent = s;
                            sbox.onclick = function (e) {
                                e.preventDefault();
                                e.stopPropagation();
                                swatchCont.querySelectorAll('.size-box').forEach(b => b.classList.remove('active'));
                                sbox.classList.add('active');
                                wrapper.setAttribute('data-selected-size', s);
                            };
                            swatchCont.appendChild(sbox);
                        });
                        infoEl.appendChild(swatchCont);
                    }

                    var addBtn = document.createElement('button');
                    addBtn.type = 'button';
                    addBtn.className = 'atc-rec-add-btn';
                    addBtn.textContent = 'Add to Cart';
                    addBtn.onclick = function (e) {
                        e.preventDefault();
                        e.stopPropagation();

                        // Terms check
                        const chk = document.getElementById('atcTermsCheck');
                        if (chk && !chk.checked) {
                            showToast('Terms Required', 'Please agree to the terms and conditions first.', 'warning');
                            return;
                        }

                        // Size check
                        var size = wrapper.getAttribute('data-selected-size');
                        if (!size && categoryId != 1) {
                            showToast('Selection Required', 'Please select a size first', 'error');
                            return;
                        }

                        var btn = this;
                        var origText = btn.textContent;
                        btn.textContent = 'Adding...';
                        btn.disabled = true;

                        if (typeof PageMethods !== 'undefined' && PageMethods.AddToCart) {
                            PageMethods.AddToCart(p.productId, 1, size, function (result) {
                                btn.textContent = origText;
                                btn.disabled = false;
                                if (result.success) {
                                    showToast('Added', p.name + ' added to cart', 'success');
                                    updateCartCount(result.cartCount);
                                    // Optionally update total in modal
                                    const totalEl = document.getElementById('atcCartTotal');
                                    if (totalEl && result.cartTotal) {
                                        totalEl.textContent = 'Rs. ' + result.cartTotal.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });
                                    }
                                }
                            });
                        }
                    };
                    infoEl.appendChild(addBtn);
                    recGrid.appendChild(wrapper);
                });

                recSection.style.display = 'block';
            }
        }, function () {
            // Silently fail - recommendations are non-critical
        });
    }
}

// Close ATC modal on overlay click
document.addEventListener('click', function (e) {
    const modal = document.getElementById('addToCartModal');
    if (modal && e.target === modal) closeAddToCartModal();
});

function quickAdd(btn) {
    const productId = btn.getAttribute('data-product-id');
    const card = btn.closest('.product-card-rich, .details-col');
    let size = null;

    if (card) {
        size = card.getAttribute('data-selected-size');
        const hfSize = card.querySelector('[id*="hfSelectedSize"]');
        if (hfSize) size = hfSize.value;
    }

    const sizeSwatches = card ? card.querySelector('.swatches-size') : null;

    if (sizeSwatches && sizeSwatches.offsetParent !== null && !size) {
        showToast('Selection Required', 'Please select a size first', 'error');
        return false;
    }

    if (typeof PageMethods !== 'undefined' && PageMethods.AddToCart) {
        const qtyInput = card ? card.querySelector('[id*="txtQty"]') : null;
        const qty = qtyInput ? parseInt(qtyInput.value) : 1;

        // Get product info for the modal
        const productName = card ? (card.querySelector('.card-title') || card.querySelector('[class*="card-title"]')) : null;
        const productImgEl = card ? card.querySelector('img') : null;
        const productPriceEl = card ? card.querySelector('.card-price') : null;

        // Get category from data-category attribute on the qv-trigger or card
        var categoryId = null;
        var qvTrigger = card ? card.querySelector('.qv-trigger') : null;
        if (qvTrigger) categoryId = qvTrigger.getAttribute('data-category');

        PageMethods.AddToCart(productId, qty, size, function (result) {
            if (result.success) {
                updateCartCount(result.cartCount);
                // Show the ATC modal
                var pName = productName ? productName.textContent.trim() : 'Product';
                var pImg = productImgEl ? productImgEl.src : '';

                // Prefer data-price attribute for accuracy, fallback to parsing text
                var pPriceRaw = card ? card.getAttribute('data-price') : null;
                if (!pPriceRaw && qvTrigger) pPriceRaw = qvTrigger.getAttribute('data-price');

                var pPriceVal = 0;
                if (pPriceRaw) {
                    pPriceVal = parseFloat(pPriceRaw) || 0;
                } else if (productPriceEl) {
                    var pPriceText = productPriceEl.textContent;
                    pPriceVal = parseFloat(pPriceText.replace(/,/g, '').replace(/[^\d.]/g, '')) || 0;
                }

                openAddToCartModalWithTotal(pName, pImg, pPriceVal, size, qty, result.cartTotal, productId, result.categoryId || categoryId || '0');
            } else {
                if (result.requireLogin) {
                    window.location.href = '/Account/Login.aspx?ReturnUrl=' + encodeURIComponent(window.location.pathname + window.location.search);
                } else {
                    showToast('Error', result.message, 'error');
                }
            }
        });
    }
    return false;
}

function selectSize(btn) {
    const parent = btn.parentElement;
    const wasActive = btn.classList.contains('active');
    parent.querySelectorAll('.size-box').forEach(b => b.classList.remove('active'));

    if (wasActive) {
        const card = btn.closest('.product-card-rich');
        if (card) card.removeAttribute('data-selected-size');
    } else {
        btn.classList.add('active');
        const card = btn.closest('.product-card-rich');
        if (card) card.setAttribute('data-selected-size', btn.textContent.trim());
    }
}

// === HERO SLIDER ===
let currentSlide = 0;
let autoSlideInterval;
const slideInterval = 5000;

function initHeroSlider() {
    const slides = document.querySelectorAll('.hero-slider .slide');
    if (!slides.length) return;

    // Create dots if container exists
    const dotsContainer = document.querySelector('.slider-dots');
    if (dotsContainer && !dotsContainer.children.length) {
        slides.forEach((_, i) => {
            const dot = document.createElement('span');
            dot.className = 'dot' + (i === 0 ? ' active' : '');
            dot.onclick = () => showSlide(i);
            dotsContainer.appendChild(dot);
        });
    }

    showSlide(0);
    startAutoSlide();

    // Slider controls
    const nextBtn = document.querySelector('.next-slide');
    const prevBtn = document.querySelector('.prev-slide');
    if (nextBtn) nextBtn.onclick = nextSlide;
    if (prevBtn) prevBtn.onclick = prevSlide;
}

function showSlide(n) {
    const slides = document.querySelectorAll('.hero-slider .slide');
    const dots = document.querySelectorAll('.slider-dots .dot');
    if (!slides.length) return;

    slides.forEach(s => s.classList.remove('active'));
    dots.forEach(d => d.classList.remove('active'));

    currentSlide = (n + slides.length) % slides.length;
    slides[currentSlide].classList.add('active');
    if (dots[currentSlide]) dots[currentSlide].classList.add('active');
}

function nextSlide() {
    showSlide(currentSlide + 1);
    resetAutoSlide();
}

function prevSlide() {
    showSlide(currentSlide - 1);
    resetAutoSlide();
}

function startAutoSlide() {
    autoSlideInterval = setInterval(() => showSlide(currentSlide + 1), slideInterval);
}

function resetAutoSlide() {
    clearInterval(autoSlideInterval);
    startAutoSlide();
}

// === FORM HANDLING ===
function initFormHandlers() {
    document.querySelectorAll('form').forEach(form => {
        form.addEventListener('submit', function (e) {
            if (typeof Page_ClientValidate === 'function' && !Page_ClientValidate()) return;

            const submitBtn = form.querySelector('[type="submit"], .btn-premium, .btn-submit');
            if (submitBtn && !submitBtn.classList.contains('btn-loading')) {
                setTimeout(() => {
                    if (!e.defaultPrevented) {
                        submitBtn.classList.add('btn-loading');
                        const overlay = document.getElementById('loadingOverlay');
                        if (overlay) overlay.classList.add('active');
                    }
                }, 50);
            }
        });
    });
}

function initButtonRipples() {
    document.addEventListener('click', function (e) {
        const btn = e.target.closest('.btn-premium, .ripple-btn');
        if (!btn) return;
        const circle = document.createElement('span');
        circle.classList.add('ripple');
        const rect = btn.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        circle.style.width = circle.style.height = size + 'px';
        circle.style.left = (e.clientX - rect.left - size / 2) + 'px';
        circle.style.top = (e.clientY - rect.top - size / 2) + 'px';
        btn.classList.add('ripple-btn');
        btn.appendChild(circle);
        setTimeout(() => circle.remove(), 600);
    });
}

function initKeyboardShortcuts() {
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') {
            const overlay = document.getElementById('loadingOverlay');
            if (overlay) overlay.classList.remove('active');
            const toasts = document.querySelectorAll('.toast-notification.show');
            toasts.forEach(t => t.classList.remove('show'));
            // Close Quick View on Esc
            closeQuickView();
            // Close ATC modal on Esc
            closeAddToCartModal();
        }

        // Ctrl+K for Search
        if ((e.ctrlKey && e.key === 'k') || (e.key === '/')) {
            const searchInput = document.querySelector('[id*="txtSearch"]');
            if (searchInput && document.activeElement !== searchInput) {
                e.preventDefault();
                searchInput.focus();
            }
        }

        // Hero Slider Keys
        if (e.key === 'ArrowLeft') prevSlide();
        if (e.key === 'ArrowRight') nextSlide();
    });
}

// === QUICK VIEW LOGIC ===
function openQuickView(id, name, price, img, desc, catId, rating, reviewCount) {
    const overlay = document.getElementById('quickViewOverlay');
    if (!overlay) return;

    // Sanitize and format price
    const cleanPrice = String(price).replace(/[^0-9.]/g, '');
    const numericPrice = parseFloat(cleanPrice) || 0;

    document.getElementById('qvProductId').value = id;
    document.getElementById('qvCategoryId').value = catId || "";
    document.getElementById('qvTitle').textContent = name;
    document.getElementById('qvPrice').textContent = 'Rs. ' + numericPrice.toLocaleString('en-US', { minimumFractionDigits: 0, maximumFractionDigits: 2 });
    document.getElementById('qvImg').src = img;
    const descEl = document.getElementById('qvDesc');
    if (descEl) {
        descEl.textContent = desc && desc !== "null" ? desc : "Experience premium comfort and style with this exclusively crafted piece from SastoSale. Designed for modern living using high-quality materials.";
    }
    document.getElementById('qvQty').value = 1;

    // Update Rating Display
    const reviewsDiv = document.querySelector('.qv-reviews');
    if (reviewsDiv) {
        const r = parseFloat(rating) || 0;
        const count = parseInt(reviewCount) || 0;
        let starsHtml = '';
        for (let i = 1; i <= 5; i++) {
            if (i <= Math.floor(r)) starsHtml += '<i class="bi bi-star-fill text-warning"></i> ';
            else if (i - 0.5 <= r) starsHtml += '<i class="bi bi-star-half text-warning"></i> ';
            else starsHtml += '<i class="bi bi-star text-muted"></i> ';
        }
        starsHtml += `<span class="ms-2 text-muted">(${count} ${count === 1 ? 'review' : 'reviews'})</span>`;
        reviewsDiv.innerHTML = starsHtml;
    }

    // Visibility logic for Electronics (ID 1)
    const swatchCont = document.getElementById('qvSwatchContainer');
    const sizeCont = document.getElementById('qvSizeContainer');

    if (catId == "1") {
        if (swatchCont) swatchCont.style.display = 'none';
        if (sizeCont) sizeCont.style.display = 'none';
    } else {
        if (swatchCont) swatchCont.style.display = 'block';
        if (sizeCont) sizeCont.style.display = 'block';
    }

    // Reset sizes
    document.querySelectorAll('#quickViewOverlay .size-box').forEach(b => b.classList.remove('active'));

    overlay.classList.add('active');
    document.body.style.overflow = 'hidden'; // Prevent scroll
}

function closeQuickView() {
    const overlay = document.getElementById('quickViewOverlay');
    if (overlay) {
        overlay.classList.remove('active');
        document.body.style.overflow = '';
    }
}

function updateQvQty(delta) {
    const qtyInput = document.getElementById('qvQty');
    let val = parseInt(qtyInput.value) + delta;
    if (val < 1) val = 1;
    qtyInput.value = val;
}

function quickViewAddToCart() {
    const id = document.getElementById('qvProductId').value;
    const qty = parseInt(document.getElementById('qvQty').value);

    // Find active size
    const activeSize = document.querySelector('#quickViewOverlay .size-box.active');
    const size = activeSize ? activeSize.textContent.trim() : null;
    const catId = document.getElementById('qvCategoryId').value;

    if (!size && catId != "1") {
        showToast('Selection Required', 'Please select a size first', 'error');
        return;
    }

    const termsChk = document.getElementById('qvTermsCheck');
    if (termsChk && !termsChk.checked) {
        showToast('Terms Required', 'Please agree to the terms and conditions', 'warning');
        return;
    }

    // For non-clothing, use "Standard" or null depending on backend expectations
    const finalSize = (catId == "1") ? "Standard" : size;

    if (typeof PageMethods !== 'undefined' && PageMethods.AddToCart) {
        const btn = document.getElementById('qvAddBtn');
        const origText = btn.innerHTML;
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Adding...';

        // Get product info for modal
        var pName = document.getElementById('qvTitle').textContent;
        var pImg = document.getElementById('qvImg').src;
        var pPriceText = document.getElementById('qvPrice').textContent.replace(/[^0-9.]/g, '');
        var pPrice = parseFloat(pPriceText) || 0;

        PageMethods.AddToCart(id, qty, finalSize, function (result) {
            btn.disabled = false;
            btn.innerHTML = origText;

            if (result.success) {
                updateCartCount(result.cartCount);
                closeQuickView();
                // Show ATC modal
                openAddToCartModalWithTotal(pName, pImg, pPrice, finalSize, qty, result.cartTotal, id, result.categoryId || catId);
            } else {
                if (result.requireLogin) {
                    window.location.href = '/Account/Login.aspx?ReturnUrl=' + encodeURIComponent(window.location.pathname);
                } else {
                    showToast('Error', result.message, 'error');
                }
            }
        });
    }
}

// Close on overlay click
document.addEventListener('click', function (e) {
    const overlay = document.getElementById('quickViewOverlay');
    if (e.target === overlay) closeQuickView();
});

function initQuickViewTriggers() {
    document.addEventListener('click', function (e) {
        const trigger = e.target.closest('.qv-trigger');
        if (trigger) {
            e.preventDefault();
            const id = trigger.getAttribute('data-id');
            const name = trigger.getAttribute('data-name');
            const price = trigger.getAttribute('data-price');
            const img = trigger.getAttribute('data-img');
            const desc = trigger.getAttribute('data-desc');
            const catId = trigger.getAttribute('data-category');
            const rating = trigger.getAttribute('data-rating');
            const reviews = trigger.getAttribute('data-reviews');
            openQuickView(id, name, price, img, desc, catId, rating, reviews);
        }
    });
}

// === PASSWORD VISIBILITY TOGGLE ===
function initPasswordToggles() {
    document.addEventListener('click', function (e) {
        const toggleBtn = e.target.closest('.password-toggle-icon');
        if (!toggleBtn) return;

        const targetId = toggleBtn.getAttribute('data-toggle-for');
        if (!targetId) return;

        const passwordInput = document.getElementById(targetId);
        if (!passwordInput) return;

        const isPassword = passwordInput.getAttribute('type') === 'password';
        passwordInput.setAttribute('type', isPassword ? 'text' : 'password');

        // Toggle icon classes
        const icon = toggleBtn.querySelector('i') || toggleBtn;
        if (isPassword) {
            icon.classList.remove('bi-eye-slash');
            icon.classList.add('bi-eye');
        } else {
            icon.classList.remove('bi-eye');
            icon.classList.add('bi-eye-slash');
        }
    });
}

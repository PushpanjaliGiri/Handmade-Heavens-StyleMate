
"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/cart.js
// SHOPPING CART FUNCTIONALITY
// ==========================================

(function () {

    const $ = id => document.getElementById(id);

    const CART_KEY = "hh_cart";
    const WISHLIST_KEY = "hh_wishlist";

    const sizeCategories = [
        "bangles",
        "blouses",
        "tops"
    ];

    // ==========================================
    // NOTIFICATION
    // ==========================================

    function notify(message) {

        if (typeof showToast === "function") {
            showToast(message);
        } else {
            alert(message);
        }

    }

    // ==========================================
    // HTML ESCAPING
    // ==========================================

    function escapeHTML(value) {

        return String(value ?? "")
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#39;");

    }

    // ==========================================
    // GET CART PRODUCTS
    // ==========================================

    function getCartItems() {

        const storedItems = getStoredItems(CART_KEY);

        if (!Array.isArray(storedItems)) {
            return [];
        }

        return storedItems.map(item => {

            const product = getProductById(item.id);

            const quantity = Math.max(
                1,
                Math.floor(Number(item.quantity) || 1)
            );

            return {

                id: item.id,

                name: product?.name || item.name,

                category:
                    product?.category || item.category,

                categoryName:
                    product?.categoryName ||
                    item.categoryName ||
                    item.category,

                price:
                    Number(product?.price ?? item.price) || 0,

                oldPrice:
                    Number(
                        product?.oldPrice ??
                        item.oldPrice ??
                        item.price
                    ) || 0,

                image:
                    product?.image || item.image,

                fallbackImage:
                    product?.fallbackImage ||
                    item.fallbackImage ||
                    "images/logo.png",

                size: String(item.size || ""),

                quantity: quantity,

                stock: product?.stock || 0

            };

        });

    }

    // ==========================================
    // SAVE CART
    // ==========================================

    function saveCart(items) {

        const saved = saveStoredItems(
            CART_KEY,
            items
        );

        if (!saved) {

            notify("Unable to update your cart.");

            return false;

        }

        if (typeof updateCounters === "function") {

            updateCounters();

        }

        renderCart();

        return true;

    }

    // ==========================================
    // TOTAL PRODUCT QUANTITY
    // ==========================================

    function getTotalProductQuantity(cart, productId) {

        return cart

            .filter(item => item.id === productId)

            .reduce(
                (total, item) =>
                    total + item.quantity,
                0
            );

    }

    // ==========================================
    // CREATE CART ITEM
    // ==========================================

    function createCartItem(item, index, cart) {

        const product = getProductById(item.id);

        const productURL =
            `product.html?id=${
                encodeURIComponent(item.id)
            }`;

        const itemTotal =
            item.price * item.quantity;

        const totalProductQuantity =
            getTotalProductQuantity(cart, item.id);

        const requiresSize =
            sizeCategories.includes(item.category);

        const missingSize =
            requiresSize && !item.size;

        const validStock =
            Boolean(product) &&
            totalProductQuantity <= item.stock;

        const safeName = escapeHTML(item.name);

        return `

            <article class="cart-item"
                     data-index="${index}">

                <!-- PRODUCT -->

                <div class="cart-item-product">

                    <a href="${productURL}"
                       class="cart-item-image">

                        <img
                            src="${escapeHTML(item.image)}"
                            alt="${safeName}"
                            loading="lazy"
                            data-fallback="${escapeHTML(
                                item.fallbackImage
                            )}">

                    </a>

                    <div class="cart-item-info">

                        <p class="cart-item-category">

                            ${escapeHTML(item.categoryName)}

                        </p>

                        <h3 class="cart-item-name">

                            <a href="${productURL}">

                                ${safeName}

                            </a>

                        </h3>

                        ${item.size ? `

                            <p class="cart-item-size">

                                Size: ${escapeHTML(item.size)}

                            </p>

                        ` : ""}

                        ${missingSize ? `

                            <p class="cart-item-stock out-of-stock">

                                Please select a size.

                            </p>

                            <a href="${productURL}"
                               class="cart-item-size">

                                Select Size

                            </a>

                        ` : ""}

                        <p class="cart-item-stock ${
                            validStock ? "" : "out-of-stock"
                        }">

                            ${
                                validStock
                                    ? "In Stock"
                                    : "Stock unavailable"
                            }

                        </p>

                        <button
                            type="button"
                            class="remove-cart-item"
                            data-action="remove"
                            data-index="${index}">

                            <i class="fa-solid fa-trash"></i>

                            Remove

                        </button>

                        <br>

                        <button
                            type="button"
                            class="move-to-wishlist"
                            data-action="wishlist"
                            data-index="${index}"
                            ${product ? "" : "disabled"}>

                            <i class="fa-regular fa-heart"></i>

                            Move to Wishlist

                        </button>

                    </div>

                </div>

                <!-- UNIT PRICE -->

                <div class="cart-item-price">

                    <span class="cart-item-current-price">

                        ${formatPrice(item.price)}

                    </span>

                    ${item.oldPrice > item.price ? `

                        <span class="cart-item-old-price">

                            ${formatPrice(item.oldPrice)}

                        </span>

                    ` : ""}

                </div>

                <!-- QUANTITY -->

                <div class="cart-item-quantity">

                    <div class="cart-quantity-control">

                        <button
                            type="button"
                            data-action="decrease"
                            data-index="${index}"
                            aria-label="Decrease quantity"
                            ${item.quantity <= 1
                                ? "disabled"
                                : ""}>

                            −

                        </button>

                        <span class="cart-quantity-value"
                              aria-label="Quantity">

                            ${item.quantity}

                        </span>

                        <button
                            type="button"
                            data-action="increase"
                            data-index="${index}"
                            aria-label="Increase quantity"
                            ${totalProductQuantity >= item.stock
                                ? "disabled"
                                : ""}>

                            +

                        </button>

                    </div>

                </div>

                <!-- ITEM TOTAL -->

                <div class="cart-item-total">

                    ${formatPrice(itemTotal)}

                </div>

            </article>

        `;

    }

    // ==========================================
    // RENDER CART PAGE
    // ==========================================

    function renderCart() {

        const cart = getCartItems();

        const container = $("cartItems");

        const emptyCart = $("emptyCart");

        const cartContent = $("cartContent");

        container.innerHTML = "";

        // EMPTY CART

        if (cart.length === 0) {

            emptyCart.hidden = false;

            cartContent.hidden = true;

            updateCartCounter(cart);

            renderRecommendations(cart);

            return;

        }

        // CART CONTAINS PRODUCTS

        emptyCart.hidden = true;

        cartContent.hidden = false;

        const totalQuantity = cart.reduce(

            (total, item) =>
                total + item.quantity,

            0

        );

        $("cartItemCount").textContent =

            `${totalQuantity} ${
                totalQuantity === 1
                    ? "item"
                    : "items"
            } in your cart`;

        container.innerHTML = cart

            .map((item, index) =>
                createCartItem(item, index, cart)
            )

            .join("");

        initializeImageFallbacks();

        updateOrderSummary(cart);

        updateCartCounter(cart);

        renderRecommendations(cart);

    }

    // ==========================================
    // IMAGE FALLBACK
    // ==========================================

    function initializeImageFallbacks() {

        document.querySelectorAll(

            "#cartItems img"

        ).forEach(image => {

            const handleError = function () {

                handleProductImageError(

                    image,

                    image.dataset.fallback

                );

            };

            image.onerror = handleError;

            if (image.complete && image.naturalWidth === 0) {

                handleError();

            }

        });

    }

    // ==========================================
    // INCREASE QUANTITY
    // ==========================================

    function increaseQuantity(index) {

        const cart = getCartItems();

        const item = cart[index];

        if (!item) return;

        const totalQuantity =
            getTotalProductQuantity(cart, item.id);

        if (totalQuantity >= item.stock) {

            notify(
                "Maximum available stock reached."
            );

            return;

        }

        item.quantity += 1;

        saveCart(cart);

    }

    // ==========================================
    // DECREASE QUANTITY
    // ==========================================

    function decreaseQuantity(index) {

        const cart = getCartItems();

        const item = cart[index];

        if (!item) return;

        if (item.quantity <= 1) {

            return;

        }

        item.quantity -= 1;

        saveCart(cart);

    }

    // ==========================================
    // REMOVE INDIVIDUAL PRODUCT
    // ==========================================

    function removeCartItem(index) {

        const cart = getCartItems();

        if (!cart[index]) return;

        cart.splice(index, 1);

        if (saveCart(cart)) {

            notify("Product removed from your cart.");

        }

    }

    // ==========================================
    // MOVE PRODUCT TO WISHLIST
    // ==========================================

    function moveToWishlist(index) {

        const cart = getCartItems();

        const item = cart[index];

        if (!item) return;

        const product = getProductById(item.id);

        if (!product) {

            notify("Product is unavailable.");

            return;

        }

        const wishlist =
            getStoredItems(WISHLIST_KEY);

        const alreadySaved = wishlist.some(

            savedProduct =>
                savedProduct.id === product.id

        );

        if (!alreadySaved) {

            wishlist.push(product);

            if (!saveStoredItems(

                WISHLIST_KEY,

                wishlist

            )) {

                notify("Unable to save product.");

                return;

            }

        }

        cart.splice(index, 1);

        if (saveCart(cart)) {

            notify("Product moved to your wishlist.");

        }

    }

    // ==========================================
    // CLEAR CART
    // ==========================================

    function clearCart() {

        const cart = getCartItems();

        if (cart.length === 0) {

            notify("Your cart is already empty.");

            return;

        }

        const confirmed = confirm(

            "Are you sure you want to remove all " +

            "products from your shopping cart?"

        );

        if (!confirmed) return;

        if (saveCart([])) {

            notify("Shopping cart cleared.");

        }

    }

    // ==========================================
    // ORDER SUMMARY CALCULATIONS
    // ==========================================

    function updateOrderSummary(cart) {

        let originalPrice = 0;

        let subtotal = 0;

        cart.forEach(item => {

            originalPrice +=

                Math.max(
                    item.oldPrice,
                    item.price
                ) * item.quantity;

            subtotal +=

                item.price * item.quantity;

        });

        const discount = Math.max(

            0,

            originalPrice - subtotal

        );

        // Shipping calculated at checkout.

        const total = subtotal;

        $("cartOriginalPrice").textContent =

            formatPrice(originalPrice);

        $("cartDiscount").textContent =

            `- ${formatPrice(discount)}`;

        $("cartSubtotal").textContent =

            formatPrice(subtotal);

        $("cartShipping").textContent =

            "Calculated at checkout";

        $("cartTotal").textContent =

            formatPrice(total);

        $("cartSavings").textContent =

            formatPrice(discount);

        $("cartSavingsBox").hidden =

            discount <= 0;

        $("checkoutButton").disabled =

            cart.length === 0;

    }

    // ==========================================
    // UPDATE CART COUNTER
    // ==========================================

    function updateCartCounter(cart) {

        const totalQuantity = cart.reduce(

            (total, item) =>
                total + item.quantity,

            0

        );

        if (typeof updateCounters === "function") {

            updateCounters();

        }

        const cartCount = $("cartCount");

        if (cartCount) {

            cartCount.textContent = totalQuantity;

        }

    }

    // ==========================================
    // CHECKOUT VALIDATION
    // ==========================================

    function proceedToCheckout() {

        const cart = getCartItems();

        if (cart.length === 0) {

            notify("Your shopping cart is empty.");

            return;

        }

        for (const item of cart) {

            const product = getProductById(item.id);

            if (!product || product.stock <= 0) {

                notify(

                    `${item.name} is currently unavailable.`

                );

                return;

            }

            const totalQuantity =
                getTotalProductQuantity(cart, item.id);

            if (totalQuantity > product.stock) {

                notify(

                    `Please reduce the quantity of ${item.name}.`

                );

                return;

            }

            if (

                sizeCategories.includes(item.category) &&

                !item.size

            ) {

                notify(

                    `Please select a size for ${item.name}.`

                );

                return;

            }

        }

        window.location.href = "checkout.html";

    }

    // ==========================================
    // RECOMMENDED PRODUCTS
    // ==========================================

    function renderRecommendations(cart) {

        const section = $("cartRecommendationsSection");

        const container = $("cartRecommendations");

        const cartProductIds = new Set(

            cart.map(item => item.id)

        );

        const cartCategories = new Set(

            cart.map(item => item.category)

        );

        const availableProducts = getAllProducts()

            .filter(product =>

                !cartProductIds.has(product.id) &&

                product.stock > 0

            );

        const related = availableProducts.filter(

            product =>
                cartCategories.has(product.category)

        );

        const featured = availableProducts.filter(

            product => product.featured

        );

        const recommendations = [

            ...new Map(

                [...related, ...featured, ...availableProducts]

                    .map(product => [

                        product.id,

                        product

                    ])

            ).values()

        ].slice(0, 4);

        if (recommendations.length === 0) {

            section.hidden = true;

            return;

        }

        container.innerHTML = recommendations

            .map(createProductCard)

            .join("");

        section.hidden = false;

        // Refresh cart after adding a recommendation.

        container.querySelectorAll(

            ".add-to-cart"

        ).forEach(button => {

            const card = button.closest(".product-card");

            const productId = card
                ?.querySelector(".wishlist-button")
                ?.dataset.productId;

            if (!productId) return;

            button.removeAttribute("onclick");

            button.addEventListener("click", function () {

                const product = getProductById(productId);

                if (!product) return;

                if (sizeCategories.includes(product.category)) {

                    window.location.href =

                        `product.html?id=${
                            encodeURIComponent(productId)
                        }`;

                    return;

                }

                addToCart(productId);

                renderCart();

            });

        });

    }

    // ==========================================
    // CART BUTTON EVENTS
    // ==========================================

    function initializeCartEvents() {

        $("cartItems").addEventListener(

            "click",

            function (event) {

                const button = event.target.closest(

                    "button[data-action]"

                );

                if (!button || button.disabled) return;

                const action = button.dataset.action;

                const index = Number(

                    button.dataset.index

                );

                if (!Number.isInteger(index)) return;

                switch (action) {

                    case "increase":

                        increaseQuantity(index);

                        break;

                    case "decrease":

                        decreaseQuantity(index);

                        break;

                    case "remove":

                        removeCartItem(index);

                        break;

                    case "wishlist":

                        moveToWishlist(index);

                        break;

                }

            }

        );

        $("clearCartButton").addEventListener(

            "click",

            clearCart

        );

        $("checkoutButton").addEventListener(

            "click",

            proceedToCheckout

        );

        // Synchronize changes across browser tabs.

        window.addEventListener(

            "storage",

            function (event) {

                if (

                    event.key === CART_KEY ||

                    event.key === WISHLIST_KEY ||

                    event.key === null

                ) {

                    renderCart();

                }

            }

        );

        // Refresh when returning to the cart page.

        window.addEventListener(

            "pageshow",

            function (event) {

                if (event.persisted) {

                    renderCart();

                }

            }

        );

    }

    // ==========================================
    // INITIALIZE SHOPPING CART
    // ==========================================

    function initializeCartPage() {

        if (!$("cartItems")) return;

        if (

            typeof getStoredItems !== "function" ||

            typeof saveStoredItems !== "function" ||

            typeof getProductById !== "function" ||

            typeof getAllProducts !== "function" ||

            typeof formatPrice !== "function" ||

            typeof createProductCard !== "function"

        ) {

            console.error(

                "Required cart dependencies are missing."

            );

            notify("Unable to initialize shopping cart.");

            return;

        }

        initializeCartEvents();

        renderCart();

        console.log(

            "Handmade Heavens: Shopping Cart initialized."

        );

    }

    // ==========================================
    // START SHOPPING CART
    // ==========================================

    document.addEventListener(

        "DOMContentLoaded",

        initializeCartPage

    );

})();


"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/wishlist.js
// ==========================================

(function () {

    const $ = id => document.getElementById(id);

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
    // GET SAVED PRODUCTS
    // ==========================================

    function getWishlistProducts() {

        const savedItems = getStoredItems("hh_wishlist");

        return savedItems

            .map(item => getProductById(item.id))

            .filter(Boolean);

    }

    // ==========================================
    // RENDER WISHLIST
    // ==========================================

    function renderWishlist() {

        const wishlist = getWishlistProducts();

        const container = $("wishlistProducts");

        const emptyWishlist = $("emptyWishlist");

        const toolbar = $("wishlistToolbar");

        const bottom = $("wishlistBottom");

        const count = wishlist.length;

        container.innerHTML = "";

        // Empty wishlist

        if (count === 0) {

            emptyWishlist.hidden = false;

            toolbar.hidden = true;

            bottom.hidden = true;

            updateWishlistCounter();

            return;

        }

        // Wishlist contains products

        emptyWishlist.hidden = true;

        toolbar.hidden = false;

        bottom.hidden = false;

        $("wishlistItemCount").textContent =

            `${count} saved ${count === 1
                ? "product"
                : "products"}`;

        container.innerHTML = wishlist

            .map(createProductCard)

            .join("");

        initializeProductButtons();

        updateWishlistCounter();

    }

    // ==========================================
    // UPDATE WISHLIST COUNTER
    // ==========================================

    function updateWishlistCounter() {

        if (typeof updateCounters === "function") {

            updateCounters();

        }

        const counter = $("wishlistCount");

        if (counter) {

            counter.textContent =
                getStoredItems("hh_wishlist").length;

        }

    }

    // ==========================================
    // PRODUCT BUTTONS
    // ==========================================

    function initializeProductButtons() {

        const cards = document.querySelectorAll(
            "#wishlistProducts .product-card"
        );

        cards.forEach(card => {

            const heartButton = card.querySelector(
                ".wishlist-button"
            );

            if (!heartButton) return;

            const productId =
                heartButton.dataset.productId;

            // Replace existing heart click action

            heartButton.removeAttribute("onclick");

            heartButton.addEventListener(
                "click",
                function () {

                    removeFromWishlist(productId);

                }
            );

            // Remove button

            const actions = card.querySelector(
                ".product-actions"
            );

            if (actions) {

                const removeButton =
                    document.createElement("button");

                removeButton.type = "button";

                removeButton.className =
                    "wishlist-remove-button";

                removeButton.innerHTML =

                    `<i class="fa-solid fa-trash"></i>
                     Remove`;

                removeButton.addEventListener(
                    "click",
                    function () {

                        removeFromWishlist(productId);

                    }
                );

                actions.appendChild(removeButton);

            }

            // Add to Cart button

            const cartButton = card.querySelector(
                ".add-to-cart"
            );

            if (cartButton) {

                cartButton.removeAttribute("onclick");

                cartButton.addEventListener(
                    "click",
                    function () {

                        addWishlistProductToCart(
                            productId
                        );

                    }
                );

            }

        });

    }

    // ==========================================
    // REMOVE PRODUCT FROM WISHLIST
    // ==========================================

    function removeFromWishlist(productId) {

        const wishlist = getStoredItems(
            "hh_wishlist"
        );

        const updatedWishlist = wishlist.filter(

            item => item.id !== productId

        );

        if (!saveStoredItems(
            "hh_wishlist",
            updatedWishlist
        )) {

            notify("Unable to update wishlist.");

            return;

        }

        renderWishlist();

        notify("Product removed from your wishlist.");

    }

    // ==========================================
    // ADD WISHLIST PRODUCT TO CART
    // ==========================================

    function addWishlistProductToCart(productId) {

        const product = getProductById(productId);

        if (!product) {

            notify("Product not found.");

            return;

        }

        if (product.stock <= 0) {

            notify("This product is out of stock.");

            return;

        }

        // Products that require size selection

        const sizeCategories = [

            "bangles",

            "blouses",

            "tops"

        ];

        if (sizeCategories.includes(product.category)) {

            window.location.href =

                `product.html?id=${
                    encodeURIComponent(productId)
                }`;

            return;

        }

        // Reuse existing cart functionality

        addToCart(productId);

        updateWishlistCounter();

    }

    // ==========================================
    // CLEAR ENTIRE WISHLIST
    // ==========================================

    function clearWishlist() {

        const wishlist = getStoredItems(
            "hh_wishlist"
        );

        if (wishlist.length === 0) {

            notify("Your wishlist is already empty.");

            return;

        }

        const confirmed = confirm(

            "Are you sure you want to remove all " +
            "products from your wishlist?"

        );

        if (!confirmed) return;

        if (!saveStoredItems("hh_wishlist", [])) {

            notify("Unable to clear your wishlist.");

            return;

        }

        renderWishlist();

        notify("Your wishlist has been cleared.");

    }

    // ==========================================
    // INITIALIZE WISHLIST PAGE
    // ==========================================

    function initializeWishlistPage() {

        if (!$("wishlistProducts")) return;

        if (

            typeof getStoredItems !== "function" ||

            typeof saveStoredItems !== "function" ||

            typeof getProductById !== "function" ||

            typeof createProductCard !== "function"

        ) {

            console.error(
                "Required wishlist functions are missing."
            );

            notify("Unable to load your wishlist.");

            return;

        }

        renderWishlist();

        $("clearWishlistButton").addEventListener(

            "click",

            clearWishlist

        );

        // Synchronize changes from another browser tab

        window.addEventListener(
            "storage",
            function (event) {

                if (

                    event.key === "hh_wishlist" ||

                    event.key === "hh_cart" ||

                    event.key === null

                ) {

                    renderWishlist();

                }

            }
        );

        console.log(

            "Handmade Heavens: Wishlist initialized."

        );

    }

    // ==========================================
    // START WISHLIST PAGE
    // ==========================================

    document.addEventListener(

        "DOMContentLoaded",

        initializeWishlistPage

    );

})();

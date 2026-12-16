(function () {
    "use strict";

    const api = window.HandmadeAPI;

    let busy = false;

    function notify(message) {

        if (typeof showToast === "function") {
            showToast(message);
        } else {
            alert(message);
        }
    }

    async function checkLogin() {

        try {

            await api.auth.me();

            return true;

        } catch (error) {

            if (error.status === 401) {

                window.location.href = "/login.html";

                return false;
            }

            throw error;
        }
    }

    // =====================================
    // UPDATE SHOPPING COUNTERS
    // =====================================

    async function refreshCounters() {

        try {

            const [cart, wishlist] = await Promise.all([
                api.cart.get(),
                api.wishlist.count()
            ]);

            document.querySelectorAll(
                ".cart-count, #cartCount, [data-cart-count]"
            ).forEach(element => {
                element.textContent =
                    cart.totalQuantity || 0;
            });

            document.querySelectorAll(
                ".wishlist-count, #wishlistCount, [data-wishlist-count]"
            ).forEach(element => {
                element.textContent =
                    wishlist.totalItems || 0;
            });

        } catch (error) {

            if (error.status === 401) {

                document.querySelectorAll(
                    ".cart-count, #cartCount, .wishlist-count, #wishlistCount"
                ).forEach(element => {
                    element.textContent = "0";
                });

            } else {

                console.error(error);
            }
        }
    }

    // =====================================
    // REAL ADD TO CART
    // =====================================

    async function addToCartLive(
        productCode,
        quantity = 1,
        selectedSize = null,
        selectedColor = null
    ) {

        if (busy) return null;

        busy = true;

        try {

            if (!await checkLogin()) return null;

            const code = typeof productCode === "object"
                ? productCode.id || productCode.productCode
                : productCode;

            quantity = Number(quantity);

            if (!Number.isInteger(quantity) || quantity < 1) {
                throw new Error("Invalid quantity");
            }

            const variants =
                await api.products.getVariants(code);

            let available = variants.filter(
                item => item.availableQuantity >= quantity
            );

            if (selectedSize) {

                available = available.filter(
                    item => item.size === selectedSize
                );
            }

            if (selectedColor) {

                available = available.filter(
                    item => item.color === selectedColor
                );
            }

            if (!available.length) {

                throw new Error(
                    "Selected product is out of stock"
                );
            }

            if (available.length > 1) {

                window.location.href =
                    "/product.html?id=" +
                    encodeURIComponent(code);

                return null;
            }

            if (!selectedSize &&
                available[0].size !== "STANDARD") {

                window.location.href =
                    "/product.html?id=" +
                    encodeURIComponent(code);

                return null;
            }

            const result = await api.cart.add(
                available[0].variantId,
                quantity
            );

            notify("Product added to cart");

            await refreshCounters();

            window.dispatchEvent(
                new CustomEvent("handmade:cart-updated", {
                    detail: result
                })
            );

            return result;

        } catch (error) {

            notify(error.message);

            return null;

        } finally {

            busy = false;
        }
    }

    // =====================================
    // REAL WISHLIST
    // =====================================

    async function toggleWishlistLive(productCode) {

        if (busy) return null;

        busy = true;

        try {

            if (!await checkLogin()) return null;

            const code = typeof productCode === "object"
                ? productCode.id || productCode.productCode
                : productCode;

            const status =
                await api.wishlist.check(code);

            if (status.inWishlist) {

                await api.wishlist.remove(code);

                notify("Removed from wishlist");

            } else {

                await api.wishlist.add(code);

                notify("Added to wishlist");
            }

            await refreshCounters();

            window.dispatchEvent(
                new CustomEvent("handmade:wishlist-updated")
            );

            return !status.inWishlist;

        } catch (error) {

            notify(error.message);

            return null;

        } finally {

            busy = false;
        }
    }

    // =====================================
    // PUBLIC SHOPPING FUNCTIONS
    // =====================================

    window.HandmadeShopping = Object.freeze({

        addToCart: addToCartLive,

        toggleWishlist: toggleWishlistLive,

        refreshCounters,

        getCart: () => api.cart.get(),

        updateCart: async (id, quantity) => {

            const result = await api.cart.update(
                id,
                quantity
            );

            await refreshCounters();

            return result;
        },

        removeCartItem: async id => {

            const result = await api.cart.remove(id);

            await refreshCounters();

            return result;
        },

        clearCart: async () => {

            const result = await api.cart.clear();

            await refreshCounters();

            return result;
        },

        getWishlist: () => api.wishlist.getAll()

    });

    // Replace shared shopping functions

    window.addToCart = addToCartLive;

    window.toggleWishlist = toggleWishlistLive;

    window.updateCounters = refreshCounters;

    document.addEventListener(
        "DOMContentLoaded",
        refreshCounters
    );

    console.log("LIVE SHOPPING INTEGRATION READY");

})();
(function () {
    "use strict";

    let variants = [];

    async function load(productCode) {

        const result =
            await HandmadeAPI.products.getVariants(
                productCode
            );

        if (!Array.isArray(result)) {
            throw new Error("Invalid variant response");
        }

        variants = result;

        return variants;
    }

    function getAvailable() {

        return variants.filter(
            variant => variant.availableQuantity > 0
        );
    }

    function getSizes() {

        return [...new Set(
            getAvailable().map(variant => variant.size)
        )];
    }

    function getColors(size) {

        return [...new Set(
            getAvailable()
                .filter(variant => variant.size === size)
                .map(variant => variant.color)
        )];
    }

    function find(size, color) {

        return variants.find(variant =>
            variant.size === size &&
            (!color || variant.color === color)
        ) || null;
    }

    async function addToCart(variantId, quantity = 1) {

        const user = await HandmadeSession.requireLogin();

        if (!user) {
            return null;
        }

        if (!Number.isInteger(quantity) || quantity < 1) {
            throw new Error("Invalid product quantity");
        }

        const variant = variants.find(
            item => item.variantId === Number(variantId)
        );

        if (!variant) {
            throw new Error("Select a valid product variant");
        }

        if (variant.availableQuantity < quantity) {
            throw new Error("Insufficient product stock");
        }

        // Backend performs authoritative stock validation.

        const result = await HandmadeAPI.cart.add(
            variant.variantId,
            quantity
        );

        window.dispatchEvent(
            new CustomEvent("handmade:cart-updated", {
                detail: result
            })
        );

        return result;
    }

    window.HandmadeVariants = Object.freeze({
        load,
        getAvailable,
        getSizes,
        getColors,
        find,
        addToCart
    });

    console.log("Live inventory manager ready");

})();
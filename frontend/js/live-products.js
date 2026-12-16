(function () {
    "use strict";

    window.loadLiveProducts = async function () {

        try {

            const records =
                await HandmadeAPI.products.getAll();

            if (!Array.isArray(records)) {
                throw new Error("Invalid catalogue response");
            }

            const catalogue = records.map(product => ({

                ...product,

                id: product.id || product.productCode,

                price: Number(product.price),

                oldPrice: Number(
                    product.oldPrice ?? product.price
                ),

                image: product.image ||
                    product.fallbackImage ||
                    "images/logo.png",

                discount: Number(product.discount || 0)

            }));

            if (typeof products === "undefined" ||
                !Array.isArray(products)) {

                throw new Error(
                    "Existing product catalogue not found"
                );
            }

            // Update existing catalogue without changing its reference

            products.splice(
                0,
                products.length,
                ...catalogue
            );

            // Refresh homepage

            if (typeof renderFeaturedProducts === "function") {
                renderFeaturedProducts();
            }

            // Refresh shop page

            if (typeof renderShopProducts === "function") {
                renderShopProducts();
            }

            window.dispatchEvent(
                new CustomEvent("handmade:products-loaded", {
                    detail: {
                        count: catalogue.length
                    }
                })
            );

            console.log(
                "LIVE MYSQL PRODUCTS LOADED:",
                catalogue.length
            );

            return catalogue;

        } catch (error) {

            console.error(
                "Live catalogue loading failed:",
                error.message
            );

            throw error;
        }
    };

    document.addEventListener(
        "DOMContentLoaded",
        function () {

            if (typeof products !== "undefined") {

                window.loadLiveProducts().catch(error => {

                    const notice = document.createElement("div");

                    notice.textContent =
                        "Live catalogue unavailable. Displaying preview products.";

                    notice.style.cssText =
                        "padding:12px;text-align:center;background:#fff3cd;color:#664d03;";

                    document.body.prepend(notice);
                });
            }
        }
    );

})();

"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/product.js
// PRODUCT DETAILS FUNCTIONALITY
// ==========================================

(function () {

    let currentProduct = null;
    let selectedSize = "";
    let quantity = 1;

    const $ = id => document.getElementById(id);

    // ==========================================
    // PRODUCT SIZE OPTIONS
    // ==========================================

    const sizeOptions = {

        bangles: [
            "2-2",
            "2-4",
            "2-6",
            "2-8",
            "2-10"
        ],

        blouses: [
            "XS", "S", "M", "L", "XL", "XXL"
        ],

        tops: [
            "XS", "S", "M", "L", "XL", "XXL"
        ]

    };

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
    // INITIALIZE PRODUCT PAGE
    // ==========================================

    function initializeProductPage() {

        const params = new URLSearchParams(
            window.location.search
        );

        const productId = params.get("id");

        if (
            !productId ||
            typeof getProductById !== "function"
        ) {

            displayProductNotFound();

            return;

        }

        currentProduct = getProductById(productId);

        if (!currentProduct) {

            displayProductNotFound();

            return;

        }

        renderProductDetails();
        renderSizeOptions();
        initializeQuantity();
        initializeWishlist();
        initializeProductActions();
        initializeProductTabs();
        initializeImageZoom();
        renderRelatedProducts();

        console.log(
            "Product loaded:",
            currentProduct.name
        );

    }

    // ==========================================
    // PRODUCT NOT FOUND
    // ==========================================

    function displayProductNotFound() {

        $("productNotFound").hidden = false;

        $("productDetails").hidden = true;

        $("additionalInformation").hidden = true;

        $("relatedProductsSection").hidden = true;

        document.title =
            "Product Not Found | Handmade Heavens";

    }

    // ==========================================
    // DISPLAY PRODUCT DETAILS
    // ==========================================

    function renderProductDetails() {

        const product = currentProduct;

        document.title =
            `${product.name} | Handmade Heavens StyleMate`;

        $("productNotFound").hidden = true;

        $("productDetails").hidden = false;

        $("additionalInformation").hidden = false;

        // Breadcrumb

        $("breadcrumbCategory").textContent =
            product.categoryName;

        $("breadcrumbCategory").href =
            `category.html?type=${product.category}`;

        $("breadcrumbProduct").textContent =
            product.name;

        // Product information

        $("productCategory").textContent =
            product.categoryName;

        $("productName").textContent =
            product.name;

        $("productDescription").textContent =
            product.description;

        $("fullProductDescription").textContent =
            product.description;

        // Product price

        $("productPrice").textContent =
            formatPrice(product.price);

        $("productOldPrice").textContent =
            formatPrice(product.oldPrice);

        $("productDiscount").textContent =
            `${product.discount}% OFF`;

        $("productOldPrice").hidden =
            product.oldPrice <= product.price;

        $("productDiscount").hidden =
            product.discount <= 0;

        // Product image

        const mainImage = $("mainProductImage");

        mainImage.alt = product.name;

        mainImage.onerror = function () {

            handleProductImageError(
                this,
                product.fallbackImage
            );

        };

        mainImage.src = product.image;

        // Product badge

        $("productBadge").textContent =
            product.badge || "";

        $("productBadge").hidden =
            !product.badge;

        // Stock availability

        const stockStatus = $("stockStatus");

        if (product.stock > 0) {

            stockStatus.textContent =
                "● In Stock";

            stockStatus.classList.remove(
                "out-of-stock"
            );

        } else {

            stockStatus.textContent =
                "● Out of Stock";

            stockStatus.classList.add(
                "out-of-stock"
            );

        }

        $("addToCartButton").disabled =
            product.stock <= 0;

        $("buyNowButton").disabled =
            product.stock <= 0;

        renderProductThumbnails();

    }

    // ==========================================
    // PRODUCT THUMBNAILS
    // ==========================================

    function renderProductThumbnails() {

        const container = $("productThumbnails");

        container.innerHTML = "";

        const button = document.createElement(
            "button"
        );

        button.type = "button";

        button.className =
            "thumbnail-button active";

        button.setAttribute(
            "aria-label",
            "View product image"
        );

        const image = document.createElement("img");

        image.alt = currentProduct.name;

        image.onerror = function () {

            handleProductImageError(
                this,
                currentProduct.fallbackImage
            );

        };

        image.src = currentProduct.image;

        button.appendChild(image);

        button.addEventListener("click", function () {

            $("mainProductImage").src = image.src;

        });

        container.appendChild(button);

    }

    // ==========================================
    // SIZE SELECTION
    // ==========================================

    function renderSizeOptions() {

        const sizes =
            sizeOptions[currentProduct.category];

        const section = $("sizeSection");

        const container = $("sizeOptions");

        container.innerHTML = "";

        if (!sizes || sizes.length === 0) {

            section.hidden = true;

            selectedSize = "";

            return;

        }

        section.hidden = false;

        sizes.forEach(size => {

            const button =
                document.createElement("button");

            button.type = "button";

            button.className = "size-button";

            button.textContent = size;

            button.setAttribute(
                "aria-pressed",
                "false"
            );

            button.addEventListener(
                "click",
                function () {

                    selectedSize = size;

                    container
                        .querySelectorAll(".size-button")
                        .forEach(item => {

                            item.classList.remove("active");

                            item.setAttribute(
                                "aria-pressed",
                                "false"
                            );

                        });

                    button.classList.add("active");

                    button.setAttribute(
                        "aria-pressed",
                        "true"
                    );

                    $("sizeMessage").textContent = "";

                }
            );

            container.appendChild(button);

        });

    }

    // ==========================================
    // QUANTITY SELECTOR
    // ==========================================

    function initializeQuantity() {

        quantity = currentProduct.stock > 0 ? 1 : 0;

        $("productQuantity").max =
            currentProduct.stock;

        updateQuantityDisplay();

        $("decreaseQuantity").addEventListener(
            "click",
            function () {

                if (quantity > 1) {

                    quantity--;

                    updateQuantityDisplay();

                }

            }
        );

        $("increaseQuantity").addEventListener(
            "click",
            function () {

                if (quantity < currentProduct.stock) {

                    quantity++;

                    updateQuantityDisplay();

                }

            }
        );

    }

    function updateQuantityDisplay() {

        $("productQuantity").value = quantity;

        $("decreaseQuantity").disabled =
            quantity <= 1;

        $("increaseQuantity").disabled =
            quantity >= currentProduct.stock;

    }

    // ==========================================
    // VALIDATE PRODUCT SELECTION
    // ==========================================

    function validateSelection() {

        if (currentProduct.stock <= 0) {

            notify("This product is out of stock.");

            return false;

        }

        if (
            sizeOptions[currentProduct.category] &&
            !selectedSize
        ) {

            $("sizeMessage").textContent =
                "Please select your preferred size.";

            notify("Please select a size.");

            return false;

        }

        if (
            quantity < 1 ||
            quantity > currentProduct.stock
        ) {

            notify("Please select a valid quantity.");

            return false;

        }

        return true;

    }

    // ==========================================
    // ADD SELECTED PRODUCT TO CART
    // ==========================================

    function addSelectedProductToCart() {

        if (!validateSelection()) {

            return false;

        }

        const product = currentProduct;

        try {

            const cart = getStoredItems("hh_cart");

            // Calculate total quantity across sizes

            const existingQuantity = cart

                .filter(item => item.id === product.id)

                .reduce(
                    (total, item) =>
                        total + Number(item.quantity || 0),
                    0
                );

            if (
                existingQuantity + quantity >
                product.stock
            ) {

                notify(
                    "Maximum available stock reached."
                );

                return false;

            }

            // Find matching product and size

            const existing = cart.find(item =>

                item.id === product.id &&

                (item.size || "") === selectedSize

            );

            if (existing) {

                existing.quantity =
                    Number(existing.quantity) + quantity;

            } else {

                cart.push({

                    id: product.id,

                    name: product.name,

                    category: product.category,

                    categoryName: product.categoryName,

                    price: product.price,

                    oldPrice: product.oldPrice,

                    image: product.image,

                    fallbackImage: product.fallbackImage,

                    size: selectedSize,

                    quantity: quantity

                });

            }

            if (!saveStoredItems("hh_cart", cart)) {

                notify("Unable to save your cart.");

                return false;

            }

            if (typeof updateCounters === "function") {

                updateCounters();

            }

            notify(
                "Product added to your cart!"
            );

            return true;

        } catch (error) {

            console.error("Cart error:", error);

            notify("Unable to add product to cart.");

            return false;

        }

    }

    // ==========================================
    // WISHLIST
    // ==========================================

    function initializeWishlist() {

        const button = $("detailWishlistButton");

        button.dataset.productId =
            currentProduct.id;

        const wishlist = getStoredItems(
            "hh_wishlist"
        );

        const isWishlisted = wishlist.some(

            item => item.id === currentProduct.id

        );

        updateWishlistButtons(
            currentProduct.id,
            isWishlisted
        );

        button.addEventListener("click", function () {

            toggleWishlist(currentProduct.id);

        });

    }

    // ==========================================
    // PRODUCT ACTION BUTTONS
    // ==========================================

    function initializeProductActions() {

        // Add to cart

        $("addToCartButton").addEventListener(
            "click",
            addSelectedProductToCart
        );

        // Buy now

        $("buyNowButton").addEventListener(
            "click",
            function () {

                if (addSelectedProductToCart()) {

                    window.location.href =
                        "cart.html";

                }

            }
        );

        // Virtual Try-On

        const tryOnButton = $("tryOnButton");

        tryOnButton.hidden = !currentProduct.tryOn;

        tryOnButton.href =
            `virtual-tryon.html?id=${
                encodeURIComponent(currentProduct.id)
            }&category=${
                encodeURIComponent(currentProduct.category)
            }`;

        // Customization

        const customizeButton = $("customizeButton");

        customizeButton.hidden =
            !currentProduct.customizable;

        customizeButton.href =
            `customize.html?id=${
                encodeURIComponent(currentProduct.id)
            }`;

        // WhatsApp enquiry

        $("whatsappEnquiryButton").addEventListener(
            "click",
            function () {

                const message =

                    "Hello Handmade Heavens StyleMate!\n\n" +

                    "I would like to enquire about:\n\n" +

                    `Product: ${currentProduct.name}\n` +

                    `Price: ${formatPrice(currentProduct.price)}\n` +

                    `Product ID: ${currentProduct.id}\n` +

                    `Size: ${selectedSize || "Not selected"}\n` +

                    `Quantity: ${quantity}\n\n` +

                    "Please provide more information.";

                if (
                    typeof window.openWhatsApp ===
                    "function"
                ) {

                    window.openWhatsApp(message);

                } else {

                    notify(
                        "WhatsApp enquiry is not configured yet."
                    );

                }

            }
        );

    }

    // ==========================================
    // PRODUCT INFORMATION TABS
    // ==========================================

    function initializeProductTabs() {

        const tabs =
            document.querySelectorAll(".product-tab");

        const panels =
            document.querySelectorAll(
                ".product-tab-panel"
            );

        tabs.forEach(tab => {

            tab.addEventListener("click", function () {

                const selectedPanel =
                    tab.dataset.tab;

                tabs.forEach(item => {

                    item.classList.remove("active");

                    item.setAttribute(
                        "aria-pressed",
                        "false"
                    );

                });

                panels.forEach(panel => {

                    panel.hidden = true;

                });

                tab.classList.add("active");

                tab.setAttribute(
                    "aria-pressed",
                    "true"
                );

                const panel = $(selectedPanel);

                if (panel) {

                    panel.hidden = false;

                }

            });

        });

    }

    // ==========================================
    // PRODUCT IMAGE ZOOM
    // ==========================================

    function initializeImageZoom() {

        const modal = $("imageZoomModal");

        const zoomedImage = $("zoomedProductImage");

        $("zoomButton").addEventListener(
            "click",
            function () {

                zoomedImage.src =
                    $("mainProductImage").src;

                zoomedImage.alt =
                    currentProduct.name;

                modal.showModal();

            }
        );

        $("closeZoomModal").addEventListener(
            "click",
            function () {

                modal.close();

            }
        );

        modal.addEventListener("click", function (event) {

            if (event.target === modal) {

                modal.close();

            }

        });

    }

    // ==========================================
    // RELATED PRODUCTS
    // ==========================================

    function renderRelatedProducts() {

        const relatedProducts =
            getProductsByCategory(
                currentProduct.category
            )

            .filter(product =>
                product.id !== currentProduct.id
            )

            .slice(0, 4);

        const container = $("relatedProducts");

        if (relatedProducts.length === 0) {

            $("relatedProductsSection").hidden = true;

            return;

        }

        container.innerHTML = relatedProducts

            .map(createProductCard)

            .join("");

        $("relatedProductsSection").hidden = false;

    }

    // ==========================================
    // START PRODUCT PAGE
    // ==========================================

    document.addEventListener(
        "DOMContentLoaded",
        initializeProductPage
    );

})();


"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: products.js
// ==========================================

// CATEGORY NAMES

const categoryNames = {
    bangles: "Thread Bangles",
    earrings: "Handmade Earrings",
    necklaces: "Designer Necklaces",
    sarees: "Handmade Sarees",
    blouses: "Maggam Blouses",
    tops: "Embroidered Tops"
};

// ==========================================
// PRODUCT CATALOGUE - 36 PRODUCTS
// ==========================================

const catalogue = {

    bangles: [
        ["Royal Green Bangles", 399, 499],
        ["Bridal Maroon Bangles", 799, 999],
        ["Pearl Pink Bangles", 449, 599],
        ["Royal Blue Bangles", 499, 649],
        ["Multicolour Bangles", 599, 749],
        ["Golden Festive Bangles", 699, 899]
    ],

    earrings: [
        ["Traditional Golden Jhumkas", 399, 499],
        ["Pearl Drop Earrings", 299, 399],
        ["Royal Kundan Earrings", 599, 799],
        ["Floral Thread Earrings", 199, 299],
        ["Bridal Chandbali Earrings", 549, 699],
        ["Emerald Designer Earrings", 449, 599]
    ],

    necklaces: [
        ["Royal Kundan Necklace", 1299, 1599],
        ["Traditional Temple Necklace", 1499, 1899],
        ["Pearl Handmade Necklace", 699, 899],
        ["Emerald Bridal Necklace", 1399, 1799],
        ["Floral Thread Necklace", 499, 699],
        ["Antique Golden Necklace", 999, 1299]
    ],

    sarees: [
        ["Royal Green Embroidered Saree", 2499, 2999],
        ["Crimson Bridal Saree", 3999, 4999],
        ["Pastel Floral Saree", 1999, 2499],
        ["Golden Festive Saree", 2999, 3599],
        ["Royal Blue Designer Saree", 2799, 3299],
        ["Traditional Ivory Saree", 1499, 1999]
    ],

    blouses: [
        ["Royal Peacock Maggam Blouse", 2499, 2999],
        ["Bridal Crimson Blouse", 2999, 3599],
        ["Floral Embroidered Blouse", 1499, 1899],
        ["Golden Zari Work Blouse", 1999, 2499],
        ["Pearl Designer Blouse", 1799, 2299],
        ["Traditional Silk Blouse", 999, 1299]
    ],

    tops: [
        ["Floral Embroidered Top", 899, 1199],
        ["Ivory Handmade Kurti", 999, 1299],
        ["Royal Blue Designer Top", 1199, 1499],
        ["Pastel Pink Embroidered Top", 799, 999],
        ["Traditional Festive Top", 1499, 1899],
        ["Minimal Cotton Embroidered Top", 699, 899]
    ]

};

// ==========================================
// GENERATE PRODUCT OBJECTS
// ==========================================

const products = Object.entries(catalogue).flatMap(
    ([category, items]) => {

        return items.map((item, index) => ({

            id: `${category}-${String(index + 1).padStart(3, "0")}`,

            name: item[0],

            category: category,

            categoryName: categoryNames[category],

            price: item[1],

            oldPrice: item[2],

            image: `images/products/${category}-${index + 1}.png`,

            fallbackImage: `images/categories/${category}.png`,

            description:
                `${item[0]}, inspired by traditional Indian craftsmanship. ` +
                `Designed for special occasions and elegant everyday styling.`,

            customizable: true,

            tryOn: true,

            featured: index === 0,

            collection: index < 2 ? "festive" : "regular",

            stock: 20,

            badge: index === 0 ? "Bestseller" : "",

            discount: Math.round(
                ((item[2] - item[1]) / item[2]) * 100
            )

        }));

    }
);

// ==========================================
// PRODUCT HELPER FUNCTIONS
// ==========================================

function getAllProducts() {

    return products;

}

function getProductById(id) {

    return products.find(
        product => product.id === id
    );

}

function getProductsByCategory(category) {

    if (!category || category === "all") {
        return products;
    }

    return products.filter(
        product => product.category === category
    );

}

function formatPrice(price) {

    return new Intl.NumberFormat("en-IN", {

        style: "currency",

        currency: "INR",

        maximumFractionDigits: 0

    }).format(price);

}

// ==========================================
// SEARCH PRODUCTS
// ==========================================

function searchProducts(query) {

    const search = String(query || "")
        .trim()
        .toLowerCase();

    if (!search) {
        return products;
    }

    return products.filter(product =>

        product.name.toLowerCase().includes(search) ||

        product.categoryName.toLowerCase().includes(search) ||

        product.description.toLowerCase().includes(search)

    );

}

// ==========================================
// PRODUCT IMAGE FALLBACK
// ==========================================

function handleProductImageError(image, fallbackImage) {

    if (image.dataset.fallbackUsed !== "true") {

        image.dataset.fallbackUsed = "true";

        image.src = fallbackImage;

        return;

    }

    image.onerror = null;

    const placeholder = `
        <svg xmlns="http://www.w3.org/2000/svg"
             width="500" height="500">

            <rect width="100%" height="100%"
                  fill="#F5F1E8"/>

            <text x="50%" y="46%"
                  text-anchor="middle"
                  font-size="38"
                  fill="#49634A">HH</text>

            <text x="50%" y="56%"
                  text-anchor="middle"
                  font-size="18"
                  fill="#49634A">Handmade Heavens</text>

        </svg>
    `;

    image.src =
        "data:image/svg+xml;charset=UTF-8," +
        encodeURIComponent(placeholder);

}

// ==========================================
// ADD TO CART
// ==========================================

function addToCart(productId) {

    const product = getProductById(productId);

    if (!product) {

        showToast("Product not found.");

        return;

    }

    if (product.stock <= 0) {

        showToast("This product is out of stock.");

        return;

    }

    const cart = getStoredItems("hh_cart");

    const existing = cart.find(
        item => item.id === productId
    );

    if (existing) {

        if (existing.quantity >= product.stock) {

            showToast("Maximum available stock reached.");

            return;

        }

        existing.quantity += 1;

    } else {

        cart.push({

            id: product.id,

            name: product.name,

            category: product.category,

            price: product.price,

            oldPrice: product.oldPrice,

            image: product.image,

            fallbackImage: product.fallbackImage,

            quantity: 1

        });

    }

    if (saveStoredItems("hh_cart", cart)) {

        updateCounters();

        showToast("Product added to your cart!");

    } else {

        showToast("Unable to save cart.");

    }

}

// ==========================================
// WISHLIST FUNCTION
// ==========================================

function toggleWishlist(productId) {

    const product = getProductById(productId);

    if (!product) return;

    let wishlist = getStoredItems("hh_wishlist");

    const exists = wishlist.some(
        item => item.id === productId
    );

    if (exists) {

        wishlist = wishlist.filter(
            item => item.id !== productId
        );

    } else {

        wishlist.push(product);

    }

    if (saveStoredItems("hh_wishlist", wishlist)) {

        updateCounters();

        updateWishlistButtons(productId, !exists);

        showToast(
            exists
                ? "Removed from wishlist."
                : "Added to your wishlist!"
        );

    } else {

        showToast("Unable to save wishlist.");

    }

}

// ==========================================
// UPDATE WISHLIST BUTTONS
// ==========================================

function updateWishlistButtons(productId, isWishlisted) {

    document.querySelectorAll(".wishlist-button")
        .forEach(button => {

            if (button.dataset.productId !== productId) {
                return;
            }

            button.setAttribute(
                "aria-pressed",
                String(isWishlisted)
            );

            button.setAttribute(
                "aria-label",
                isWishlisted
                    ? "Remove from wishlist"
                    : "Add to wishlist"
            );

            const icon = button.querySelector("i");

            if (icon) {

                icon.classList.toggle(
                    "fa-solid",
                    isWishlisted
                );

                icon.classList.toggle(
                    "fa-regular",
                    !isWishlisted
                );

            }

        });

}

// ==========================================
// CREATE PRODUCT CARD
// ==========================================

function createProductCard(product) {

    const wishlist = getStoredItems("hh_wishlist");

    const isWishlisted = wishlist.some(
        item => item.id === product.id
    );

    return `

        <article class="product-card">

            <div class="product-image">

                <a href="product.html?id=${product.id}">

                    <img
                        src="${product.image}"
                        alt="${product.name}"
                        loading="lazy"
                        onerror="handleProductImageError(
                            this,
                            '${product.fallbackImage}'
                        )"
                    >

                </a>

                ${product.badge ? `

                    <span class="product-badge">
                        ${product.badge}
                    </span>

                ` : ""}

                <button
                    type="button"
                    class="wishlist-button"
                    data-product-id="${product.id}"
                    aria-label="${isWishlisted
                        ? "Remove from wishlist"
                        : "Add to wishlist"}"
                    aria-pressed="${isWishlisted}"
                    onclick="toggleWishlist('${product.id}')"
                >

                    <i class="${isWishlisted
                        ? "fa-solid"
                        : "fa-regular"} fa-heart"></i>

                </button>

            </div>

            <div class="product-info">

                <p class="product-category">

                    ${product.categoryName}

                </p>

                <h3>

                    <a href="product.html?id=${product.id}">

                        ${product.name}

                    </a>

                </h3>

                <div class="product-price">

                    <span>

                        ${formatPrice(product.price)}

                    </span>

                    <span class="old-price">

                        ${formatPrice(product.oldPrice)}

                    </span>

                </div>

                <div class="product-actions">

                    <button
                        type="button"
                        class="add-to-cart"
                        onclick="addToCart('${product.id}')"
                        ${product.stock <= 0 ? "disabled" : ""}
                    >

                        <i class="fa-solid fa-cart-shopping"></i>

                        ${product.stock > 0
                            ? "Add to Cart"
                            : "Out of Stock"}

                    </button>

                </div>

            </div>

        </article>

    `;

}

// ==========================================
// HOMEPAGE FEATURED PRODUCTS
// ==========================================

function renderFeaturedProducts() {

    const container = document.getElementById(
        "featuredProducts"
    );

    if (!container) return;

    const featuredProducts = products.filter(
        product => product.featured
    );

    container.innerHTML = featuredProducts
        .map(createProductCard)
        .join("");

}

// ==========================================
// INITIALIZE PRODUCT CATALOGUE
// ==========================================

document.addEventListener("DOMContentLoaded", function () {

    renderFeaturedProducts();

    console.log(
        `Handmade Heavens: ${products.length} products loaded.`
    );

});

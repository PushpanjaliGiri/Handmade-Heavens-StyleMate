
// ==========================================
// HANDMADE HEAVENS
// File: category.js
// Dynamic Category Collection
// ==========================================

"use strict";


// ==========================================
// CATEGORY INFORMATION
// ==========================================

const categoryDetails = {

    bangles: {
        title: "Thread Bangles",
        description:
            "Discover beautifully handcrafted thread bangles, designed with vibrant colours, intricate details and timeless Indian traditions.",
        image: "images/categories/bangles.png"
    },

    earrings: {
        title: "Handmade Earrings",
        description:
            "Explore elegant handmade earrings, from traditional jhumkas to contemporary designs, crafted to complement every occasion.",
        image: "images/categories/earrings.png"
    },

    necklaces: {
        title: "Designer Necklaces",
        description:
            "Celebrate your individuality with beautifully crafted necklaces inspired by Indian heritage and modern elegance.",
        image: "images/categories/necklaces.png"
    },

    sarees: {
        title: "Handmade Sarees",
        description:
            "Experience timeless elegance with exquisite sarees featuring beautiful embroidery, traditional craftsmanship and luxurious designs.",
        image: "images/categories/sarees.png"
    },

    blouses: {
        title: "Maggam Blouses",
        description:
            "Discover intricate Maggam and Aari work blouses, thoughtfully designed for weddings, celebrations and special occasions.",
        image: "images/categories/blouses.png"
    },

    tops: {
        title: "Embroidered Tops",
        description:
            "Bring effortless elegance to your wardrobe with handcrafted embroidered tops, beautiful patterns and contemporary styles.",
        image: "images/categories/tops.png"
    }

};


// ==========================================
// CATEGORY STATE
// ==========================================

let selectedCategory = "";

let categoryProductList = [];


// ==========================================
// INITIALIZE CATEGORY PAGE
// ==========================================

function initializeCategoryPage() {

    const params = new URLSearchParams(
        window.location.search
    );

    const requestedCategory = (
        params.get("type") || ""
    ).toLowerCase().trim();

    // Validate selected category

    if (!Object.hasOwn(
        categoryDetails,
        requestedCategory
    )) {

        window.location.replace(
            "category.html?type=bangles"
        );

        return;

    }

    selectedCategory = requestedCategory;

    categoryProductList = getProductsByCategory(
        selectedCategory
    );

    updateCategoryInformation();

    highlightSelectedCategory();

    initializeCategoryFilters();

    renderCategoryProducts();

    initializeWishlistRefresh();

    console.log(
        "Selected category:",
        selectedCategory
    );

    console.log(
        "Products loaded:",
        categoryProductList.length
    );

}


// ==========================================
// UPDATE CATEGORY INFORMATION
// ==========================================

function updateCategoryInformation() {

    const details = categoryDetails[
        selectedCategory
    ];

    document.title =
        `${details.title} | Handmade Heavens`;

    const categoryTitle = document.getElementById(
        "categoryTitle"
    );

    const categoryDescription = document.getElementById(
        "categoryDescription"
    );

    const categoryImage = document.getElementById(
        "categoryImage"
    );

    const breadcrumbCategory = document.getElementById(
        "breadcrumbCategory"
    );

    const collectionTitle = document.getElementById(
        "collectionTitle"
    );

    const customizeButton = document.getElementById(
        "customizeCategoryButton"
    );


    if (categoryTitle) {

        categoryTitle.textContent = details.title;

    }


    if (categoryDescription) {

        categoryDescription.textContent =
            details.description;

    }


    if (categoryImage) {

        categoryImage.src = details.image;

        categoryImage.alt = details.title;

        categoryImage.hidden = false;

    }


    if (breadcrumbCategory) {

        breadcrumbCategory.textContent =
            details.title;

    }


    if (collectionTitle) {

        collectionTitle.textContent =
            `${details.title} Collection`;

    }


    if (customizeButton) {

        customizeButton.href =
            `customize.html?type=${selectedCategory}`;

    }

}


// ==========================================
// HIGHLIGHT ACTIVE CATEGORY
// ==========================================

function highlightSelectedCategory() {

    const categoryLinks = document.querySelectorAll(
        ".category-navigation [data-category]"
    );

    categoryLinks.forEach(link => {

        const isActive =
            link.dataset.category === selectedCategory;

        link.classList.toggle(
            "active",
            isActive
        );

        if (isActive) {

            link.setAttribute(
                "aria-current",
                "page"
            );

        } else {

            link.removeAttribute(
                "aria-current"
            );

        }

    });

}


// ==========================================
// INITIALIZE SEARCH AND SORTING
// ==========================================

function initializeCategoryFilters() {

    const searchInput = document.getElementById(
        "categorySearch"
    );

    const sortSelect = document.getElementById(
        "sortProducts"
    );

    const clearFilters = document.getElementById(
        "clearFilters"
    );


    if (searchInput) {

        searchInput.addEventListener(
            "input",
            renderCategoryProducts
        );

    }


    if (sortSelect) {

        sortSelect.addEventListener(
            "change",
            renderCategoryProducts
        );

    }


    if (clearFilters) {

        clearFilters.addEventListener(
            "click",
            resetCategoryFilters
        );

    }

}


// ==========================================
// CALCULATE PRODUCT DISCOUNT
// ==========================================

function calculateDiscount(product) {

    if (
        !product.oldPrice ||
        product.oldPrice <= product.price
    ) {

        return 0;

    }

    return Math.round(

        (
            (product.oldPrice - product.price) /
            product.oldPrice
        ) * 100

    );

}


// ==========================================
// FILTER AND SORT PRODUCTS
// ==========================================

function getFilteredCategoryProducts() {

    const searchInput = document.getElementById(
        "categorySearch"
    );

    const sortSelect = document.getElementById(
        "sortProducts"
    );

    const searchText = searchInput
        ? searchInput.value.toLowerCase().trim()
        : "";

    const sortValue = sortSelect
        ? sortSelect.value
        : "default";


    let filteredProducts = [
        ...categoryProductList
    ];


    // Search products

    if (searchText) {

        filteredProducts = filteredProducts.filter(
            product => {

                const searchableText = [

                    product.name,

                    product.categoryName,

                    product.description

                ].join(" ").toLowerCase();

                return searchableText.includes(
                    searchText
                );

            }
        );

    }


    // Sort products

    switch (sortValue) {

        case "price-low":

            filteredProducts.sort(
                (a, b) => a.price - b.price
            );

            break;


        case "price-high":

            filteredProducts.sort(
                (a, b) => b.price - a.price
            );

            break;


        case "name-az":

            filteredProducts.sort(
                (a, b) =>
                    a.name.localeCompare(b.name)
            );

            break;


        case "discount":

            filteredProducts.sort(
                (a, b) =>
                    calculateDiscount(b) -
                    calculateDiscount(a)
            );

            break;


        default:

            break;

    }


    return filteredProducts;

}


// ==========================================
// DISPLAY CATEGORY PRODUCTS
// ==========================================

function renderCategoryProducts() {

    const container = document.getElementById(
        "categoryProducts"
    );

    const productCount = document.getElementById(
        "productCount"
    );

    const emptyProducts = document.getElementById(
        "emptyProducts"
    );


    if (!container) return;


    const filteredProducts =
        getFilteredCategoryProducts();


    // Update product count

    if (productCount) {

        productCount.textContent =
            `Showing ${filteredProducts.length} of ` +
            `${categoryProductList.length} products`;

    }


    // Handle empty search results

    if (filteredProducts.length === 0) {

        container.innerHTML = "";

        if (emptyProducts) {

            emptyProducts.hidden = false;

        }

        return;

    }


    if (emptyProducts) {

        emptyProducts.hidden = true;

    }


    // Reuse product cards from products.js

    container.innerHTML = filteredProducts

        .map(product => createProductCard(product))

        .join("");

}


// ==========================================
// RESET FILTERS
// ==========================================

function resetCategoryFilters() {

    const searchInput = document.getElementById(
        "categorySearch"
    );

    const sortSelect = document.getElementById(
        "sortProducts"
    );


    if (searchInput) {

        searchInput.value = "";

    }


    if (sortSelect) {

        sortSelect.value = "default";

    }


    renderCategoryProducts();

}


// ==========================================
// REFRESH WISHLIST BUTTONS
// ==========================================

function initializeWishlistRefresh() {

    const container = document.getElementById(
        "categoryProducts"
    );

    if (!container) return;


    container.addEventListener(
        "click",
        function (event) {

            const wishlistButton = event.target.closest(
                ".wishlist-button"
            );

            if (!wishlistButton) return;

            // Refresh after the existing wishlist
            // function updates local storage.

            renderCategoryProducts();

        }
    );


    // Synchronize wishlist across browser tabs

    window.addEventListener(
        "storage",
        function (event) {

            if (
                event.key === "hh_wishlist" ||
                event.key === null
            ) {

                renderCategoryProducts();

            }

        }
    );

}


// ==========================================
// START CATEGORY PAGE
// ==========================================

document.addEventListener(
    "DOMContentLoaded",
    initializeCategoryPage
);


// ==========================================
// HANDMADE HEAVENS
// File: shop.js
// All Products Page Functionality
// ==========================================

"use strict";


// ==========================================
// SHOP STATE
// ==========================================

const PRODUCTS_PER_PAGE = 12;

let currentShopPage = 1;

let appliedMinPrice = 0;

let appliedMaxPrice = 5000;


// ==========================================
// INITIALIZE SHOP PAGE
// ==========================================

function initializeShopPage() {

    initializeShopURL();

    initializeShopEvents();

    renderShopProducts();

    console.log(
        "Handmade Heavens Shop:",
        getAllProducts().length,
        "products loaded."
    );

}


// ==========================================
// READ URL PARAMETERS
// ==========================================

function initializeShopURL() {

    const params = new URLSearchParams(
        window.location.search
    );

    const search = params.get("search");

    const category = params.get("category");

    const collection = params.get("collection");


    if (search) {

        document.getElementById(
            "shopSearch"
        ).value = search;

    }


    document.querySelectorAll(
        'input[name="category"]'
    ).forEach(input => {

        input.checked = input.value === category;

    });


    document.querySelectorAll(
        'input[name="collection"]'
    ).forEach(input => {

        input.checked = input.value === collection;

    });

}


// ==========================================
// GET SELECTED FILTERS
// ==========================================

function getSelectedShopValues(name) {

    return Array.from(

        document.querySelectorAll(
            `input[name="${name}"]:checked`
        )

    ).map(input => input.value);

}


// ==========================================
// CALCULATE DISCOUNT
// ==========================================

function getShopDiscount(product) {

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
// FILTER PRODUCTS
// ==========================================

function getFilteredShopProducts() {

    let filteredProducts = [
        ...getAllProducts()
    ];


    const searchText = document.getElementById(
        "shopSearch"
    ).value.toLowerCase().trim();


    const selectedCategories =
        getSelectedShopValues("category");


    const selectedCollections =
        getSelectedShopValues("collection");


    const bestsellerOnly = document.getElementById(
        "bestsellerFilter"
    ).checked;


    const selectedDiscount = Number(

        document.querySelector(
            'input[name="discount"]:checked'
        )?.value || 0

    );


    const sortValue = document.getElementById(
        "sortProducts"
    ).value;


    // Search filter

    if (searchText) {

        filteredProducts = filteredProducts.filter(
            product => {

                const text = [

                    product.name,

                    product.categoryName,

                    product.description

                ].join(" ").toLowerCase();

                return text.includes(searchText);

            }
        );

    }


    // Category filter

    if (selectedCategories.length > 0) {

        filteredProducts = filteredProducts.filter(
            product => selectedCategories.includes(
                product.category
            )
        );

    }


    // Price filter

    filteredProducts = filteredProducts.filter(
        product =>

            product.price >= appliedMinPrice &&

            product.price <= appliedMaxPrice
    );


    // Collection filter

    if (selectedCollections.length > 0) {

        filteredProducts = filteredProducts.filter(
            product => selectedCollections.includes(
                product.collection
            )
        );

    }


    // Bestseller filter

    if (bestsellerOnly) {

        filteredProducts = filteredProducts.filter(
            product => product.featured
        );

    }


    // Discount filter

    if (selectedDiscount > 0) {

        filteredProducts = filteredProducts.filter(
            product =>

                getShopDiscount(product) >=
                selectedDiscount
        );

    }


    // Sorting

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
                    getShopDiscount(b) -
                    getShopDiscount(a)
            );

            break;


        case "bestsellers":

            filteredProducts.sort(
                (a, b) =>
                    Number(b.featured) -
                    Number(a.featured)
            );

            break;


        default:

            break;

    }


    return filteredProducts;

}


// ==========================================
// RENDER SHOP PRODUCTS
// ==========================================

function renderShopProducts() {

    const container = document.getElementById(
        "shopProducts"
    );

    const productCount = document.getElementById(
        "productCount"
    );

    const emptyProducts = document.getElementById(
        "emptyProducts"
    );


    const filteredProducts =
        getFilteredShopProducts();


    const totalProducts = filteredProducts.length;


    const totalPages = Math.ceil(
        totalProducts / PRODUCTS_PER_PAGE
    );


    currentShopPage = Math.max(

        1,

        Math.min(
            currentShopPage,
            totalPages || 1
        )

    );


    renderActiveShopFilters();

    highlightShopCategory();


    // No products found

    if (totalProducts === 0) {

        container.innerHTML = "";

        productCount.textContent =
            "Showing 0 products";

        emptyProducts.hidden = false;

        renderShopPagination(0);

        return;

    }


    emptyProducts.hidden = true;


    // Pagination calculation

    const startIndex =

        (currentShopPage - 1) *
        PRODUCTS_PER_PAGE;


    const endIndex =

        startIndex + PRODUCTS_PER_PAGE;


    const visibleProducts = filteredProducts.slice(
        startIndex,
        endIndex
    );


    // Display product count

    productCount.textContent =

        `Showing ${startIndex + 1}–` +

        `${Math.min(endIndex, totalProducts)} ` +

        `of ${totalProducts} products`;


    // Generate product cards

    container.innerHTML = visibleProducts

        .map(product => createProductCard(product))

        .join("");


    renderShopPagination(totalPages);

}


// ==========================================
// RENDER PAGINATION
// ==========================================

function renderShopPagination(totalPages) {

    const pagination = document.getElementById(
        "shopPagination"
    );

    pagination.replaceChildren();


    if (totalPages <= 1) return;


    function createPageButton(
        label,
        page,
        disabled = false,
        active = false
    ) {

        const button = document.createElement(
            "button"
        );

        button.type = "button";

        button.textContent = label;

        button.disabled = disabled;


        if (active) {

            button.classList.add("active");

            button.setAttribute(
                "aria-current",
                "page"
            );

        }


        button.addEventListener(
            "click",
            () => changeShopPage(page)
        );


        pagination.appendChild(button);

    }


    // Previous button

    createPageButton(

        "‹ Previous",

        currentShopPage - 1,

        currentShopPage === 1

    );


    // Page numbers

    for (let page = 1; page <= totalPages; page++) {

        createPageButton(

            String(page),

            page,

            false,

            page === currentShopPage

        );

    }


    // Next button

    createPageButton(

        "Next ›",

        currentShopPage + 1,

        currentShopPage === totalPages

    );

}


// ==========================================
// CHANGE PRODUCT PAGE
// ==========================================

function changeShopPage(page) {

    currentShopPage = page;

    renderShopProducts();


    document.querySelector(
        ".shop-main .collection-toolbar"
    ).scrollIntoView({

        behavior: "smooth",

        block: "start"

    });

}


// ==========================================
// APPLY PRICE FILTER
// ==========================================

function applyShopPriceFilter() {

    const minInput = document.getElementById(
        "minPrice"
    );

    const maxInput = document.getElementById(
        "maxPrice"
    );

    const error = document.getElementById(
        "priceFilterError"
    );


    const min = Number(minInput.value);

    const max = Number(maxInput.value);


    if (

        minInput.value.trim() === "" ||

        maxInput.value.trim() === "" ||

        !Number.isFinite(min) ||

        !Number.isFinite(max) ||

        min < 0 ||

        max > 5000 ||

        max < min

    ) {

        error.hidden = false;

        return;

    }


    error.hidden = true;

    appliedMinPrice = min;

    appliedMaxPrice = max;

    refreshShopFilters();

}


// ==========================================
// REFRESH FILTERED PRODUCTS
// ==========================================

function refreshShopFilters() {

    currentShopPage = 1;

    renderShopProducts();

}


// ==========================================
// RESET ALL FILTERS
// ==========================================

function resetShopFilters() {

    document.querySelectorAll(

        '#shopSidebar input[type="checkbox"]'

    ).forEach(input => {

        input.checked = false;

    });


    document.querySelector(

        'input[name="discount"][value="0"]'

    ).checked = true;


    document.getElementById(
        "shopSearch"
    ).value = "";


    document.getElementById(
        "sortProducts"
    ).value = "default";


    document.getElementById(
        "minPrice"
    ).value = 0;


    document.getElementById(
        "maxPrice"
    ).value = 5000;


    document.getElementById(
        "priceFilterError"
    ).hidden = true;


    appliedMinPrice = 0;

    appliedMaxPrice = 5000;


    window.history.replaceState(

        null,

        "",

        window.location.pathname

    );


    refreshShopFilters();

}


// ==========================================
// HIGHLIGHT CATEGORY BUTTON
// ==========================================

function highlightShopCategory() {

    const selectedCategories =
        getSelectedShopValues("category");


    document.querySelectorAll(
        "[data-shop-category]"
    ).forEach(link => {

        const category =
            link.dataset.shopCategory;


        const active =

            category === "all"

                ? selectedCategories.length === 0

                : selectedCategories.includes(
                    category
                );


        link.classList.toggle(
            "active",
            active
        );


        if (active) {

            link.setAttribute(
                "aria-current",
                "true"
            );

        } else {

            link.removeAttribute(
                "aria-current"
            );

        }

    });

}


// ==========================================
// CREATE ACTIVE FILTER CHIP
// ==========================================

function createShopFilterChip(label, onRemove) {

    const chip = document.createElement(
        "span"
    );

    chip.className = "filter-chip";


    const text = document.createElement(
        "span"
    );

    text.textContent = label;


    const button = document.createElement(
        "button"
    );

    button.type = "button";

    button.textContent = "×";

    button.setAttribute(
        "aria-label",
        `Remove ${label} filter`
    );


    button.addEventListener(
        "click",
        onRemove
    );


    chip.append(text, button);


    document.getElementById(
        "activeFilters"
    ).appendChild(chip);

}


// ==========================================
// DISPLAY ACTIVE FILTERS
// ==========================================

function renderActiveShopFilters() {

    const container = document.getElementById(
        "activeFilters"
    );

    container.replaceChildren();


    // Selected categories

    document.querySelectorAll(

        'input[name="category"]:checked'

    ).forEach(input => {

        createShopFilterChip(

            categoryNames[input.value],

            () => {

                input.checked = false;

                refreshShopFilters();

            }

        );

    });


    // Selected collections

    document.querySelectorAll(

        'input[name="collection"]:checked'

    ).forEach(input => {

        createShopFilterChip(

            input.value === "festive"

                ? "Festive Collection"

                : "Everyday Collection",

            () => {

                input.checked = false;

                refreshShopFilters();

            }

        );

    });


    // Applied price range

    if (

        appliedMinPrice !== 0 ||

        appliedMaxPrice !== 5000

    ) {

        createShopFilterChip(

            `${formatPrice(appliedMinPrice)} – ` +

            `${formatPrice(appliedMaxPrice)}`,

            () => {

                appliedMinPrice = 0;

                appliedMaxPrice = 5000;


                document.getElementById(
                    "minPrice"
                ).value = 0;


                document.getElementById(
                    "maxPrice"
                ).value = 5000;


                document.getElementById(
                    "priceFilterError"
                ).hidden = true;


                refreshShopFilters();

            }

        );

    }


    // Bestseller filter

    const bestseller = document.getElementById(
        "bestsellerFilter"
    );


    if (bestseller.checked) {

        createShopFilterChip(

            "Bestsellers",

            () => {

                bestseller.checked = false;

                refreshShopFilters();

            }

        );

    }


    // Discount filter

    const discount = document.querySelector(
        'input[name="discount"]:checked'
    );


    if (discount && Number(discount.value) > 0) {

        createShopFilterChip(

            `${discount.value}% and above`,

            () => {

                document.querySelector(

                    'input[name="discount"][value="0"]'

                ).checked = true;

                refreshShopFilters();

            }

        );

    }


    // Search filter

    const search = document.getElementById(
        "shopSearch"
    );


    if (search.value.trim()) {

        createShopFilterChip(

            `Search: ${search.value.trim()}`,

            () => {

                search.value = "";

                refreshShopFilters();

            }

        );

    }

}


// ==========================================
// INITIALIZE SHOP EVENTS
// ==========================================

function initializeShopEvents() {

    // Search

    document.getElementById(
        "shopSearch"
    ).addEventListener(

        "input",

        refreshShopFilters

    );


    // Sorting

    document.getElementById(
        "sortProducts"
    ).addEventListener(

        "change",

        refreshShopFilters

    );


    // Category, collection and discount filters

    document.querySelectorAll(

        '#shopSidebar input[type="checkbox"], ' +

        '#shopSidebar input[type="radio"]'

    ).forEach(input => {

        input.addEventListener(

            "change",

            refreshShopFilters

        );

    });


    // Price filter

    document.getElementById(
        "applyPriceFilter"
    ).addEventListener(

        "click",

        applyShopPriceFilter

    );


    // Reset filters

    document.getElementById(
        "resetFilters"
    ).addEventListener(

        "click",

        resetShopFilters

    );


    document.getElementById(
        "clearFilters"
    ).addEventListener(

        "click",

        resetShopFilters

    );


    // Quick category navigation

    document.querySelectorAll(
        "[data-shop-category]"
    ).forEach(link => {

        link.addEventListener(

            "click",

            event => {

                event.preventDefault();


                const category =
                    link.dataset.shopCategory;


                document.querySelectorAll(

                    'input[name="category"]'

                ).forEach(input => {

                    input.checked =

                        category !== "all" &&

                        input.value === category;

                });


                refreshShopFilters();

            }

        );

    });


    // Mobile filter panel

    const mobileToggle = document.getElementById(
        "mobileFilterToggle"
    );

    const sidebar = document.getElementById(
        "shopSidebar"
    );


    mobileToggle.addEventListener(

        "click",

        () => {

            const isOpen = sidebar.classList.toggle(
                "active"
            );


            mobileToggle.setAttribute(

                "aria-expanded",

                String(isOpen)

            );


            mobileToggle.innerHTML = isOpen

                ? '<i class="fa-solid fa-xmark"></i> Hide Filters'

                : '<i class="fa-solid fa-sliders"></i> Show Filters';

        }

    );


    // Refresh wishlist buttons

    document.getElementById(
        "shopProducts"
    ).addEventListener(

        "click",

        event => {

            if (

                event.target.closest(
                    ".wishlist-button"
                )

            ) {

                renderShopProducts();

            }

        }

    );


    // Synchronize wishlist across browser tabs

    window.addEventListener(

        "storage",

        event => {

            if (

                event.key === "hh_wishlist" ||

                event.key === null

            ) {

                renderShopProducts();

            }

        }

    );

}


// ==========================================
// START SHOP PAGE
// ==========================================

document.addEventListener(

    "DOMContentLoaded",

    initializeShopPage

);

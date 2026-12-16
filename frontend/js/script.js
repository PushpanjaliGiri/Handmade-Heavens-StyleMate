
// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// Main JavaScript
// ==========================================

"use strict";

document.addEventListener("DOMContentLoaded", function () {

    const menuToggle = document.getElementById("menuToggle");
    const navigation = document.getElementById("navigation");
    const searchToggle = document.getElementById("searchToggle");
    const searchPanel = document.getElementById("searchPanel");

    const dropdown = document.querySelector(".dropdown");
    const dropdownToggle = document.querySelector(".dropdown-toggle");


    // ======================================
    // MOBILE NAVIGATION
    // ======================================

    function closeMenu() {

        if (!navigation || !menuToggle) return;

        navigation.classList.remove("active");

        menuToggle.setAttribute("aria-expanded", "false");
        menuToggle.setAttribute("aria-label", "Open menu");

        menuToggle.innerHTML =
            '<i class="fa-solid fa-bars"></i>';
    }

    if (menuToggle && navigation) {

        menuToggle.addEventListener("click", function () {

            const isOpen = navigation.classList.toggle("active");

            menuToggle.setAttribute("aria-expanded", String(isOpen));

            menuToggle.setAttribute(
                "aria-label",
                isOpen ? "Close menu" : "Open menu"
            );

            menuToggle.innerHTML = isOpen
                ? '<i class="fa-solid fa-xmark"></i>'
                : '<i class="fa-solid fa-bars"></i>';

        });

    }


    // ======================================
    // SHOP DROPDOWN
    // ======================================

    function closeDropdown() {

        if (!dropdown || !dropdownToggle) return;

        dropdown.classList.remove("open");

        dropdownToggle.setAttribute("aria-expanded", "false");
    }

    if (dropdown && dropdownToggle) {

        dropdownToggle.addEventListener("click", function () {

            const isOpen = dropdown.classList.toggle("open");

            dropdownToggle.setAttribute(
                "aria-expanded",
                String(isOpen)
            );

        });

    }


    // ======================================
    // SEARCH PANEL
    // ======================================

    function closeSearch() {

        if (!searchPanel || !searchToggle) return;

        searchPanel.hidden = true;

        searchToggle.setAttribute("aria-expanded", "false");
    }

    if (searchToggle && searchPanel) {

        searchToggle.setAttribute("aria-expanded", "false");

        searchToggle.addEventListener("click", function () {

            searchPanel.hidden = !searchPanel.hidden;

            searchToggle.setAttribute(
                "aria-expanded",
                String(!searchPanel.hidden)
            );

            if (!searchPanel.hidden) {

                const searchInput =
                    searchPanel.querySelector("input");

                if (searchInput) {
                    searchInput.focus();
                }

            }

        });

    }


    // ======================================
    // CLOSE MENUS WHEN CLICKING OUTSIDE
    // ======================================

    document.addEventListener("click", function (event) {

        if (
            navigation &&
            menuToggle &&
            !navigation.contains(event.target) &&
            !menuToggle.contains(event.target)
        ) {
            closeMenu();
        }

        if (
            dropdown &&
            !dropdown.contains(event.target)
        ) {
            closeDropdown();
        }

        if (
            searchPanel &&
            searchToggle &&
            !searchPanel.contains(event.target) &&
            !searchToggle.contains(event.target)
        ) {
            closeSearch();
        }

    });


    // ======================================
    // ESCAPE KEY SUPPORT
    // ======================================

    document.addEventListener("keydown", function (event) {

        if (event.key === "Escape") {

            closeMenu();
            closeDropdown();
            closeSearch();

        }

    });


    // ======================================
    // RESET MOBILE MENU ON DESKTOP
    // ======================================

    window.addEventListener("resize", function () {

        if (window.innerWidth > 1024) {
            closeMenu();
        }

    });


    // ======================================
    // INITIALIZE COUNTERS
    // ======================================

    updateCounters();

    console.log("Handmade Heavens initialized successfully.");

});


// ==========================================
// LOCAL STORAGE
// ==========================================

function getStoredItems(key) {

    try {

        const items = JSON.parse(
            localStorage.getItem(key) || "[]"
        );

        return Array.isArray(items) ? items : [];

    } catch (error) {

        console.error("Storage error:", error);

        return [];

    }

}


function saveStoredItems(key, items) {

    try {

        localStorage.setItem(key, JSON.stringify(items));

        return true;

    } catch (error) {

        console.error("Unable to save items:", error);

        return false;

    }

}


// ==========================================
// CART AND WISHLIST COUNTERS
// ==========================================

function updateCounters() {

    const cart = getStoredItems("hh_cart");
    const wishlist = getStoredItems("hh_wishlist");

    const cartCount = document.getElementById("cartCount");
    const wishlistCount = document.getElementById("wishlistCount");

    const totalQuantity = cart.reduce(function (total, item) {

        const quantity = Number(item?.quantity);

        return total + (
            Number.isFinite(quantity) && quantity > 0
                ? quantity
                : 0
        );

    }, 0);

    if (cartCount) {
        cartCount.textContent = totalQuantity;
    }

    if (wishlistCount) {
        wishlistCount.textContent = wishlist.length;
    }

}

window.addEventListener("storage", updateCounters);


// ==========================================
// TOAST NOTIFICATIONS
// ==========================================

let toastTimer;

function showToast(message) {

    let toast = document.querySelector(".toast");

    if (!toast) {

        toast = document.createElement("div");

        toast.className = "toast";

        toast.setAttribute("role", "status");

        toast.setAttribute("aria-live", "polite");

        document.body.appendChild(toast);

    }

    toast.textContent = message;

    toast.classList.add("show");

    clearTimeout(toastTimer);

    toastTimer = setTimeout(function () {

        toast.classList.remove("show");

    }, 3000);

}

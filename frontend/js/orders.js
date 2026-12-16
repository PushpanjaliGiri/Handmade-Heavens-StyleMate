
"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/orders.js
// MY ORDERS MANAGEMENT
// ==========================================

(function () {

    const $ = id => document.getElementById(id);

    const ORDERS_KEY = "hh_orders";

    let orders = [];

    let selectedOrder = null;

    // ==========================================
    // NOTIFICATIONS
    // ==========================================

    function notify(message) {

        if (typeof showToast === "function") {

            showToast(message);

        } else {

            alert(message);

        }

    }

    function showStatus(message) {

        $("ordersStatus").textContent = message;

    }

    // ==========================================
    // ESCAPE HTML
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
    // FORMAT CURRENCY
    // ==========================================

    function money(amount) {

        const value = Number(amount);

        if (!Number.isFinite(value)) {

            return "Not available";

        }

        return new Intl.NumberFormat("en-IN", {

            style: "currency",

            currency: "INR",

            maximumFractionDigits: 2

        }).format(value);

    }

    // ==========================================
    // FORMAT DATE
    // ==========================================

    function formatDate(value) {

        const date = new Date(value);

        if (Number.isNaN(date.getTime())) {

            return "Date unavailable";

        }

        return date.toLocaleString("en-IN", {

            day: "numeric",

            month: "long",

            year: "numeric",

            hour: "2-digit",

            minute: "2-digit"

        });

    }

    // ==========================================
    // LOAD STORED ORDERS
    // ==========================================

    function loadOrders() {

        try {

            const raw = localStorage.getItem(ORDERS_KEY);

            const data = raw ? JSON.parse(raw) : [];

            if (!Array.isArray(data)) {

                throw new Error("Invalid order history.");

            }

            orders = data.filter(order =>

                order &&

                typeof order.orderId === "string" &&

                Array.isArray(order.items)

            );

            return true;

        } catch (error) {

            console.error("Order loading error:", error);

            orders = [];

            showStatus(

                "Unable to load your saved order history."

            );

            return false;

        }

    }

    // ==========================================
    // ORDER STATUS CONFIGURATION
    // ==========================================

    const statusConfig = {

        pending: {

            label: "Request Prepared",

            icon: "fa-regular fa-clock",

            stage: 0

        },

        confirmed: {

            label: "Confirmed",

            icon: "fa-solid fa-circle-check",

            stage: 1

        },

        processing: {

            label: "Processing",

            icon: "fa-solid fa-gears",

            stage: 2

        },

        shipped: {

            label: "Shipped",

            icon: "fa-solid fa-truck-fast",

            stage: 3

        },

        delivered: {

            label: "Delivered",

            icon: "fa-solid fa-box-open",

            stage: 4

        },

        cancelled: {

            label: "Cancelled",

            icon: "fa-solid fa-circle-xmark",

            stage: -1

        }

    };

    // Local requests cannot provide verified seller status.
    // Future backend responses will provide actual order states.

    function getStatus(order) {

        return "pending";

    }

    function getStatusLabel(order) {

        return statusConfig[getStatus(order)].label;

    }

    // ==========================================
    // PAYMENT DETAILS
    // ==========================================

    function getPaymentMethod(order) {

        if (order.paymentMethod === "UPI") {

            return "UPI Payment";

        }

        if (order.paymentMethod === "COD") {

            return "Cash on Delivery";

        }

        return "Not specified";

    }

    function getPaymentStatus() {

        return "Not verified";

    }

    // ==========================================
    // GET ORDER TOTAL
    // ==========================================

    function getOrderTotal(order) {

        const total = Number(

            order.totals?.estimatedTotal ?? 0

        );

        return Number.isFinite(total) ? total : 0;

    }

    // ==========================================
    // UPDATE STATISTICS
    // ==========================================

    function updateStatistics() {

        const formatCount = value =>

            String(value).padStart(2, "0");

        const pending = orders.filter(order =>

            getStatus(order) === "pending"

        ).length;

        const confirmed = orders.filter(order =>

            [

                "confirmed",

                "processing",

                "shipped",

                "delivered"

            ].includes(getStatus(order))

        ).length;

        const delivered = orders.filter(order =>

            getStatus(order) === "delivered"

        ).length;

        $("totalOrders").textContent =

            formatCount(orders.length);

        $("pendingOrders").textContent =

            formatCount(pending);

        $("confirmedOrders").textContent =

            formatCount(confirmed);

        $("deliveredOrders").textContent =

            formatCount(delivered);

    }

    // ==========================================
    // SAFE PRODUCT IMAGE
    // ==========================================

    function getProductImage(item) {

        if (typeof getProductById === "function") {

            const product = getProductById(item.id);

            if (product?.image) {

                return product.image;

            }

        }

        return "images/logo.png";

    }

    // ==========================================
    // CREATE PRODUCT HTML
    // ==========================================

    function createProductHTML(item) {

        const quantity = Number(item.quantity) || 0;

        const total = Number(

            item.total ?? item.price * quantity

        );

        return `

            <div class="order-product">

                <img

                    class="order-product-image"

                    src="${escapeHTML(getProductImage(item))}"

                    alt="${escapeHTML(item.name)}">

                <div class="order-product-info">

                    <h4>

                        <a href="product.html?id=${
                            escapeHTML(
                                encodeURIComponent(item.id || "")
                            )
                        }">

                            ${escapeHTML(item.name)}

                        </a>

                    </h4>

                    <p>

                        ${escapeHTML(
                            item.categoryName ||
                            item.category ||
                            ""
                        )}

                    </p>

                    ${
                        item.size

                        ? `<p>Size: ${escapeHTML(item.size)}</p>`

                        : ""
                    }

                    <p>

                        Quantity: ${quantity}

                    </p>

                    <p>

                        Unit Price: ${money(item.price)}

                    </p>

                </div>

                <div class="order-product-price">

                    ${money(total)}

                </div>

            </div>

        `;

    }

    // ==========================================
    // PRODUCT IMAGE FALLBACK
    // ==========================================

    function initializeImageFallbacks(container) {

        container.querySelectorAll("img").forEach(image => {

            const fallback = function () {

                image.removeEventListener("error", fallback);

                image.src = "images/logo.png";

            };

            image.addEventListener("error", fallback);

            if (image.complete && image.naturalWidth === 0) {

                fallback();

            }

        });

    }

    // ==========================================
    // ORDER TRACKING INTERFACE
    // ==========================================

    function createTrackingHTML(order) {

        const status = getStatus(order);

        const stage = statusConfig[status].stage;

        const steps = [

            {

                label: "Prepared",

                icon: "fa-solid fa-file-circle-check"

            },

            {

                label: "Confirmed",

                icon: "fa-solid fa-check"

            },

            {

                label: "Processing",

                icon: "fa-solid fa-gears"

            },

            {

                label: "Shipped",

                icon: "fa-solid fa-truck"

            },

            {

                label: "Delivered",

                icon: "fa-solid fa-box"

            }

        ];

        const tracking = steps.map((step, index) => {

            let cssClass = "";

            if (index < stage) {

                cssClass = "completed";

            } else if (index === stage) {

                cssClass = "active";

            }

            return `

                <div class="tracking-step ${cssClass}">

                    <div class="tracking-circle">

                        <i class="${
                            index < stage

                            ? "fa-solid fa-check"

                            : step.icon
                        }"></i>

                    </div>

                    <span>${step.label}</span>

                </div>

            `;

        }).join("");

        return `

            <div class="order-tracking">

                <h4>Order Progress</h4>

                <div class="tracking-steps">

                    ${tracking}

                </div>

                <p class="tracking-note">

                    Your order request has been prepared.

                    Contact the seller to confirm its receipt

                    and current delivery status.

                    Live tracking is not connected yet.

                </p>

            </div>

        `;

    }

    // ==========================================
    // CREATE ORDER CARD
    // ==========================================

    function createOrderCard(order) {

        const status = getStatus(order);

        const config = statusConfig[status];

        const orderId = escapeHTML(order.orderId);

        const productsHTML = order.items

            .map(createProductHTML)

            .join("");

        return `

            <article class="order-card">

                <div class="order-card-header">

                    <div>

                        <h3>

                            Order ID: ${orderId}

                        </h3>

                        <p>

                            ${formatDate(order.createdAt)}

                        </p>

                    </div>

                    <span class="order-status ${status}">

                        <i class="${config.icon}"></i>

                        ${config.label}

                    </span>

                </div>

                <div class="order-card-body">

                    <div class="order-products">

                        ${productsHTML}

                    </div>

                    <div class="order-information-grid">

                        <div class="order-information-item">

                            <span>Payment Method</span>

                            <strong>

                                ${getPaymentMethod(order)}

                            </strong>

                        </div>

                        <div class="order-information-item">

                            <span>Payment Status</span>

                            <strong>

                                ${getPaymentStatus(order)}

                            </strong>

                        </div>

                        <div class="order-information-item">

                            <span>Delivery Charges</span>

                            <strong>

                                To be confirmed

                            </strong>

                        </div>

                        <div class="order-information-item">

                            <span>Estimated Total</span>

                            <strong class="order-total">

                                ${money(getOrderTotal(order))}

                            </strong>

                        </div>

                    </div>

                    ${createTrackingHTML(order)}

                    <div class="order-actions">

                        <button

                            type="button"

                            class="order-action-button"

                            data-action="details"

                            data-order-id="${orderId}">

                            <i class="fa-regular fa-eye"></i>

                            View Details

                        </button>

                        <button

                            type="button"

                            class="order-action-button whatsapp"

                            data-action="contact"

                            data-order-id="${orderId}">

                            <i class="fa-brands fa-whatsapp"></i>

                            Contact Seller

                        </button>

                        <button

                            type="button"

                            class="order-action-button resend"

                            data-action="resend"

                            data-order-id="${orderId}">

                            <i class="fa-regular fa-paper-plane"></i>

                            Resend Request

                        </button>

                    </div>

                </div>

            </article>

        `;

    }

    // ==========================================
    // SEARCH, FILTER AND SORT
    // ==========================================

    function getFilteredOrders() {

        const search = $("orderSearch")

            .value.trim().toLowerCase();

        const filter = $("orderStatusFilter").value;

        const sort = $("orderSort").value;

        let result = [...orders];

        if (search) {

            result = result.filter(order => {

                const matchesId = order.orderId

                    .toLowerCase()

                    .includes(search);

                const matchesProduct = order.items.some(item =>

                    String(item.name || "")

                        .toLowerCase()

                        .includes(search)

                );

                return matchesId || matchesProduct;

            });

        }

        if (filter !== "all") {

            result = result.filter(order =>

                getStatus(order) === filter

            );

        }

        switch (sort) {

            case "oldest":

                result.sort((a, b) =>

                    new Date(a.createdAt) -

                    new Date(b.createdAt)

                );

                break;

            case "price-high":

                result.sort((a, b) =>

                    getOrderTotal(b) -

                    getOrderTotal(a)

                );

                break;

            case "price-low":

                result.sort((a, b) =>

                    getOrderTotal(a) -

                    getOrderTotal(b)

                );

                break;

            default:

                result.sort((a, b) =>

                    new Date(b.createdAt) -

                    new Date(a.createdAt)

                );

        }

        return result;

    }

    // ==========================================
    // RENDER ORDERS
    // ==========================================

    function renderOrders() {

        $("ordersLoading").hidden = true;

        updateStatistics();

        const hasOrders = orders.length > 0;

        $("ordersToolbar").hidden = !hasOrders;

        $("ordersPrivacyControls").hidden = !hasOrders;

        $("ordersResultCount").hidden = !hasOrders;

        $("ordersEmpty").hidden = hasOrders;

        $("ordersNoResults").hidden = true;

        $("ordersList").innerHTML = "";

        if (!hasOrders) {

            return;

        }

        const filteredOrders = getFilteredOrders();

        $("ordersResultCount").textContent =

            `Showing ${filteredOrders.length} of ` +

            `${orders.length} order requests`;

        if (!filteredOrders.length) {

            $("ordersNoResults").hidden = false;

            return;

        }

        $("ordersList").innerHTML = filteredOrders

            .map(createOrderCard)

            .join("");

        initializeImageFallbacks($("ordersList"));

    }

    // ==========================================
    // FIND ORDER
    // ==========================================

    function findOrder(orderId) {

        return orders.find(order =>

            order.orderId === orderId

        );

    }

    // ==========================================
    // FORMAT DELIVERY ADDRESS
    // ==========================================

    function formatAddress(address = {}) {

        return [

            address.houseNumber,

            address.street,

            address.landmark,

            address.city,

            address.district,

            address.state,

            address.pincode,

            address.country

        ].filter(Boolean).join(", ");

    }

    // ==========================================
    // ORDER DETAILS POPUP
    // ==========================================

    function openOrderDetails(order) {

        if (!order) return;

        selectedOrder = order;

        const customer = order.customer || {};

        const address = order.deliveryAddress || {};

        const totals = order.totals || {};

        $("orderDetailsContent").innerHTML = `

            <section class="order-detail-section">

                <h3>Order Information</h3>

                <p>

                    <strong>Order ID:</strong>

                    ${escapeHTML(order.orderId)}

                </p>

                <p>

                    <strong>Order Date:</strong>

                    ${formatDate(order.createdAt)}

                </p>

                <p>

                    <strong>Status:</strong>

                    ${getStatusLabel(order)}

                </p>

                <p>

                    Seller confirmation is pending or unverified.

                </p>

            </section>

            <section class="order-detail-section">

                <h3>Customer Information</h3>

                <p>

                    <strong>Name:</strong>

                    ${escapeHTML(customer.name || "Not provided")}

                </p>

                <p>

                    <strong>Mobile:</strong>

                    ${escapeHTML(customer.phone || "Not provided")}

                </p>

                <p>

                    <strong>Alternate Mobile:</strong>

                    ${escapeHTML(
                        customer.alternatePhone || "Not provided"
                    )}

                </p>

                <p>

                    <strong>Email:</strong>

                    ${escapeHTML(customer.email || "Not provided")}

                </p>

            </section>

            <section class="order-detail-section">

                <h3>Delivery Address</h3>

                <p>

                    ${escapeHTML(formatAddress(address))}

                </p>

                <p>

                    <strong>Address Type:</strong>

                    ${escapeHTML(address.addressType || "Home")}

                </p>

            </section>

            <section class="order-detail-section">

                <h3>Ordered Products</h3>

                ${order.items.map(createProductHTML).join("")}

            </section>

            <section class="order-detail-section">

                <h3>Price Details</h3>

                <div class="order-detail-row">

                    <span>Original Price</span>

                    <strong>

                        ${money(totals.originalPrice)}

                    </strong>

                </div>

                <div class="order-detail-row">

                    <span>Product Discount</span>

                    <strong>

                        - ${money(totals.discount)}

                    </strong>

                </div>

                <div class="order-detail-row">

                    <span>Subtotal</span>

                    <strong>

                        ${money(totals.subtotal)}

                    </strong>

                </div>

                <div class="order-detail-row">

                    <span>Delivery Charges</span>

                    <strong>To be confirmed</strong>

                </div>

                <div class="order-detail-row">

                    <span>Estimated Total</span>

                    <strong>

                        ${money(getOrderTotal(order))}

                    </strong>

                </div>

            </section>

            <section class="order-detail-section">

                <h3>Payment Information</h3>

                <p>

                    <strong>Payment Method:</strong>

                    ${getPaymentMethod(order)}

                </p>

                <p>

                    <strong>Payment Status:</strong>

                    ${getPaymentStatus(order)}

                </p>

            </section>

            <section class="order-detail-section">

                <h3>Additional Instructions</h3>

                <p>

                    ${escapeHTML(
                        order.notes ||
                        "No additional instructions."
                    )}

                </p>

            </section>

            ${createTrackingHTML(order)}

        `;

        initializeImageFallbacks(

            $("orderDetailsContent")

        );

        $("orderDetailsDialog").showModal();

    }

    // ==========================================
    // CLOSE ORDER DETAILS
    // ==========================================

    function closeOrderDetails() {

        $("orderDetailsDialog").close();

        selectedOrder = null;

    }

    // ==========================================
    // OPEN WHATSAPP
    // ==========================================

    function openWhatsAppMessage(message) {

        if (typeof window.openWhatsApp === "function") {

            window.openWhatsApp(message);

            return;

        }

        const url =

            "https://wa.me/917981946018?text=" +

            encodeURIComponent(message);

        window.location.href = url;

    }

    // ==========================================
    // CONTACT SELLER
    // ==========================================

    function contactSeller(order) {

        if (!order) return;

        const message = [

            "Hello Handmade Heavens StyleMate!",

            "",

            "I would like to enquire about my order request.",

            "",

            `Order ID: ${order.orderId}`,

            `Order Date: ${formatDate(order.createdAt)}`,

            `Estimated Amount: ${money(getOrderTotal(order))}`,

            "",

            "Please confirm whether you received my request",

            "and provide the current order status, delivery",

            "charges and expected delivery date.",

            "",

            "Thank you!"

        ].join("\n");

        openWhatsAppMessage(message);

    }

    // ==========================================
    // RESEND ORDER REQUEST
    // ==========================================

    function resendOrder(order) {

        if (!order) return;

        const confirmed = window.confirm(

            "Resend this existing order request through WhatsApp? " +

            "This will use the same order ID and include your " +

            "contact details and delivery address."

        );

        if (!confirmed) return;

        const customer = order.customer || {};

        const address = order.deliveryAddress || {};

        const totals = order.totals || {};

        const productDetails = order.items.map(

            (item, index) => [

                `*${index + 1}. ${item.name}*`,

                `Product ID: ${item.id}`,

                `Size: ${item.size || "Not applicable"}`,

                `Quantity: ${item.quantity}`,

                `Unit Price: ${money(item.price)}`,

                `Total: ${money(
                    item.total ?? item.price * item.quantity
                )}`

            ].join("\n")

        ).join("\n\n");

        const message = [

            "🌸 *HANDMADE HEAVENS - STYLEMATE* 🌸",

            "",

            "*RESENDING EXISTING ORDER REQUEST*",

            "",

            `Order ID: ${order.orderId}`,

            `Original Request Date: ${formatDate(order.createdAt)}`,

            "",

            "Please do not create a duplicate order if",

            "this request has already been received.",

            "",

            "*ORDERED PRODUCTS*",

            "",

            productDetails,

            "",

            "*ORDER SUMMARY*",

            "",

            `Original Price: ${money(totals.originalPrice)}`,

            `Discount: ${money(totals.discount)}`,

            `Subtotal: ${money(totals.subtotal)}`,

            "Delivery Charges: To be confirmed",

            `Estimated Total: ${money(getOrderTotal(order))}`,

            "",

            "*CUSTOMER DETAILS*",

            "",

            `Name: ${customer.name || "Not provided"}`,

            `Mobile: ${customer.phone || "Not provided"}`,

            `Alternate Mobile: ${
                customer.alternatePhone || "Not provided"
            }`,

            `Email: ${customer.email || "Not provided"}`,

            "",

            "*DELIVERY ADDRESS*",

            "",

            formatAddress(address),

            `Address Type: ${address.addressType || "Home"}`,

            "",

            `Payment Preference: ${getPaymentMethod(order)}`,

            "Payment Status: Not verified",

            "",

            "*ADDITIONAL INSTRUCTIONS*",

            "",

            order.notes || "None",

            "",

            "Please confirm availability, payment details",

            "and delivery information.",

            "",

            "Thank you!"

        ].join("\n");

        openWhatsAppMessage(message);

    }

    // ==========================================
    // CLEAR SEARCH FILTERS
    // ==========================================

    function clearFilters() {

        $("orderSearch").value = "";

        $("orderStatusFilter").value = "all";

        $("orderSort").value = "newest";

        renderOrders();

    }

    // ==========================================
    // CLEAR LOCAL ORDER HISTORY
    // ==========================================

    function clearLocalHistory() {

        const confirmed = window.confirm(

            "Are you sure you want to remove all locally saved " +

            "order requests from this browser?\n\n" +

            "This cannot be undone. It does not cancel any " +

            "order requests already sent through WhatsApp."

        );

        if (!confirmed) return;

        try {

            localStorage.removeItem(ORDERS_KEY);

            orders = [];

            selectedOrder = null;

            $("orderDetailsContent").innerHTML = "";

            if ($("orderDetailsDialog").open) {

                $("orderDetailsDialog").close();

            }

            showStatus("");

            clearFilters();

            notify("Local order history cleared.");

        } catch (error) {

            showStatus("Unable to clear order history.");

        }

    }

    // ==========================================
    // ORDER BUTTON EVENTS
    // ==========================================

    function initializeOrderActions() {

        $("ordersList").addEventListener(

            "click",

            function (event) {

                const button = event.target.closest(

                    "[data-action][data-order-id]"

                );

                if (!button) return;

                const order = findOrder(

                    button.dataset.orderId

                );

                if (!order) {

                    notify("Order request not found.");

                    return;

                }

                switch (button.dataset.action) {

                    case "details":

                        openOrderDetails(order);

                        break;

                    case "contact":

                        contactSeller(order);

                        break;

                    case "resend":

                        resendOrder(order);

                        break;

                }

            }

        );

    }

    // ==========================================
    // INITIALIZE ALL EVENTS
    // ==========================================

    function initializeEvents() {

        $("orderSearch").addEventListener(

            "input",

            renderOrders

        );

        $("orderStatusFilter").addEventListener(

            "change",

            renderOrders

        );

        $("orderSort").addEventListener(

            "change",

            renderOrders

        );

        $("clearOrderFilters").addEventListener(

            "click",

            clearFilters

        );

        $("clearOrderHistory").addEventListener(

            "click",

            clearLocalHistory

        );

        $("closeOrderDetails").addEventListener(

            "click",

            closeOrderDetails

        );

        $("closeOrderDetailsBottom").addEventListener(

            "click",

            closeOrderDetails

        );

        $("orderDetailsDialog").addEventListener(

            "close",

            function () {

                selectedOrder = null;

            }

        );

        $("contactOrderSeller").addEventListener(

            "click",

            function () {

                contactSeller(selectedOrder);

            }

        );

        $("resendOrderRequest").addEventListener(

            "click",

            function () {

                resendOrder(selectedOrder);

            }

        );

        initializeOrderActions();

        // Synchronize changes from other browser tabs.

        window.addEventListener(

            "storage",

            function (event) {

                if (

                    event.key === ORDERS_KEY ||

                    event.key === null

                ) {

                    if ($("orderDetailsDialog").open) {

                        closeOrderDetails();

                    }

                    $("orderDetailsContent").innerHTML = "";

                    refreshOrders();

                }

            }

        );

        window.addEventListener(

            "pageshow",

            function (event) {

                if (event.persisted) {

                    refreshOrders();

                }

            }

        );

    }

    // ==========================================
    // REFRESH ORDERS
    // ==========================================

    function refreshOrders() {

        showStatus("");

        if (loadOrders()) {

            renderOrders();

        } else {

            $("ordersLoading").hidden = true;

            $("ordersEmpty").hidden = true;

            $("ordersNoResults").hidden = true;

            $("ordersToolbar").hidden = true;

            $("ordersResultCount").hidden = true;

            $("ordersPrivacyControls").hidden = true;

            $("ordersList").innerHTML = "";

            updateStatistics();

        }

    }

    // ==========================================
    // INITIALIZE MY ORDERS
    // ==========================================

    function initializeOrdersPage() {

        if (!$("ordersList")) return;

        initializeEvents();

        refreshOrders();

        if (typeof updateCounters === "function") {

            updateCounters();

        }

        console.log(

            "Handmade Heavens: My Orders initialized successfully."

        );

    }

    document.addEventListener(

        "DOMContentLoaded",

        initializeOrdersPage

    );

})();

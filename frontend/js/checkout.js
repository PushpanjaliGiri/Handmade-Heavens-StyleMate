
"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/checkout.js
// CHECKOUT AND ORDER MANAGEMENT
// ==========================================

(function () {

    const $ = id => document.getElementById(id);

    const CART_KEY = "hh_cart";

    const ORDERS_KEY = "hh_orders";

    const SIZE_CATEGORIES = [
        "bangles",
        "blouses",
        "tops"
    ];

    let lastOrder = null;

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

        $("checkoutStatus").textContent = message;

    }

    // ==========================================
    // HTML ESCAPING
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
    // GET SHOPPING CART
    // ==========================================

    function getCheckoutItems() {

        const storedCart = getStoredItems(CART_KEY);

        if (!Array.isArray(storedCart)) {

            return [];

        }

        return storedCart.map(item => {

            const product = getProductById(item.id);

            return {

                id: item.id,

                name: product?.name || item.name,

                category:
                    product?.category || item.category,

                categoryName:
                    product?.categoryName ||
                    item.categoryName ||
                    item.category,

                image:
                    product?.image || item.image,

                fallbackImage:
                    product?.fallbackImage ||
                    item.fallbackImage ||
                    "images/logo.png",

                price:
                    Number(product?.price ?? item.price),

                oldPrice:
                    Number(
                        product?.oldPrice ??
                        item.oldPrice ??
                        item.price
                    ),

                size: String(item.size || ""),

                quantity: Number(item.quantity),

                stock: Number(product?.stock || 0),

                available: Boolean(product)

            };

        });

    }

    // ==========================================
    // CALCULATE ORDER TOTALS
    // ==========================================

    function calculateTotals(items) {

        let originalPrice = 0;

        let subtotal = 0;

        let totalQuantity = 0;

        items.forEach(item => {

            const quantity = Number.isInteger(item.quantity)
                && item.quantity > 0
                ? item.quantity
                : 0;

            const price = Number.isFinite(item.price)
                && item.price >= 0
                ? item.price
                : 0;

            const oldPrice = Number.isFinite(item.oldPrice)
                ? Math.max(item.oldPrice, price)
                : price;

            originalPrice += oldPrice * quantity;

            subtotal += price * quantity;

            totalQuantity += quantity;

        });

        const discount = Math.max(

            0,

            originalPrice - subtotal

        );

        return {

            originalPrice,

            subtotal,

            discount,

            totalQuantity,

            deliveryCharges: null,

            estimatedTotal: subtotal

        };

    }

    // ==========================================
    // CREATE CHECKOUT PRODUCT
    // ==========================================

    function createCheckoutProduct(item) {

        const lineTotal =

            item.price * item.quantity;

        return `

            <article class="checkout-product">

                <img
                    src="${escapeHTML(item.image)}"
                    alt="${escapeHTML(item.name)}"
                    data-fallback="${escapeHTML(
                        item.fallbackImage
                    )}">

                <div class="checkout-product-info">

                    <div class="checkout-product-name">

                        ${escapeHTML(item.name)}

                    </div>

                    <p>

                        ${escapeHTML(item.categoryName)}

                    </p>

                    ${
                        item.size

                        ? `<p>
                               Size: ${escapeHTML(item.size)}
                           </p>`

                        : ""
                    }

                    <p>

                        Quantity: ${escapeHTML(item.quantity)}

                    </p>

                    <p>

                        ${formatPrice(item.price)} each

                    </p>

                </div>

                <div class="checkout-product-price">

                    ${formatPrice(lineTotal)}

                </div>

            </article>

        `;

    }

    // ==========================================
    // PRODUCT IMAGE FALLBACK
    // ==========================================

    function initializeImageFallbacks() {

        document.querySelectorAll(

            "#checkoutItems img"

        ).forEach(image => {

            image.onerror = function () {

                handleProductImageError(

                    image,

                    image.dataset.fallback

                );

            };

            if (

                image.complete &&

                image.naturalWidth === 0

            ) {

                image.onerror();

            }

        });

    }

    // ==========================================
    // UPDATE PRICE SUMMARY
    // ==========================================

    function updateOrderSummary(items) {

        const totals = calculateTotals(items);

        $("checkoutItemCount").textContent =

            `${totals.totalQuantity} ${
                totals.totalQuantity === 1
                    ? "item"
                    : "items"
            } in your order`;

        $("checkoutOriginalPrice").textContent =

            formatPrice(totals.originalPrice);

        $("checkoutDiscount").textContent =

            `- ${formatPrice(totals.discount)}`;

        $("checkoutSubtotal").textContent =

            formatPrice(totals.subtotal);

        $("checkoutDelivery").textContent =

            "To be confirmed";

        $("checkoutTotal").textContent =

            formatPrice(totals.estimatedTotal);

        $("checkoutSavings").textContent =

            formatPrice(totals.discount);

        $("checkoutSavingsBox").hidden =

            totals.discount <= 0;

    }

    // ==========================================
    // VALIDATE CART PRODUCTS
    // ==========================================

    function validateCart(items) {

        if (!items.length) {

            return "Your shopping cart is empty.";

        }

        const productQuantities = new Map();

        for (const item of items) {

            if (!item.available || item.stock <= 0) {

                return `${item.name} is currently unavailable.`;

            }

            if (

                !Number.isInteger(item.quantity) ||

                item.quantity < 1

            ) {

                return `Invalid quantity for ${item.name}.`;

            }

            if (

                !Number.isFinite(item.price) ||

                item.price < 0

            ) {

                return `Invalid price for ${item.name}.`;

            }

            if (

                SIZE_CATEGORIES.includes(item.category) &&

                !item.size

            ) {

                return `Please select a size for ${item.name}.`;

            }

            const quantity =

                productQuantities.get(item.id) || 0;

            productQuantities.set(

                item.id,

                quantity + item.quantity

            );

        }

        for (const item of items) {

            const totalQuantity =

                productQuantities.get(item.id);

            if (totalQuantity > item.stock) {

                return `Please reduce the quantity of ${item.name}.`;

            }

        }

        return "";

    }

    // ==========================================
    // LOAD CHECKOUT PAGE
    // ==========================================

    function renderCheckout() {

        const items = getCheckoutItems();

        // EMPTY CART

        if (!items.length) {

            $("checkoutContent").hidden = true;

            $("checkoutEmpty").hidden = false;

            $("placeOrderButton").disabled = true;

            if (typeof updateCounters === "function") {

                updateCounters();

            }

            return;

        }

        // CART CONTAINS PRODUCTS

        $("checkoutEmpty").hidden = true;

        $("checkoutContent").hidden = false;

        $("checkoutItems").innerHTML =

            items.map(createCheckoutProduct).join("");

        initializeImageFallbacks();

        updateOrderSummary(items);

        const cartError = validateCart(items);

        if (cartError) {

            showStatus(

                cartError +

                " Please return to your shopping cart."

            );

            $("placeOrderButton").disabled = true;

        } else {

            showStatus("");

            $("placeOrderButton").disabled = false;

        }

        if (typeof updateCounters === "function") {

            updateCounters();

        }

    }

    // ==========================================
    // PHONE NUMBER VALIDATION
    // ==========================================

    function isValidPhone(phone) {

        return /^[6-9][0-9]{9}$/.test(phone);

    }

    // ==========================================
    // PIN CODE VALIDATION
    // ==========================================

    function isValidPincode(pincode) {

        return /^[1-9][0-9]{5}$/.test(pincode);

    }

    // ==========================================
    // VALIDATE CHECKOUT FORM
    // ==========================================

    function validateCheckoutForm() {

        showStatus("");

        const form = $("checkoutForm");

        if (!form.reportValidity()) {

            showStatus(

                "Please complete all required fields."

            );

            return false;

        }

        const name = $("checkoutName").value.trim();

        const phone = $("checkoutPhone").value.trim();

        const alternatePhone =

            $("alternatePhone").value.trim();

        const pincode =

            $("checkoutPincode").value.trim();

        if (name.length < 2) {

            showStatus("Please enter your full name.");

            $("checkoutName").focus();

            return false;

        }

        if (!isValidPhone(phone)) {

            showStatus(

                "Please enter a valid 10-digit mobile number."

            );

            $("checkoutPhone").focus();

            return false;

        }

        if (

            alternatePhone &&

            !isValidPhone(alternatePhone)

        ) {

            showStatus(

                "Please enter a valid alternate mobile number."

            );

            $("alternatePhone").focus();

            return false;

        }

        if (!isValidPincode(pincode)) {

            showStatus("Please enter a valid 6-digit PIN code.");

            $("checkoutPincode").focus();

            return false;

        }

        const requiredAddressFields = [

            "houseNumber",

            "streetAddress",

            "checkoutCity",

            "checkoutDistrict",

            "checkoutState"

        ];

        for (const id of requiredAddressFields) {

            if (!$(id).value.trim()) {

                showStatus(

                    "Please enter your complete delivery address."

                );

                $(id).focus();

                return false;

            }

        }

        if (!$("checkoutConsent").checked) {

            showStatus(

                "Please accept the privacy and order conditions."

            );

            return false;

        }

        return true;

    }

    // ==========================================
    // PAYMENT METHOD
    // ==========================================

    function getPaymentMethod() {

        return document.querySelector(

            'input[name="paymentMethod"]:checked'

        )?.value || "COD";

    }

    function updatePaymentInformation() {

        const payment = getPaymentMethod();

        if (payment === "UPI") {

            $("paymentInformation").textContent =

                "You have selected UPI as your preferred " +

                "payment method. Payment details will be " +

                "provided after the seller confirms your order. " +

                "No payment is collected on this website.";

        } else {

            $("paymentInformation").textContent =

                "You have selected Cash on Delivery. " +

                "COD availability will be confirmed by " +

                "the seller through WhatsApp.";

        }

    }

    // ==========================================
    // GENERATE ORDER REQUEST ID
    // ==========================================

    function generateOrderId() {

        const date = new Date();

        const year = date.getFullYear();

        const month = String(

            date.getMonth() + 1

        ).padStart(2, "0");

        const day = String(

            date.getDate()

        ).padStart(2, "0");

        const bytes = new Uint8Array(6);

        crypto.getRandomValues(bytes);

        const randomPart = Array.from(bytes)

            .map(byte =>

                byte.toString(16).padStart(2, "0")

            )

            .join("")

            .toUpperCase();

        return `HH-ORD-${year}${month}${day}-${randomPart}`;

    }

    // ==========================================
    // CREATE ORDER REQUEST OBJECT
    // ==========================================

    function createOrder(items) {

        const totals = calculateTotals(items);

        return {

            orderId: generateOrderId(),

            createdAt: new Date().toISOString(),

            status: "Request Prepared",

            paymentStatus: "Not Paid",

            sellerConfirmation: false,

            customer: {

                name:

                    $("checkoutName").value.trim(),

                phone:

                    $("checkoutPhone").value.trim(),

                email:

                    $("checkoutEmail").value.trim(),

                alternatePhone:

                    $("alternatePhone").value.trim()

            },

            deliveryAddress: {

                houseNumber:

                    $("houseNumber").value.trim(),

                street:

                    $("streetAddress").value.trim(),

                landmark:

                    $("landmark").value.trim(),

                city:

                    $("checkoutCity").value.trim(),

                district:

                    $("checkoutDistrict").value.trim(),

                state:

                    $("checkoutState").value,

                pincode:

                    $("checkoutPincode").value.trim(),

                country: "India",

                addressType:

                    document.querySelector(

                        'input[name="addressType"]:checked'

                    )?.value || "Home"

            },

            items: items.map(item => ({

                id: item.id,

                name: item.name,

                category: item.category,

                categoryName: item.categoryName,

                image: item.image,

                fallbackImage: item.fallbackImage,

                price: item.price,

                oldPrice: item.oldPrice,

                size: item.size,

                quantity: item.quantity,

                total: item.price * item.quantity

            })),

            totals: totals,

            paymentMethod: getPaymentMethod(),

            notes:

                $("orderNotes").value.trim(),

            consent:

                $("checkoutConsent").checked

        };

    }

    // ==========================================
    // GET LOCAL ORDER HISTORY
    // ==========================================

    function getStoredOrders() {

        const raw = localStorage.getItem(ORDERS_KEY);

        if (!raw) {

            return [];

        }

        const orders = JSON.parse(raw);

        if (!Array.isArray(orders)) {

            throw new Error("Invalid order storage.");

        }

        return orders;

    }

    // ==========================================
    // SAVE LOCAL ORDER REQUEST
    // ==========================================

    function saveOrder(order) {

        const orders = getStoredOrders();

        const existing = orders.some(

            item => item.orderId === order.orderId

        );

        if (!existing) {

            orders.unshift(order);

        }

        localStorage.setItem(

            ORDERS_KEY,

            JSON.stringify(orders)

        );

    }

    // ==========================================
    // FORMAT PAYMENT METHOD
    // ==========================================

    function formatPaymentMethod(payment) {

        return payment === "UPI"

            ? "UPI Payment"

            : "Cash on Delivery";

    }

    // ==========================================
    // BUILD WHATSAPP ORDER MESSAGE
    // ==========================================

    function buildOrderMessage(order) {

        const customer = order.customer;

        const address = order.deliveryAddress;

        const totals = order.totals;

        const productDetails = order.items.map(

            (item, index) => {

                return [

                    `*${index + 1}. ${item.name}*`,

                    `Product ID: ${item.id}`,

                    `Category: ${item.categoryName}`,

                    `Size: ${item.size || "Not applicable"}`,

                    `Quantity: ${item.quantity}`,

                    `Unit Price: ${formatPrice(item.price)}`,

                    `Item Total: ${formatPrice(item.total)}`

                ].join("\n");

            }

        ).join("\n\n");

        return [

            "🌸 *HANDMADE HEAVENS - STYLEMATE* 🌸",

            "",

            "*NEW ORDER REQUEST*",

            "━━━━━━━━━━━━━━━━━━",

            "",

            `Order ID: ${order.orderId}`,

            `Date: ${new Date(
                order.createdAt
            ).toLocaleString("en-IN")}`,

            "",

            "🛍️ *ORDERED PRODUCTS*",

            "",

            productDetails,

            "",

            "━━━━━━━━━━━━━━━━━━",

            "💰 *ORDER SUMMARY*",

            "",

            `Total Items: ${totals.totalQuantity}`,

            `Original Price: ${formatPrice(
                totals.originalPrice
            )}`,

            `Product Discount: ${formatPrice(
                totals.discount
            )}`,

            `Subtotal: ${formatPrice(totals.subtotal)}`,

            "Delivery Charges: To be confirmed",

            `*Estimated Total: ${formatPrice(
                totals.estimatedTotal
            )}*`,

            "",

            "👤 *CUSTOMER DETAILS*",

            "",

            `Name: ${customer.name}`,

            `Mobile: +91 ${customer.phone}`,

            `Alternate Mobile: ${
                customer.alternatePhone || "Not provided"
            }`,

            `Email: ${customer.email || "Not provided"}`,

            "",

            "📍 *DELIVERY ADDRESS*",

            "",

            `House / Flat: ${address.houseNumber}`,

            `Street / Area: ${address.street}`,

            `Landmark: ${
                address.landmark || "Not provided"
            }`,

            `City: ${address.city}`,

            `District: ${address.district}`,

            `State: ${address.state}`,

            `PIN Code: ${address.pincode}`,

            `Country: ${address.country}`,

            `Address Type: ${address.addressType}`,

            "",

            "💳 *PAYMENT PREFERENCE*",

            "",

            formatPaymentMethod(order.paymentMethod),

            "Payment Status: Not Paid",

            "",

            "📝 *ADDITIONAL INSTRUCTIONS*",

            "",

            order.notes || "No additional instructions.",

            "",

            "━━━━━━━━━━━━━━━━━━",

            "",

            "Please confirm product availability, " +

            "delivery charges, final payable amount " +

            "and expected delivery date.",

            "",

            "Thank you! ❤️"

        ].join("\n");

    }

    // ==========================================
    // OPEN WHATSAPP ORDER REQUEST
    // ==========================================

    function openOrderWhatsApp(order) {

        if (!order) {

            notify("No order request is available.");

            return;

        }

        if (typeof window.openWhatsApp !== "function") {

            notify(

                "WhatsApp service is unavailable. " +

                "Please check whatsapp.js."

            );

            return;

        }

        const message = buildOrderMessage(order);

        window.openWhatsApp(message);

    }

    // ==========================================
    // DISPLAY ORDER REQUEST SUCCESS
    // ==========================================

    function showOrderSuccess(order) {

        $("confirmedOrderId").textContent =

            order.orderId;

        $("checkoutContent").hidden = true;

        $("checkoutEmpty").hidden = true;

        $("checkoutSuccess").hidden = false;

        $("checkoutSuccess").scrollIntoView({

            behavior: "smooth",

            block: "start"

        });

    }

    // ==========================================
    // SUBMIT ORDER REQUEST
    // ==========================================

    function submitOrder(event) {

        event.preventDefault();

        if (lastOrder) {

            openOrderWhatsApp(lastOrder);

            return;

        }

        if (!validateCheckoutForm()) {

            return;

        }

        const items = getCheckoutItems();

        const cartError = validateCart(items);

        if (cartError) {

            showStatus(cartError);

            return;

        }

        if (typeof window.openWhatsApp !== "function") {

            showStatus(

                "WhatsApp integration is unavailable."

            );

            return;

        }

        const button = $("placeOrderButton");

        button.disabled = true;

        try {

            // CREATE ORDER REQUEST

            const order = createOrder(items);

            // SAVE ORDER LOCALLY

            saveOrder(order);

            // RETAIN REQUEST FOR RETRY

            lastOrder = order;

            // DISPLAY CONFIRMATION

            showOrderSuccess(order);

            notify(

                "Order request prepared! Press Send in WhatsApp."

            );

            // AUTOMATICALLY OPEN WHATSAPP

            openOrderWhatsApp(order);

        } catch (error) {

            console.error(

                "Checkout error:",

                error

            );

            if (lastOrder) {

                notify(

                    "Order request saved. " +

                    "Please use Open WhatsApp Again."

                );

            } else {

                showStatus(

                    "Unable to save your order request. " +

                    "Please check browser storage and try again."

                );

            }

        } finally {

            button.disabled = false;

        }

    }

    // ==========================================
    // INPUT VALIDATION EVENTS
    // ==========================================

    function initializeNumericInputs() {

        [

            "checkoutPhone",

            "alternatePhone"

        ].forEach(id => {

            $(id).addEventListener(

                "input",

                function () {

                    this.value = this.value

                        .replace(/\D/g, "")

                        .slice(0, 10);

                }

            );

        });

        $("checkoutPincode").addEventListener(

            "input",

            function () {

                this.value = this.value

                    .replace(/\D/g, "")

                    .slice(0, 6);

            }

        );

    }

    // ==========================================
    // INITIALIZE CHECKOUT EVENTS
    // ==========================================

    function initializeCheckoutEvents() {

        $("checkoutForm").addEventListener(

            "submit",

            submitOrder

        );

        $("sendOrderAgain").addEventListener(

            "click",

            function () {

                openOrderWhatsApp(lastOrder);

            }

        );

        document.querySelectorAll(

            'input[name="paymentMethod"]'

        ).forEach(radio => {

            radio.addEventListener(

                "change",

                updatePaymentInformation

            );

        });

        initializeNumericInputs();

        // UPDATE CHECKOUT IF CART CHANGES

        window.addEventListener(

            "storage",

            function (event) {

                if (

                    event.key === CART_KEY ||

                    event.key === null

                ) {

                    if (!lastOrder) {

                        renderCheckout();

                    }

                }

            }

        );

        window.addEventListener(

            "pageshow",

            function (event) {

                if (event.persisted && !lastOrder) {

                    renderCheckout();

                }

            }

        );

    }

    // ==========================================
    // INITIALIZE CHECKOUT PAGE
    // ==========================================

    function initializeCheckoutPage() {

        if (!$("checkoutForm")) {

            return;

        }

        if (

            typeof getStoredItems !== "function" ||

            typeof getProductById !== "function" ||

            typeof formatPrice !== "function" ||

            typeof handleProductImageError !== "function"

        ) {

            console.error(

                "Required checkout dependencies are missing."

            );

            notify(

                "Unable to initialize checkout."

            );

            return;

        }

        initializeCheckoutEvents();

        renderCheckout();

        updatePaymentInformation();

        console.log(

            "Handmade Heavens: Checkout initialized successfully."

        );

    }

    document.addEventListener(

        "DOMContentLoaded",

        initializeCheckoutPage

    );

})();

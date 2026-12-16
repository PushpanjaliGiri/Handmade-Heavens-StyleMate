
"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/customize.js
// ==========================================

(function () {

    const $ = id => document.getElementById(id);

    const CUSTOM_KEY = "hh_custom_requests";

    const defaultImage =
        "images/customization/custom-design.png";

    let previewURL = null;

    let lastRequest = null;

    const categories = {

        bangles: "Thread Bangles",

        earrings: "Handmade Earrings",

        necklaces: "Designer Necklaces",

        sarees: "Handmade Sarees",

        blouses: "Maggam Blouses",

        tops: "Embroidered Tops"

    };

    const sizes = {

        bangles: [
            "2-2",
            "2-4",
            "2-6",
            "2-8",
            "2-10",
            "Custom Size"
        ],

        blouses: [
            "XS",
            "S",
            "M",
            "L",
            "XL",
            "XXL",
            "Custom Size"
        ],

        tops: [
            "XS",
            "S",
            "M",
            "L",
            "XL",
            "XXL",
            "Custom Size"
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
    // MINIMUM DELIVERY DATE
    // ==========================================

    function setMinimumDate() {

        const today = new Date();

        const year = today.getFullYear();

        const month = String(

            today.getMonth() + 1

        ).padStart(2, "0");

        const day = String(

            today.getDate()

        ).padStart(2, "0");

        $("requiredDate").min =

            `${year}-${month}-${day}`;

    }

    // ==========================================
    // LOAD CATEGORY PRODUCTS
    // ==========================================

    function loadCategoryProducts(category) {

        const select = $("customProduct");

        select.innerHTML = "";

        select.add(

            new Option("Create a new design", "")

        );

        if (category && categories[category]) {

            const matchingProducts =

                getProductsByCategory(category);

            matchingProducts.forEach(product => {

                select.add(

                    new Option(

                        `${product.name} — ${
                            formatPrice(product.price)
                        }`,

                        product.id

                    )

                );

            });

        }

        updateSizeOptions(category);

        updateSummary();

    }

    // ==========================================
    // SIZE OPTIONS
    // ==========================================

    function updateSizeOptions(category) {

        const select = $("customSize");

        const availableSizes = sizes[category] || [];

        select.innerHTML = "";

        select.add(

            new Option(

                availableSizes.length

                    ? "Select preferred size"

                    : "Not applicable",

                ""

            )

        );

        availableSizes.forEach(size => {

            select.add(

                new Option(size, size)

            );

        });

        select.disabled =

            availableSizes.length === 0;

    }

    // ==========================================
    // PRODUCT IMAGE PREVIEW
    // ==========================================

    function updateProductPreview(product) {

        const image = $("selectedProductImage");

        image.dataset.fallbackUsed = "false";

        image.onerror = function () {

            handleProductImageError(

                image,

                product?.fallbackImage || defaultImage

            );

        };

        image.src =

            product?.image || defaultImage;

        image.alt =

            product?.name || "Custom design preview";

    }

    // ==========================================
    // FORMAT DELIVERY DATE
    // ==========================================

    function formatDeliveryDate(dateValue) {

        if (!dateValue) {

            return "Flexible";

        }

        const parts = dateValue.split("-");

        if (parts.length !== 3) {

            return dateValue;

        }

        return `${parts[2]}/${parts[1]}/${parts[0]}`;

    }

    // ==========================================
    // LIVE SUMMARY
    // ==========================================

    function updateSummary() {

        const category =

            $("customCategory").value;

        const productId =

            $("customProduct").value;

        const product = productId

            ? getProductById(productId)

            : null;

        $("summaryCategory").textContent =

            categories[category] || "Not selected";

        $("summaryProduct").textContent =

            product?.name || "New Design";

        $("summarySize").textContent =

            $("customSize").value ||

            (sizes[category]

                ? "Not selected"

                : "Not applicable");

        $("summaryColor").textContent =

            $("customColor").value.trim() ||

            "Not selected";

        $("summaryQuantity").textContent =

            $("customQuantity").value || "1";

        $("summaryOccasion").textContent =

            $("customOccasion").value ||

            "Not selected";

        $("summaryDate").textContent =

            formatDeliveryDate(

                $("requiredDate").value

            );

        const budget = Number(

            $("customBudget").value

        );

        $("summaryBudget").textContent =

            formatPrice(

                Number.isFinite(budget)

                    ? Math.max(0, budget)

                    : 0

            );

        const expectedImage =

            product?.image || defaultImage;

        const image = $("selectedProductImage");

        if (

            image.dataset.requestedImage !==

            expectedImage

        ) {

            image.dataset.requestedImage =

                expectedImage;

            updateProductPreview(product);

        }

    }

    // ==========================================
    // REFERENCE IMAGE UPLOAD
    // ==========================================

    function handleReferenceImage(event) {

        const file = event.target.files[0];

        if (!file) {

            removeReferenceImage();

            return;

        }

        const allowedTypes = [

            "image/jpeg",

            "image/png",

            "image/webp"

        ];

        if (!allowedTypes.includes(file.type)) {

            removeReferenceImage();

            notify(

                "Please select a JPG, PNG or WEBP image."

            );

            return;

        }

        if (file.size > 5 * 1024 * 1024) {

            removeReferenceImage();

            notify(

                "Reference image must not exceed 5 MB."

            );

            return;

        }

        if (previewURL) {

            URL.revokeObjectURL(previewURL);

        }

        previewURL = URL.createObjectURL(file);

        const preview = $("referencePreview");

        preview.onerror = function () {

            removeReferenceImage();

            notify("Unable to preview this image.");

        };

        preview.src = previewURL;

        $("referenceFileName").textContent =

            file.name;

        $("referencePreviewBox").hidden = false;

    }

    // ==========================================
    // REMOVE REFERENCE IMAGE
    // ==========================================

    function removeReferenceImage() {

        if (previewURL) {

            URL.revokeObjectURL(previewURL);

            previewURL = null;

        }

        const preview = $("referencePreview");

        preview.onerror = null;

        preview.removeAttribute("src");

        $("referenceImage").value = "";

        $("referenceFileName").textContent = "";

        $("referencePreviewBox").hidden = true;

    }

    // ==========================================
    // READ SAVED REQUESTS
    // ==========================================

    function getRequests() {

        const raw = localStorage.getItem(CUSTOM_KEY);

        if (!raw) {

            return [];

        }

        const requests = JSON.parse(raw);

        if (!Array.isArray(requests)) {

            throw new Error(

                "Invalid customization storage."

            );

        }

        return requests;

    }

    // ==========================================
    // GENERATE REQUEST ID
    // ==========================================

    function generateRequestId() {

        const randomBytes = new Uint8Array(8);

        crypto.getRandomValues(randomBytes);

        const randomPart = Array.from(randomBytes)

            .map(byte =>

                byte.toString(16).padStart(2, "0")

            )

            .join("")

            .toUpperCase();

        return `HH-CUS-${randomPart}`;

    }

    // ==========================================
    // VALIDATE CUSTOMER DETAILS
    // ==========================================

    function validateRequest() {

        const form = $("customizationForm");

        const status = $("customFormStatus");

        status.textContent = "";

        if (!form.reportValidity()) {

            return false;

        }

        const category = $("customCategory").value;

        const productId = $("customProduct").value;

        const product = productId

            ? getProductById(productId)

            : null;

        const name =

            $("customerName").value.trim();

        const phone =

            $("customerPhone").value.trim();

        const color =

            $("customColor").value.trim();

        const description =

            $("designDescription").value.trim();

        const quantity = Number(

            $("customQuantity").value

        );

        const budget = Number(

            $("customBudget").value

        );

        if (!categories[category]) {

            status.textContent =

                "Please select a valid product category.";

            return false;

        }

        if (

            productId &&

            (!product || product.category !== category)

        ) {

            status.textContent =

                "Please select a valid base product.";

            return false;

        }

        if (!name || !color || description.length < 10) {

            status.textContent =

                "Please enter your name, colour and design details.";

            return false;

        }

        if (!/^[6-9][0-9]{9}$/.test(phone)) {

            status.textContent =

                "Please enter a valid 10-digit mobile number.";

            return false;

        }

        if (

            !Number.isInteger(quantity) ||

            quantity < 1 ||

            quantity > 100 ||

            !Number.isFinite(budget) ||

            budget <= 0

        ) {

            status.textContent =

                "Please enter a valid quantity and budget.";

            return false;

        }

        if (!$("customConsent").checked) {

            status.textContent =

                "Please accept the customization conditions.";

            return false;

        }

        const deliveryDate =

            $("requiredDate").value;

        if (

            deliveryDate &&

            deliveryDate < $("requiredDate").min

        ) {

            status.textContent =

                "Preferred delivery date cannot be in the past.";

            return false;

        }

        return true;

    }

    // ==========================================
    // CREATE CUSTOMIZATION REQUEST
    // ==========================================

    function createRequest() {

        const category =

            $("customCategory").value;

        const productId =

            $("customProduct").value;

        const product = productId

            ? getProductById(productId)

            : null;

        const referenceFile =

            $("referenceImage").files[0];

        return {

            requestId: generateRequestId(),

            productId: product?.id || null,

            productName:

                product?.name || "New Custom Design",

            category: category,

            categoryName:

                categories[category],

            size:

                $("customSize").value,

            color:

                $("customColor").value.trim(),

            quantity:

                Number($("customQuantity").value),

            occasion:

                $("customOccasion").value,

            budget:

                Number($("customBudget").value),

            requiredDate:

                $("requiredDate").value,

            description:

                $("designDescription").value.trim(),

            referenceImageName:

                referenceFile?.name || null,

            referenceImageUploaded: false,

            customer: {

                name:

                    $("customerName").value.trim(),

                phone:

                    $("customerPhone").value.trim(),

                email:

                    $("customerEmail").value.trim()

            },

            status: "Prepared",

            createdAt: new Date().toISOString()

        };

    }

    // ==========================================
    // OPEN WHATSAPP REQUEST
    // ==========================================

    function openRequestWhatsApp(request) {

        if (!request) {

            notify("No customization request available.");

            return;

        }

        if (

            typeof window.sendCustomizationWhatsApp

            !== "function"

        ) {

            notify(

                "WhatsApp is unavailable. Please check whatsapp.js."

            );

            return;

        }

        try {

            window.sendCustomizationWhatsApp(request);

        } catch (error) {

            console.error("WhatsApp error:", error);

            notify(

                "Unable to open WhatsApp. Please try again."

            );

        }

    }

    // ==========================================
    // SUBMIT CUSTOMIZATION FORM
    // ==========================================

    function submitCustomization(event) {

        event.preventDefault();

        if (!validateRequest()) {

            return;

        }

        const submitButton =

            document.querySelector(".custom-submit");

        submitButton.disabled = true;

        try {

            // Generate request

            const request = createRequest();

            // Save request in browser

            const requests = getRequests();

            requests.push(request);

            localStorage.setItem(

                CUSTOM_KEY,

                JSON.stringify(requests)

            );

            // Keep request for WhatsApp retry

            lastRequest = request;

            // Display success section

            $("customRequestId").textContent =

                request.requestId;

            $("customFormSection").hidden = true;

            $("customSuccess").hidden = false;

            $("customSuccess").scrollIntoView({

                behavior: "smooth",

                block: "start"

            });

            // Automatically open WhatsApp

            openRequestWhatsApp(request);

            notify(

                "Request prepared! Press Send in WhatsApp."

            );

        } catch (error) {

            console.error(

                "Customization request error:",

                error

            );

            $("customFormStatus").textContent =

                "Unable to save your request. Please check browser storage.";

        } finally {

            submitButton.disabled = false;

        }

    }

    // ==========================================
    // LOAD PRODUCT FROM PRODUCT DETAILS PAGE
    // ==========================================

    function loadSelectedProduct() {

        const params = new URLSearchParams(

            window.location.search

        );

        const productId = params.get("id");

        const product = productId

            ? getProductById(productId)

            : null;

        if (product) {

            $("customCategory").value =

                product.category;

            loadCategoryProducts(product.category);

            $("customProduct").value =

                product.id;

        } else {

            loadCategoryProducts("");

        }

        updateSummary();

    }

    // ==========================================
    // CREATE ANOTHER REQUEST
    // ==========================================

    function resetCustomizationForm() {

        $("customizationForm").reset();

        lastRequest = null;

        removeReferenceImage();

        loadCategoryProducts("");

        setMinimumDate();

        $("customFormStatus").textContent = "";

        $("customSuccess").hidden = true;

        $("customFormSection").hidden = false;

        history.replaceState(

            null,

            "",

            "customize.html"

        );

        updateSummary();

        $("customizationForm").scrollIntoView({

            behavior: "smooth",

            block: "start"

        });

    }

    // ==========================================
    // INITIALIZE EVENTS
    // ==========================================

    function initializeEvents() {

        $("customCategory").addEventListener(

            "change",

            function () {

                loadCategoryProducts(this.value);

            }

        );

        const summaryFields = [

            "customProduct",

            "customSize",

            "customQuantity",

            "customColor",

            "customOccasion",

            "customBudget",

            "requiredDate"

        ];

        summaryFields.forEach(id => {

            $(id).addEventListener(

                "input",

                updateSummary

            );

            $(id).addEventListener(

                "change",

                updateSummary

            );

        });

        // Colour picker

        $("customColorPicker").addEventListener(

            "input",

            function () {

                $("customColor").value =

                    this.value.toUpperCase();

                updateSummary();

            }

        );

        // Restrict phone input to numbers

        $("customerPhone").addEventListener(

            "input",

            function () {

                this.value = this.value

                    .replace(/\D/g, "")

                    .slice(0, 10);

            }

        );

        // Reference image

        $("referenceImage").addEventListener(

            "change",

            handleReferenceImage

        );

        $("removeReference").addEventListener(

            "click",

            removeReferenceImage

        );

        // Submit form

        $("customizationForm").addEventListener(

            "submit",

            submitCustomization

        );

        // Open WhatsApp again

        $("sendAgainButton").addEventListener(

            "click",

            function () {

                openRequestWhatsApp(lastRequest);

            }

        );

        // New customization

        $("newCustomRequest").addEventListener(

            "click",

            resetCustomizationForm

        );

    }

    // ==========================================
    // INITIALIZE PAGE
    // ==========================================

    document.addEventListener(

        "DOMContentLoaded",

        function () {

            if (!$("customizationForm")) {

                return;

            }

            if (

                typeof getProductById !== "function" ||

                typeof getProductsByCategory !== "function" ||

                typeof formatPrice !== "function" ||

                typeof handleProductImageError !== "function"

            ) {

                notify("Product catalogue is unavailable.");

                return;

            }

            setMinimumDate();

            initializeEvents();

            loadSelectedProduct();

            console.log(

                "Handmade Heavens: Customization initialized."

            );

        }

    );

})();

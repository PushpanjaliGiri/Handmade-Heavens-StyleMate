
"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/whatsapp.js
// WHATSAPP BUSINESS INTEGRATION
// ==========================================

(function () {

    // OWNER WHATSAPP NUMBER

    const WHATSAPP_NUMBER = "917981946018";

    // ==========================================
    // FORMAT PRICE
    // ==========================================

    function whatsappPrice(amount) {

        return new Intl.NumberFormat("en-IN", {

            style: "currency",

            currency: "INR",

            maximumFractionDigits: 2

        }).format(Number(amount) || 0);

    }

    // ==========================================
    // FORMAT DATE
    // ==========================================

    function whatsappDate(dateValue) {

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
    // GENERATE WHATSAPP URL
    // ==========================================

    function createWhatsAppURL(message) {

        return (

            `https://wa.me/${WHATSAPP_NUMBER}` +

            `?text=${encodeURIComponent(message)}`

        );

    }

    // ==========================================
    // OPEN WHATSAPP CHAT
    // ==========================================

   window.openWhatsApp = function (message) {

    if (typeof message !== "string" || !message.trim()) {

        message = "Hello Handmade Heavens StyleMate! " +
                  "I would like to know more about your products.";

    }

    const phoneNumber = "917981946018";

    const url =
        "https://wa.me/" +
        phoneNumber +
        "?text=" +
        encodeURIComponent(message);

    window.location.href = url;

};

    // ==========================================
    // CUSTOMIZATION WHATSAPP MESSAGE
    // ==========================================

    window.sendCustomizationWhatsApp = function (request) {

        if (!request || !request.customer) {

            throw new Error(

                "Invalid customization request."

            );

        }

        const message = [

            "🌸 *HANDMADE HEAVENS - STYLEMATE* 🌸",

            "",

            "*NEW CUSTOMIZATION REQUEST*",

            "━━━━━━━━━━━━━━━━━━━━",

            "",

            `*Request ID:* ${request.requestId}`,

            "",

            "🛍️ *PRODUCT DETAILS*",

            "",

            `Category: ${request.categoryName}`,

            `Product: ${request.productName}`,

            `Product ID: ${
                request.productId || "New Design"
            }`,

            `Size: ${
                request.size || "Not specified"
            }`,

            `Colour: ${request.color}`,

            `Quantity: ${request.quantity}`,

            `Occasion: ${
                request.occasion || "Not specified"
            }`,

            `Total Budget: ${
                whatsappPrice(request.budget)
            }`,

            `Preferred Delivery Date: ${
                whatsappDate(request.requiredDate)
            }`,

            "",

            "🎨 *CUSTOMIZATION REQUIREMENTS*",

            "",

            request.description,

            "",

            "👤 *CUSTOMER DETAILS*",

            "",

            `Name: ${request.customer.name}`,

            `Mobile: ${request.customer.phone}`,

            `Email: ${
                request.customer.email || "Not provided"
            }`,

            "",

            "📷 *REFERENCE IMAGE*",

            "",

            request.referenceImageName

                ? (
                    `Reference file: ${request.referenceImageName}\n` +

                    "I will attach my reference image separately in this chat."
                )

                : "No reference image selected.",

            "",

            "━━━━━━━━━━━━━━━━━━━━",

            "",

            "Please confirm my design requirements, " +

            "final price and expected delivery date.",

            "",

            "Thank you! ❤️"

        ].join("\n");

        window.openWhatsApp(message);

    };

    // ==========================================
    // GENERAL PRODUCT ENQUIRY
    // ==========================================

    window.sendProductEnquiry = function (productId) {

        if (typeof getProductById !== "function") {

            return;

        }

        const product = getProductById(productId);

        if (!product) {

            return;

        }

        const message = [

            "🌸 *HANDMADE HEAVENS - STYLEMATE* 🌸",

            "",

            "*PRODUCT ENQUIRY*",

            "",

            `Product: ${product.name}`,

            `Product ID: ${product.id}`,

            `Category: ${product.categoryName}`,

            `Price: ${whatsappPrice(product.price)}`,

            "",

            "I would like to know more about this product.",

            "",

            "Please share availability and delivery details.",

            "",

            "Thank you!"

        ].join("\n");

        window.openWhatsApp(message);

    };

    // ==========================================
    // GENERAL CUSTOMER SUPPORT
    // ==========================================

    window.openCustomerSupport = function () {

        const message = [

            "Hello Handmade Heavens StyleMate!",

            "",

            "I need assistance regarding your products.",

            "",

            "Please help me."

        ].join("\n");

        window.openWhatsApp(message);

    };

    console.log(

        "Handmade Heavens: WhatsApp integration loaded."

    );

})();

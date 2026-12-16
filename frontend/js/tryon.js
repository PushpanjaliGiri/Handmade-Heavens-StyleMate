
/* =========================================
   HANDMADE HEAVENS - STYLEMATE
   File: js/tryon.js
========================================= */

document.addEventListener("DOMContentLoaded", function () {

    "use strict";

    // =====================================
    // ELEMENTS
    // =====================================

    const get = id => document.getElementById(id);

    const productsContainer = get("stylemateProducts");
    const previewArea = get("previewArea");
    const placeholder = get("previewPlaceholder");

    const video = get("cameraVideo");
    const photo = get("uploadedPhoto");
    const canvas = get("tryOnCanvas");
    const overlay = get("productOverlay");

    const startCameraBtn = get("startCameraBtn");
    const stopCameraBtn = get("stopCameraBtn");
    const photoInput = get("photoInput");
    const captureBtn = get("captureBtn");
    const resetBtn = get("resetBtn");

    const cameraStatus = get("cameraStatus");
    const message = get("tryonMessage");

    const selectedImage = get("selectedProductImage");
    const selectedName = get("selectedProductName");
    const selectedPrice = get("selectedProductPrice");

    const sizeSlider = get("sizeSlider");
    const rotationSlider = get("rotationSlider");
    const horizontalSlider = get("horizontalSlider");
    const verticalSlider = get("verticalSlider");
    const opacitySlider = get("opacitySlider");

    const resetAdjustmentsBtn = get("resetAdjustmentsBtn");
    const downloadBtn = get("downloadLookBtn");
    const cartBtn = get("stylemateCartBtn");
    const wishlistBtn = get("stylemateWishlistBtn");

    const categoryButtons =
        document.querySelectorAll(".category-btn");

    // =====================================
    // APPLICATION STATE
    // =====================================

    let selectedProduct = null;
    let cameraStream = null;
    let activeCategory = "bangles";
    let previewMode = null;
    let photoURL = null;
    let overlayReady = false;
    let selectionVersion = 0;
    let cameraVersion = 0;

    // =====================================
    // NOTIFICATIONS
    // =====================================

    function notify(text, error = false) {

        message.textContent = text;
        message.classList.toggle("error", error);

    }

    function priceText(price) {

        return new Intl.NumberFormat("en-IN", {
            style: "currency",
            currency: "INR",
            maximumFractionDigits: 0
        }).format(price);

    }

    // =====================================
    // LOAD EXISTING PRODUCTS
    // =====================================

    function loadProducts(category) {

        productsContainer.innerHTML = "";

        if (typeof getProductsByCategory !== "function") {

            notify("Product catalogue could not be loaded.", true);
            return;

        }

        const products = getProductsByCategory(category);

        if (!products.length) {

            productsContainer.textContent =
                "No products available.";

            return;

        }

        products.forEach(product => {

            const card = document.createElement("button");

            card.type = "button";
            card.className = "tryon-product-card";
            card.dataset.id = product.id;

            if (selectedProduct?.id === product.id) {

                card.classList.add("selected");

            }

            const image = document.createElement("img");

            image.src = product.image;
            image.alt = product.name;
            image.loading = "lazy";

            image.onerror = function () {

                image.onerror = null;

                image.src =
                    `images/categories/${product.category}.png`;

            };

            const name = document.createElement("h3");

            name.textContent = product.name;

            const price = document.createElement("p");

            price.textContent = priceText(product.price);

            card.append(image, name, price);

            card.addEventListener("click", function () {

                selectProduct(product);

            });

            productsContainer.appendChild(card);

        });

    }

    // =====================================
    // CATEGORY SELECTION
    // =====================================

    categoryButtons.forEach(button => {

        button.addEventListener("click", function () {

            categoryButtons.forEach(item => {

                item.classList.remove("active");

            });

            button.classList.add("active");

            activeCategory = button.dataset.category;

            loadProducts(activeCategory);

        });

    });

    // =====================================
    // SELECT PRODUCT
    // =====================================

    function selectProduct(product) {

        selectedProduct = product;

        selectedImage.src = product.image;
        selectedImage.hidden = false;

        selectedName.textContent = product.name;
        selectedPrice.textContent = priceText(product.price);

        cartBtn.disabled = false;
        wishlistBtn.disabled = false;

        document.querySelectorAll(".tryon-product-card")
            .forEach(card => {

                card.classList.toggle(
                    "selected",
                    card.dataset.id === String(product.id)
                );

            });

        const version = ++selectionVersion;

        overlayReady = false;
        overlay.hidden = true;

        const overlayPath =
            product.image.replace(
                "images/products/",
                "images/tryon/"
            );

        // First try the transparent product image.

        const testImage = new Image();

        testImage.onload = function () {

            if (version !== selectionVersion) return;

            overlay.src = overlayPath;

        };

        testImage.onerror = function () {

            if (version !== selectionVersion) return;

            // Temporary fallback to catalogue image.

            overlay.src = product.image;

            notify(
                "Using catalogue image for basic preview."
            );

        };

        overlay.onload = function () {

            if (version !== selectionVersion) return;

            overlayReady = true;

            updateOverlay();

        };

        overlay.onerror = function () {

            overlayReady = false;
            overlay.hidden = true;

            updateButtons();

            notify("Product preview could not load.", true);

        };

        testImage.src = overlayPath;

        setDefaultPosition(product.category);

        updateOverlay();

        notify(product.name + " selected.");

    }

    // =====================================
    // DEFAULT PRODUCT POSITIONS
    // =====================================

    function setDefaultPosition(category) {

        rotationSlider.value = 0;
        opacitySlider.value = 100;

        const positions = {

            bangles: {
                size: 45,
                x: 70,
                y: 70
            },

            earrings: {
                size: 35,
                x: 50,
                y: 32
            },

            necklaces: {
                size: 75,
                x: 50,
                y: 48
            },

            sarees: {
                size: 180,
                x: 50,
                y: 68
            },

            blouses: {
                size: 120,
                x: 50,
                y: 55
            },

            tops: {
                size: 140,
                x: 50,
                y: 58
            }

        };

        const position = positions[category] || {

            size: 100,
            x: 50,
            y: 50

        };

        sizeSlider.value = position.size;
        horizontalSlider.value = position.x;
        verticalSlider.value = position.y;

    }

    // =====================================
    // LIVE PRODUCT ADJUSTMENTS
    // =====================================

    function updateOverlay() {

        const size = Number(sizeSlider.value);
        const rotation = Number(rotationSlider.value);
        const x = Number(horizontalSlider.value);
        const y = Number(verticalSlider.value);
        const opacity = Number(opacitySlider.value);

        get("sizeValue").textContent = size + "%";

        get("rotationValue").textContent =
            rotation + "°";

        get("horizontalValue").textContent = x + "%";

        get("verticalValue").textContent = y + "%";

        get("opacityValue").textContent = opacity + "%";

        overlay.style.width = (size * 0.35) + "%";

        overlay.style.left = x + "%";
        overlay.style.top = y + "%";

        overlay.style.opacity = opacity / 100;

        overlay.style.transform =
            `translate(-50%, -50%) rotate(${rotation}deg)`;

        overlay.hidden = !(
            selectedProduct &&
            previewMode &&
            overlayReady
        );

        updateButtons();

    }

    [
        sizeSlider,
        rotationSlider,
        horizontalSlider,
        verticalSlider,
        opacitySlider

    ].forEach(slider => {

        slider.addEventListener("input", updateOverlay);

    });

    resetAdjustmentsBtn.addEventListener("click", function () {

        setDefaultPosition(selectedProduct?.category);

        updateOverlay();

        notify("Product adjustments reset.");

    });

    // =====================================
    // PREVIEW MODES
    // =====================================

    function setPreviewMode(mode) {

        previewMode = mode;

        placeholder.hidden = Boolean(mode);

        video.hidden = mode !== "camera";
        photo.hidden = mode !== "photo";
        canvas.hidden = true;

        updateOverlay();

    }

    function updateButtons() {

        startCameraBtn.disabled = Boolean(cameraStream);

        stopCameraBtn.disabled = !cameraStream;

        captureBtn.disabled = !(
            cameraStream &&
            previewMode === "camera"
        );

        downloadBtn.disabled = !(
            selectedProduct &&
            previewMode &&
            overlayReady
        );

    }

    // =====================================
    // START LIVE CAMERA
    // =====================================

    async function startCamera() {

        if (!navigator.mediaDevices?.getUserMedia) {

            notify(
                "Camera access is unavailable. Use localhost or HTTPS.",
                true
            );

            return;

        }

        stopCamera();

        const version = cameraVersion;

        startCameraBtn.disabled = true;

        try {

            const stream =
                await navigator.mediaDevices.getUserMedia({

                    video: {
                        facingMode: "user",
                        width: { ideal: 1280 },
                        height: { ideal: 720 }
                    },

                    audio: false

                });

            if (version !== cameraVersion) {

                stream.getTracks().forEach(track => track.stop());
                return;

            }

            cameraStream = stream;

            video.srcObject = cameraStream;

            await video.play();

            if (version !== cameraVersion) return;

            setPreviewMode("camera");

            cameraStatus.textContent = "Camera On";

            cameraStatus.classList.add("active");

            notify(
                "Camera started. Select a product to try on."
            );

            updateButtons();

        } catch (error) {

            if (version !== cameraVersion) return;

            console.error(error);

            stopCamera();

            notify(
                "Unable to access camera. Check browser permissions.",
                true
            );

        }

    }

    startCameraBtn.addEventListener("click", startCamera);

    // =====================================
    // STOP CAMERA
    // =====================================

    function stopCamera() {

        cameraVersion++;

        if (cameraStream) {

            cameraStream.getTracks().forEach(track => {

                track.stop();

            });

        }

        cameraStream = null;
        video.srcObject = null;

        cameraStatus.textContent = "Camera Off";

        cameraStatus.classList.remove("active");

        if (previewMode === "camera") {

            setPreviewMode(null);

        }

        updateButtons();

    }

    stopCameraBtn.addEventListener("click", function () {

        stopCamera();

        notify("Camera stopped.");

    });

    // =====================================
    // PHOTO UPLOAD
    // =====================================

    photoInput.addEventListener("change", function () {

        const file = photoInput.files[0];

        if (!file) return;

        if (!["image/jpeg", "image/png", "image/webp"]
            .includes(file.type)) {

            notify("Please select a JPG, PNG or WEBP image.", true);

            return;

        }

        if (file.size > 10 * 1024 * 1024) {

            notify("Please upload an image below 10 MB.", true);

            return;

        }

        stopCamera();

        if (photoURL) {

            URL.revokeObjectURL(photoURL);

        }

        photoURL = URL.createObjectURL(file);

        photo.onload = function () {

            setPreviewMode("photo");

            notify(
                "Photo uploaded. Choose and adjust your product."
            );

        };

        photo.onerror = function () {

            setPreviewMode(null);

            notify("Unable to open this image.", true);

        };

        photo.src = photoURL;

        photoInput.value = "";

    });

    // =====================================
    // CAPTURE CAMERA PHOTO
    // =====================================

    captureBtn.addEventListener("click", function () {

        if (!cameraStream || !video.videoWidth) {

            notify("Start your camera first.", true);

            return;

        }

        const captureCanvas = document.createElement("canvas");

        captureCanvas.width = video.videoWidth;
        captureCanvas.height = video.videoHeight;

        const context = captureCanvas.getContext("2d");

        // Match the mirrored camera preview.

        context.translate(captureCanvas.width, 0);
        context.scale(-1, 1);

        context.drawImage(
            video,
            0,
            0,
            captureCanvas.width,
            captureCanvas.height
        );

        const capturedImage =
            captureCanvas.toDataURL("image/png");

        stopCamera();

        if (photoURL) {

            URL.revokeObjectURL(photoURL);
            photoURL = null;

        }

        photo.onload = function () {

            setPreviewMode("photo");

            notify("Photo captured successfully.");

        };

        photo.src = capturedImage;

    });

    // =====================================
    // DOWNLOAD COMPLETE LOOK
    // =====================================

    downloadBtn.addEventListener("click", function () {

        if (!selectedProduct || !previewMode || !overlayReady) {

            notify("Select a product and upload a photo.", true);

            return;

        }

        try {

            const width = previewArea.clientWidth;
            const height = previewArea.clientHeight;

            const output = document.createElement("canvas");

            const resolution = 2;

            output.width = width * resolution;
            output.height = height * resolution;

            const ctx = output.getContext("2d");

            ctx.scale(resolution, resolution);

            ctx.fillStyle = "#e5eddf";

            ctx.fillRect(0, 0, width, height);

            const source =
                previewMode === "camera" ? video : photo;

            const sourceWidth =
                source.videoWidth || source.naturalWidth;

            const sourceHeight =
                source.videoHeight || source.naturalHeight;

            if (!sourceWidth || !sourceHeight) {

                throw new Error("Preview is not ready.");

            }

            const ratio = Math.min(
                width / sourceWidth,
                height / sourceHeight
            );

            const imageWidth = sourceWidth * ratio;
            const imageHeight = sourceHeight * ratio;

            ctx.save();

            if (previewMode === "camera") {

                ctx.translate(width, 0);
                ctx.scale(-1, 1);

            }

            ctx.drawImage(
                source,
                (width - imageWidth) / 2,
                (height - imageHeight) / 2,
                imageWidth,
                imageHeight
            );

            ctx.restore();

            const overlayWidth =
                width * Number(sizeSlider.value) * 0.0035;

            const overlayHeight =
                overlayWidth *
                (overlay.naturalHeight / overlay.naturalWidth);

            const x =
                width * Number(horizontalSlider.value) / 100;

            const y =
                height * Number(verticalSlider.value) / 100;

            const angle =
                Number(rotationSlider.value) * Math.PI / 180;

            ctx.save();

            ctx.translate(x, y);
            ctx.rotate(angle);

            ctx.globalAlpha =
                Number(opacitySlider.value) / 100;

            ctx.drawImage(
                overlay,
                -overlayWidth / 2,
                -overlayHeight / 2,
                overlayWidth,
                overlayHeight
            );

            ctx.restore();

            const link = document.createElement("a");

            link.download =
                "Handmade-Heavens-StyleMate.png";

            link.href = output.toDataURL("image/png");

            link.click();

            notify("Your StyleMate look is ready to save.");

        } catch (error) {

            console.error(error);

            notify("Unable to download the preview.", true);

        }

    });

    // =====================================
    // CART INTEGRATION
    // =====================================

    cartBtn.addEventListener("click", function () {

        if (!selectedProduct) return;

        if (typeof addToCart === "function") {

            addToCart(selectedProduct.id);

        } else {

            notify("Cart service is unavailable.", true);

        }

    });

    // =====================================
    // WISHLIST INTEGRATION
    // =====================================

    wishlistBtn.addEventListener("click", function () {

        if (!selectedProduct) return;

        if (typeof toggleWishlist === "function") {

            toggleWishlist(selectedProduct.id);

        } else {

            notify("Wishlist service is unavailable.", true);

        }

    });

    // =====================================
    // RESET STUDIO
    // =====================================

    resetBtn.addEventListener("click", function () {

        stopCamera();

        selectionVersion++;

        if (photoURL) {

            URL.revokeObjectURL(photoURL);
            photoURL = null;

        }

        photo.onload = null;
        photo.onerror = null;

        photo.removeAttribute("src");

        overlay.onload = null;
        overlay.onerror = null;

        overlay.removeAttribute("src");

        selectedImage.removeAttribute("src");
        selectedImage.hidden = true;

        selectedName.textContent = "No product selected";

        selectedPrice.textContent = "";

        selectedProduct = null;
        overlayReady = false;

        photoInput.value = "";

        cartBtn.disabled = true;
        wishlistBtn.disabled = true;

        sizeSlider.value = 100;
        rotationSlider.value = 0;
        horizontalSlider.value = 50;
        verticalSlider.value = 50;
        opacitySlider.value = 100;

        setPreviewMode(null);

        loadProducts(activeCategory);

        notify("StyleMate studio reset.");

    });

    // =====================================
    // CLEANUP
    // =====================================

    window.addEventListener("pagehide", function () {

        stopCamera();

        if (photoURL) {

            URL.revokeObjectURL(photoURL);

        }

    });

    // =====================================
    // INITIALIZE STYLEMATE
    // =====================================

    loadProducts("bangles");

    updateOverlay();

    updateButtons();

    console.log("StyleMate initialized successfully.");

});

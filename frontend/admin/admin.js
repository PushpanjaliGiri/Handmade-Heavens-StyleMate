
/* ==============================================
   HANDMADE HEAVENS STYLEMATE
   ADMIN DASHBOARD JAVASCRIPT
============================================== */

"use strict";

(function () {

    /* ==========================================
       CONFIGURATION
    ========================================== */

    const CONFIG = {

        LOW_STOCK_THRESHOLD: 5,

        RECENT_ORDERS_LIMIT: 5,

        WHATSAPP_NUMBER: "917981946018",

        CATEGORY_COLORS: [
            "#174D3B",
            "#9D2342",
            "#C5A059",
            "#172E45",
            "#78A28F",
            "#B98992"
        ],

        CATEGORIES: [
            { id: "bangles", name: "Thread Bangles" },
            { id: "earrings", name: "Earrings" },
            { id: "necklaces", name: "Necklaces" },
            { id: "sarees", name: "Sarees" },
            { id: "blouses", name: "Blouses" },
            { id: "tops", name: "Tops" }
        ]

    };

    let salesChart = null;
    let categoryChart = null;
    let toastTimer = null;

    /* ==========================================
       COMMON HELPERS
    ========================================== */

    const $ = id => document.getElementById(id);

    function setText(id, value) {

        const element = $(id);

        if (element) {
            element.textContent = value;
        }

    }

    function escapeHTML(value) {

        return String(value ?? "")
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#39;");

    }

    function getNumber(value) {

        const number = Number(value);

        return Number.isFinite(number)
            ? Math.max(0, number)
            : 0;

    }

    function formatCurrency(amount) {

        return new Intl.NumberFormat("en-IN", {

            style: "currency",
            currency: "INR",
            maximumFractionDigits: 2

        }).format(getNumber(amount));

    }

    function formatDate(value) {

        const date = new Date(value);

        if (Number.isNaN(date.getTime())) {
            return "Not available";
        }

        return date.toLocaleDateString("en-IN", {

            day: "2-digit",
            month: "short",
            year: "numeric"

        });

    }

    function getLocalDateKey(value) {

        const date = new Date(value);

        if (Number.isNaN(date.getTime())) {
            return "";
        }

        return [

            date.getFullYear(),

            String(date.getMonth() + 1)
                .padStart(2, "0"),

            String(date.getDate())
                .padStart(2, "0")

        ].join("-");

    }

    /* ==========================================
       LOCAL STORAGE HELPERS
    ========================================== */

    function readStorage(key, fallback = []) {

        try {

            const storedValue = localStorage.getItem(key);

            return storedValue === null
                ? fallback
                : JSON.parse(storedValue);

        } catch (error) {

            console.error(
                `Unable to read ${key}:`,
                error
            );

            return fallback;

        }

    }

    function writeStorage(key, value) {

        try {

            localStorage.setItem(
                key,
                JSON.stringify(value)
            );

            return true;

        } catch (error) {

            console.error(
                `Unable to save ${key}:`,
                error
            );

            showToast(
                "Unable to save browser data.",
                "error"
            );

            return false;

        }

    }

    /* ==========================================
       PRODUCT CATALOGUE
    ========================================== */

    function getCatalogue() {

        try {

            if (typeof getAllProducts === "function") {

                const catalogue = getAllProducts();

                if (Array.isArray(catalogue)) {

                    return catalogue.filter(product =>
                        product &&
                        typeof product.id === "string"
                    );

                }

            }

            console.warn(
                "Product catalogue is unavailable."
            );

        } catch (error) {

            console.error(
                "Catalogue loading error:",
                error
            );

        }

        return [];

    }

    function getCategoryName(categoryId) {

        const category = CONFIG.CATEGORIES.find(
            item => item.id === categoryId
        );

        return category
            ? category.name
            : String(categoryId || "Uncategorized");

    }

    function getCategoryStatistics(catalogue) {

        return CONFIG.CATEGORIES.map((category, index) => {

            const categoryProducts = catalogue.filter(
                product => product.category === category.id
            );

            return {

                id: category.id,

                name: category.name,

                count: categoryProducts.length,

                stock: categoryProducts.reduce(
                    (total, product) =>
                        total + getNumber(product.stock),
                    0
                ),

                color: CONFIG.CATEGORY_COLORS[index]

            };

        });

    }

    /* ==========================================
       SAFE PRODUCT IMAGE PATH
    ========================================== */

    function getProductImage(product) {

        const image = String(product.image || "");

        const fallback = String(
            product.fallbackImage || ""
        );

        const safePath =
            /^images\/[a-zA-Z0-9/_-]+\.(png|jpg|jpeg|webp)$/i;

        if (safePath.test(image) &&
            !image.includes("..")) {

            return "../" + image;

        }

        if (safePath.test(fallback) &&
            !fallback.includes("..")) {

            return "../" + fallback;

        }

        return "../images/logo.png";

    }

    /* ==========================================
       LOCAL ORDER REQUESTS
    ========================================== */

    function getOrderRequests() {

        const orders = readStorage("hh_orders", []);

        if (!Array.isArray(orders)) {
            return [];
        }

        return orders

            .filter(order =>

                order &&

                typeof order.orderId === "string" &&

                Array.isArray(order.items)

            )

            .sort((a, b) => {

                const dateA =
                    new Date(a.createdAt).getTime() || 0;

                const dateB =
                    new Date(b.createdAt).getTime() || 0;

                return dateB - dateA;

            });

    }

    function getOrderQuantity(order) {

        if (!Array.isArray(order.items)) {
            return 0;
        }

        return order.items.reduce(

            (total, item) =>
                total + getNumber(item?.quantity),

            0

        );

    }

    function getOrderAmount(order) {

        return order.items.reduce(

            (total, item) =>

                total +
                getNumber(item?.price) *
                getNumber(item?.quantity),

            0

        );

    }

    /* ==========================================
       CUSTOMIZATION REQUESTS
    ========================================== */

    function getCustomizationRequests() {

        const requests = readStorage(
            "hh_custom_requests",
            []
        );

        return Array.isArray(requests)
            ? requests.filter(Boolean)
            : [];

    }

    /* ==========================================
       TOAST NOTIFICATIONS
    ========================================== */

    function showToast(message, type = "success") {

        const toast = $("adminToast");

        if (!toast) {
            console.log(message);
            return;
        }

        clearTimeout(toastTimer);

        const allowedTypes = [
            "success",
            "error",
            "warning"
        ];

        const safeType = allowedTypes.includes(type)
            ? type
            : "success";

        toast.className = `admin-toast ${safeType}`;

        toast.textContent = message;

        toast.hidden = false;

        toastTimer = setTimeout(() => {

            toast.hidden = true;

        }, 3500);

    }

    /* ==========================================
       MOBILE SIDEBAR
    ========================================== */

    function initializeSidebar() {

        const sidebar = $("adminSidebar");

        const overlay = $("sidebarOverlay");

        const menuToggle = $("menuToggle");

        if (!sidebar || !menuToggle) {
            return;
        }

        function openSidebar() {

            sidebar.classList.add("open");

            if (overlay) {
                overlay.hidden = false;
            }

            menuToggle.setAttribute(
                "aria-expanded",
                "true"
            );

        }

        function closeSidebar() {

            sidebar.classList.remove(
                "open",
                "is-open",
                "active"
            );

            if (overlay) {
                overlay.hidden = true;
            }

            menuToggle.setAttribute(
                "aria-expanded",
                "false"
            );

        }

        menuToggle.addEventListener("click", () => {

            if (sidebar.classList.contains("open")) {

                closeSidebar();

            } else {

                openSidebar();

            }

        });

        overlay?.addEventListener(
            "click",
            closeSidebar
        );

        document.addEventListener("keydown", event => {

            if (event.key === "Escape") {
                closeSidebar();
            }

        });

        sidebar.querySelectorAll("a").forEach(link => {

            link.addEventListener("click", () => {

                if (window.innerWidth <= 950) {

                    closeSidebar();

                }

            });

        });

        window.addEventListener("resize", () => {

            if (window.innerWidth > 950) {

                closeSidebar();

            }

        });

    }

    /* ==========================================
       NOTIFICATION PANEL
    ========================================== */

    function initializeNotificationPanel() {

        const button = $("notificationButton");

        const panel = $("notificationPanel");

        if (!button || !panel) {
            return;
        }

        function closePanel() {

            panel.hidden = true;

            button.setAttribute(
                "aria-expanded",
                "false"
            );

        }

        button.addEventListener("click", event => {

            event.stopPropagation();

            panel.hidden = !panel.hidden;

            button.setAttribute(

                "aria-expanded",

                String(!panel.hidden)

            );

        });

        document.addEventListener("click", event => {

            if (

                !panel.contains(event.target) &&

                !button.contains(event.target)

            ) {

                closePanel();

            }

        });

        document.addEventListener("keydown", event => {

            if (event.key === "Escape") {
                closePanel();
            }

        });

    }

    function renderNotifications(catalogue, orders) {

        const notificationList =
            $("notificationList");

        const notificationDot =
            $("notificationDot");

        if (!notificationList) {
            return;
        }

        const notifications = [];

        const lowStock = catalogue.filter(

            product =>

                getNumber(product.stock) <=
                CONFIG.LOW_STOCK_THRESHOLD

        );

        const customizations =
            getCustomizationRequests();

        if (orders.length > 0) {

            notifications.push({

                icon: "fa-bag-shopping",

                message:

                    `${orders.length} locally prepared ` +

                    "order request(s) available for review."

            });

        }

        if (lowStock.length > 0) {

            notifications.push({

                icon: "fa-triangle-exclamation",

                message:

                    `${lowStock.length} product(s) ` +

                    "have low catalogue stock."

            });

        }

        if (customizations.length > 0) {

            notifications.push({

                icon: "fa-palette",

                message:

                    `${customizations.length} locally ` +

                    "prepared customization request(s)."

            });

        }

        if (notifications.length === 0) {

            notificationList.innerHTML = `

                <div class="empty-state">

                    <i class="fa-regular fa-bell"></i>

                    <p>No new local notifications.</p>

                </div>

            `;

        } else {

            notificationList.innerHTML =

                notifications.map(notification => `

                    <div class="notification-item">

                        <i class="fa-solid
                            ${notification.icon}"></i>

                        <span>

                            ${escapeHTML(
                                notification.message
                            )}

                        </span>

                    </div>

                `).join("");

        }

        if (notificationDot) {

            notificationDot.hidden =
                notifications.length === 0;

        }

    }

    /* ==========================================
       DASHBOARD DATE
    ========================================== */

    function renderDashboardDate() {

        const date = new Date();

        setText(

            "dashboardDate",

            date.toLocaleDateString("en-IN", {

                weekday: "short",

                day: "numeric",

                month: "long",

                year: "numeric"

            })

        );

    }

    /* ==========================================
       DASHBOARD STATISTICS
    ========================================== */

    function renderStatistics(catalogue, orders) {

        const categories =
            getCategoryStatistics(catalogue);

        const activeProducts = catalogue.filter(

            product => getNumber(product.stock) > 0

        );

        const totalStock = catalogue.reduce(

            (total, product) =>

                total + getNumber(product.stock),

            0

        );

        const lowStockProducts = catalogue.filter(

            product =>

                getNumber(product.stock) <=
                CONFIG.LOW_STOCK_THRESHOLD

        );

        setText(
            "totalProducts",
            catalogue.length
        );

        setText(
            "activeProductCount",
            `${activeProducts.length} available products`
        );

        setText(
            "totalOrders",
            orders.length
        );

        setText(
            "pendingOrderCount",
            `${orders.length} prepared requests`
        );

        setText(
            "totalPendingOrders",
            orders.length
        );

        setText(
            "sidebarOrderCount",
            orders.length
        );

        setText(

            "totalCategories",

            categories.filter(
                category => category.count > 0
            ).length

        );

        setText(
            "totalStock",
            totalStock
        );

        setText(
            "lowStockCount",
            lowStockProducts.length
        );

        /*
         * Real registered customer information
         * requires backend authentication.
         */

        setText("totalCustomers", "--");

        /*
         * Prepared orders are not verified sales.
         */

        setText("totalRevenue", "--");

    }

    /* ==========================================
       CHART FALLBACK
    ========================================== */

    function showChartUnavailable(canvasId) {

        const canvas = $(canvasId);

        if (!canvas) {
            return;
        }

        const container = canvas.parentElement;

        if (!container) {
            return;
        }

        canvas.hidden = true;

        let message = container.querySelector(
            ".chart-fallback"
        );

        if (!message) {

            message = document.createElement("div");

            message.className =
                "empty-state chart-fallback";

            message.textContent =

                "Chart library unavailable. " +

                "Check your internet connection and refresh.";

            container.appendChild(message);

        }

    }

    /* ==========================================
       ORDER REQUEST ANALYTICS
    ========================================== */

    function getOrderChartData(orders, days) {

        const labels = [];

        const values = [];

        const counts = new Map();

        orders.forEach(order => {

            const key = getLocalDateKey(
                order.createdAt
            );

            if (key) {

                counts.set(
                    key,
                    (counts.get(key) || 0) + 1
                );

            }

        });

        const today = new Date();

        today.setHours(12, 0, 0, 0);

        for (let index = days - 1; index >= 0; index--) {

            const date = new Date(today);

            date.setDate(date.getDate() - index);

            const key = getLocalDateKey(date);

            labels.push(

                date.toLocaleDateString("en-IN", {

                    day: "numeric",

                    month: "short"

                })

            );

            values.push(counts.get(key) || 0);

        }

        return { labels, values };

    }

    function renderSalesChart(orders) {

        const canvas = $("salesChart");

        if (!canvas) {
            return;
        }

        if (typeof window.Chart !== "function") {

            showChartUnavailable("salesChart");

            return;

        }

        const selectedDays = Number(
            $("salesPeriod")?.value || 7
        );

        const days = [7, 30, 90].includes(selectedDays)
            ? selectedDays
            : 7;

        const chartData =
            getOrderChartData(orders, days);

        if (salesChart) {

            salesChart.destroy();

        }

        salesChart = new Chart(canvas, {

            type: "bar",

            data: {

                labels: chartData.labels,

                datasets: [{

                    label: "Prepared Order Requests",

                    data: chartData.values,

                    backgroundColor: "#174D3B",

                    hoverBackgroundColor: "#C5A059",

                    borderRadius: 5,

                    maxBarThickness: 40

                }]

            },

            options: {

                responsive: true,

                maintainAspectRatio: false,

                interaction: {

                    mode: "index",

                    intersect: false

                },

                plugins: {

                    legend: {
                        display: false
                    },

                    tooltip: {

                        backgroundColor: "#103D30",

                        padding: 12,

                        titleColor: "#FFFFFF",

                        bodyColor: "#E5C689"

                    }

                },

                scales: {

                    x: {

                        grid: {
                            display: false
                        },

                        ticks: {

                            color: "#78847D",

                            maxTicksLimit: 10,

                            font: {
                                size: 10
                            }

                        }

                    },

                    y: {

                        beginAtZero: true,

                        suggestedMax: 5,

                        grid: {

                            color: "#E3E9E5"

                        },

                        ticks: {

                            precision: 0,

                            color: "#78847D"

                        }

                    }

                }

            }

        });

    }

    /* ==========================================
       CATEGORY DISTRIBUTION CHART
    ========================================== */

    function renderCategoryChart(catalogue) {

        const canvas = $("categoryChart");

        const legend = $("categoryLegend");

        const categories =
            getCategoryStatistics(catalogue);

        if (legend) {

            legend.innerHTML = categories.map(category => `

                <div class="legend-item">

                    <span class="legend-dot"
                          style="background:${category.color}">

                    </span>

                    <span>

                        ${escapeHTML(category.name)}

                    </span>

                    <strong>

                        ${category.count}

                    </strong>

                </div>

            `).join("");

        }

        if (!canvas) {
            return;
        }

        if (typeof window.Chart !== "function") {

            showChartUnavailable("categoryChart");

            return;

        }

        if (categoryChart) {

            categoryChart.destroy();

        }

        const total = catalogue.length;

        const centerTextPlugin = {

            id: "centerText",

            afterDraw(chart) {

                const area = chart.chartArea;

                if (!area) {
                    return;
                }

                const { ctx } = chart;

                const centerX =
                    (area.left + area.right) / 2;

                const centerY =
                    (area.top + area.bottom) / 2;

                ctx.save();

                ctx.textAlign = "center";

                ctx.textBaseline = "middle";

                ctx.font = "600 30px Poppins, sans-serif";

                ctx.fillStyle = "#174D3B";

                ctx.fillText(
                    String(total),
                    centerX,
                    centerY - 10
                );

                ctx.font = "11px Poppins, sans-serif";

                ctx.fillStyle = "#78847D";

                ctx.fillText(
                    "Products",
                    centerX,
                    centerY + 18
                );

                ctx.restore();

            }

        };

        categoryChart = new Chart(canvas, {

            type: "doughnut",

            data: {

                labels: categories.map(
                    category => category.name
                ),

                datasets: [{

                    data: categories.map(
                        category => category.count
                    ),

                    backgroundColor: categories.map(
                        category => category.color
                    ),

                    borderColor: "#FFFFFF",

                    borderWidth: 4,

                    hoverOffset: 6

                }]

            },

            plugins: [centerTextPlugin],

            options: {

                responsive: true,

                maintainAspectRatio: false,

                cutout: "72%",

                plugins: {

                    legend: {
                        display: false
                    },

                    tooltip: {

                        backgroundColor: "#103D30",

                        padding: 12,

                        callbacks: {

                            label(context) {

                                return (

                                    `${context.label}: ` +

                                    `${context.raw} products`

                                );

                            }

                        }

                    }

                }

            }

        });

    }

    /* ==========================================
       RECENT ORDER REQUESTS TABLE
    ========================================== */

    function renderRecentOrders(orders) {

        const body = $("recentOrdersBody");

        if (!body) {
            return;
        }

        if (orders.length === 0) {

            body.innerHTML = `

                <tr>

                    <td colspan="7" class="table-empty">

                        <i class="fa-solid fa-inbox"></i>

                        <p>

                            No order requests available.

                        </p>

                    </td>

                </tr>

            `;

            return;

        }

        body.innerHTML = orders

            .slice(0, CONFIG.RECENT_ORDERS_LIMIT)

            .map(order => `

                <tr>

                    <td>

                        <strong>

                            ${escapeHTML(order.orderId)}

                        </strong>

                    </td>

                    <td>

                        ${formatDate(order.createdAt)}

                    </td>

                    <td>

                        ${getOrderQuantity(order)}

                    </td>

                    <td class="product-price">

                        ${formatCurrency(
                            getOrderAmount(order)
                        )}

                    </td>

                    <td>

                        ${escapeHTML(
                            order.paymentMethod ||
                            "Not specified"
                        )}

                    </td>

                    <td>

                        <span class="status-badge
                                     status-pending">

                            Request Prepared

                        </span>

                    </td>

                    <td>

                        <a href="orders.html?id=${encodeURIComponent(
                            order.orderId
                        )}"

                           class="table-action-button"

                           title="View order request"

                           aria-label="View order request">

                            <i class="fa-regular fa-eye"></i>

                        </a>

                    </td>

                </tr>

            `).join("");

    }

    /* ==========================================
       INVENTORY ALERTS
    ========================================== */

    function renderInventoryAlerts(catalogue) {

        const container = $("lowStockList");

        if (!container) {
            return;
        }

        const lowStockProducts = catalogue

            .filter(product =>

                getNumber(product.stock) <=
                CONFIG.LOW_STOCK_THRESHOLD

            )

            .sort((a, b) =>

                getNumber(a.stock) -
                getNumber(b.stock)

            );

        if (lowStockProducts.length === 0) {

            container.innerHTML = `

                <div class="empty-state">

                    <i class="fa-solid
                              fa-circle-check"></i>

                    <p>

                        No low-stock alerts in the

                        current catalogue.

                    </p>

                </div>

            `;

            return;

        }

        container.innerHTML = lowStockProducts

            .slice(0, 5)

            .map(product => `

                <div class="inventory-item">

                    <img src="${escapeHTML(
                        getProductImage(product)
                    )}"

                         alt="${escapeHTML(product.name)}"

                         loading="lazy">

                    <div class="inventory-item-details">

                        <h4>

                            ${escapeHTML(product.name)}

                        </h4>

                        <p>

                            ${escapeHTML(
                                getCategoryName(
                                    product.category
                                )
                            )}

                        </p>

                    </div>

                    <span class="inventory-stock">

                        ${getNumber(product.stock)} left

                    </span>

                </div>

            `).join("");

        attachImageFallbacks(container);

    }

    /* ==========================================
       CATEGORY SUMMARY
    ========================================== */

    function renderCategorySummary(catalogue) {

        const container = $("categorySummary");

        if (!container) {
            return;
        }

        const categories =
            getCategoryStatistics(catalogue);

        const totalProducts = catalogue.length;

        container.innerHTML = categories.map(category => {

            const percentage = totalProducts > 0

                ? category.count / totalProducts * 100

                : 0;

            return `

                <a href="products.html?category=${encodeURIComponent(
                    category.id
                )}"

                   class="category-summary-item">

                    <img src="../images/categories/${category.id}.png"

                         alt="${escapeHTML(category.name)}"

                         loading="lazy">

                    <div class="category-summary-info">

                        <h4>

                            ${escapeHTML(category.name)}

                        </h4>

                        <p>

                            ${category.stock} stock units

                        </p>

                        <div class="category-progress">

                            <div class="category-progress-fill"

                                 style="width:${percentage}%;

                                        background:${category.color}">

                            </div>

                        </div>

                    </div>

                    <span class="category-summary-count">

                        ${category.count}

                    </span>

                </a>

            `;

        }).join("");

        attachImageFallbacks(container);

    }

    /* ==========================================
       IMAGE ERROR HANDLING
    ========================================== */

    function attachImageFallbacks(container) {

        container.querySelectorAll("img").forEach(img => {

            img.addEventListener("error", () => {

                img.src = "../images/logo.png";

            }, { once: true });

        });

    }

    /* ==========================================
       SYSTEM STATUS
    ========================================== */

    function renderSystemStatus() {

        setText(
            "backendStatus",
            "Not Connected"
        );

        setText(
            "databaseStatus",
            "Not Connected"
        );

    }

    /* ==========================================
       UPCOMING FEATURES
    ========================================== */

    function initializeUpcomingFeatures() {

        document

            .querySelectorAll("[data-coming-soon]")

            .forEach(button => {

                button.addEventListener("click", () => {

                    const feature =
                        button.dataset.comingSoon;

                    showToast(

                        `${feature} will be implemented ` +

                        "in an upcoming admin module.",

                        "warning"

                    );

                });

            });

    }

    /* ==========================================
       REFRESH DASHBOARD
    ========================================== */

    function refreshDashboard(notify = false) {

        const catalogue = getCatalogue();

        const orders = getOrderRequests();

        renderDashboardDate();

        renderStatistics(catalogue, orders);

        renderRecentOrders(orders);

        renderInventoryAlerts(catalogue);

        renderCategorySummary(catalogue);

        renderNotifications(catalogue, orders);

        renderSystemStatus();

        try {

            renderSalesChart(orders);

            renderCategoryChart(catalogue);

        } catch (error) {

            console.error(
                "Dashboard chart error:",
                error
            );

            showToast(
                "Unable to render dashboard charts.",
                "warning"
            );

        }

        if (notify) {

            showToast(
                "Dashboard data refreshed successfully."
            );

        }

    }

    /* ==========================================
       DASHBOARD EVENTS
    ========================================== */

    function initializeDashboardEvents() {

        $("refreshDashboard")?.addEventListener(

            "click",

            () => refreshDashboard(true)

        );

        $("salesPeriod")?.addEventListener(

            "change",

            () => renderSalesChart(
                getOrderRequests()
            )

        );

        window.addEventListener("storage", event => {

            const relevantKeys = [

                "hh_orders",

                "hh_custom_requests"

            ];

            if (

                event.key === null ||

                relevantKeys.includes(event.key)

            ) {

                refreshDashboard();

            }

        });

        document.addEventListener(

            "visibilitychange",

            () => {

                if (!document.hidden) {

                    refreshDashboard();

                }

            }

        );

    }

    /* ==========================================
       SHARED ADMIN UTILITIES
       Used by upcoming management pages
    ========================================== */

    window.HandmadeAdmin = Object.freeze({

        getCatalogue,

        getCategoryStatistics,

        getCategoryName,

        getProductImage,

        getOrderRequests,

        getOrderQuantity,

        getOrderAmount,

        getCustomizationRequests,

        readStorage,

        writeStorage,

        formatCurrency,

        formatDate,

        escapeHTML,

        getNumber,

        showToast,

        refreshDashboard,

        categories: Object.freeze(

            CONFIG.CATEGORIES.map(
                category => Object.freeze({
                    ...category
                })
            )

        )

    });

    /* ==========================================
       APPLICATION INITIALIZATION
    ========================================== */

    function initializeAdmin() {

        initializeSidebar();

        initializeNotificationPanel();

        initializeUpcomingFeatures();

        const currentPage = document.body.dataset.page;

        if (currentPage === "dashboard") {

            initializeDashboardEvents();

            refreshDashboard();

        }

        console.log(

            "Handmade Heavens Admin initialized:",

            currentPage || "Management Page"

        );

    }

    if (document.readyState === "loading") {

        document.addEventListener(

            "DOMContentLoaded",

            initializeAdmin,

            { once: true }

        );

    } else {

        initializeAdmin();

    }

})();

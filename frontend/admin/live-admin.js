(function () {
    "use strict";

    const api = window.HandmadeAPI;

    async function initializeAdmin() {

        try {

            const response = await api.auth.me();
            const user = response.user || response;

            if (!user.roles?.includes("ADMIN")) {
                window.location.replace("/index.html");
                return;
            }

            document.body.style.visibility = "visible";

            if (location.pathname.endsWith("/admin/index.html") ||
                location.pathname.endsWith("/admin/")) {

                await loadDashboard();
            }

            console.log("ADMIN AUTHENTICATION SUCCESSFUL");

        } catch (error) {

            if (error.status === 401) {

                window.location.replace("/login.html");

            } else {

                document.body.replaceChildren();

                const message = document.createElement("p");

                message.textContent =
                    "Admin connection failed: " + error.message;

                document.body.appendChild(message);
                document.body.style.visibility = "visible";
            }
        }
    }

    async function loadDashboard() {

        const [data, inventory] = await Promise.all([
            api.admin.getDashboard(),
            api.admin.getInventorySummary()
        ]);

        const existing = document.getElementById(
            "liveAdminDashboard"
        );

        if (existing) existing.remove();

        const dashboard = document.createElement("section");

        dashboard.id = "liveAdminDashboard";

        dashboard.style.cssText =
            "padding:24px;margin:20px;border:1px solid #dce7e1;" +
            "border-radius:16px;background:#f7faf8;color:#142d27;";

        const heading = document.createElement("h2");

        heading.textContent = "Live Store Statistics";

        dashboard.appendChild(heading);

        const subtitle = document.createElement("p");

        subtitle.textContent =
            "Connected to Spring Boot and MySQL";

        dashboard.appendChild(subtitle);

        const grid = document.createElement("div");

        grid.style.cssText =
            "display:grid;grid-template-columns:" +
            "repeat(auto-fit,minmax(170px,1fr));gap:16px;margin-top:20px;";

        const metrics = [

            ["Total Products", data.totalProducts],
            ["Categories", data.totalCategories],
            ["Customers", data.totalCustomers],
            ["Total Orders", data.totalOrders],
            ["Pending Orders", data.pendingOrders],
            ["Delivered Orders", data.deliveredOrders],
            ["Available Stock", inventory.availableStock],
            ["Low Stock Variants", inventory.lowStockVariants],
            ["Custom Requests", data.totalCustomizations],
            ["Revenue", Number(data.totalRevenue || 0)
                .toLocaleString("en-IN", {
                    style: "currency",
                    currency: "INR"
                })]
        ];

        metrics.forEach(([label, value]) => {

            const card = document.createElement("div");

            card.style.cssText =
                "background:white;padding:20px;" +
                "border-radius:12px;border:1px solid #e0e7e3;";

            const name = document.createElement("p");

            name.textContent = label;

            const number = document.createElement("h2");

            number.textContent = value ?? "--";

            number.style.color = "#176b55";

            card.append(name, number);
            grid.appendChild(card);
        });

        dashboard.appendChild(grid);

        const refresh = document.createElement("button");

        refresh.textContent = "Refresh Live Statistics";

        refresh.style.cssText =
            "margin-top:20px;padding:12px 20px;" +
            "background:#176b55;color:white;border:0;" +
            "border-radius:8px;cursor:pointer;";

        refresh.addEventListener("click", async () => {

            refresh.disabled = true;

            try {
                await loadDashboard();
            } catch (error) {
                alert(error.message);
            } finally {
                refresh.disabled = false;
            }
        });

        dashboard.appendChild(refresh);

        const container = document.querySelector(
            "main, .main-content, .admin-main"
        ) || document.body;

        container.prepend(dashboard);

        console.log("LIVE ADMIN DASHBOARD LOADED", data);
    }

    window.HandmadeLiveAdmin = Object.freeze({
        loadDashboard,
        logout: async () => {
            await api.auth.logout();
            location.replace("/login.html");
        }
    });

    document.addEventListener(
        "DOMContentLoaded",
        initializeAdmin
    );

})();
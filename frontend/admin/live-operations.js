(function () {
    "use strict";

    const api = window.HandmadeAPI;

    function el(tag, value) {
        const node = document.createElement(tag);

        if (value !== undefined && value !== null) {
            node.textContent = String(value);
        }

        return node;
    }

    function button(label, action) {

        const btn = el("button", label);

        btn.type = "button";

        btn.style.cssText =
            "padding:9px 14px;margin:4px;" +
            "background:#176b55;color:white;" +
            "border:0;border-radius:6px;cursor:pointer;";

        btn.addEventListener("click", async () => {

            btn.disabled = true;

            try {
                await action();
            } catch (error) {
                alert(error.message);
            } finally {
                btn.disabled = false;
            }
        });

        return btn;
    }

    function field(type, value = "") {

        const input = el("input");

        input.type = type;
        input.value = value ?? "";

        input.style.cssText =
            "padding:9px;margin:4px;border:1px solid #ccc;" +
            "border-radius:6px;max-width:100%;";

        return input;
    }

    function select(values, current) {

        const input = el("select");

        input.style.cssText =
            "padding:9px;margin:4px;border:1px solid #ccc;" +
            "border-radius:6px;";

        values.forEach(value => {

            const option = el("option", value);
            option.value = value;
            option.selected = value === current;

            input.appendChild(option);
        });

        return input;
    }

    function card(title) {

        const section = el("section");

        section.style.cssText =
            "padding:20px;margin:15px 0;" +
            "border:1px solid #dce7e1;" +
            "border-radius:12px;background:white;";

        section.appendChild(el("h3", title));

        return section;
    }

    function money(value) {

        return Number(value || 0).toLocaleString(
            "en-IN",
            {
                style: "currency",
                currency: "INR"
            }
        );
    }

    function text(parent, label, value) {

        const row = el("p");

        row.append(
            el("strong", label + ": "),
            document.createTextNode(value ?? "-")
        );

        parent.appendChild(row);
    }

    // =====================================
    // LIVE ORDER MANAGEMENT
    // =====================================

    async function renderOrders(container) {

        const orders = await api.admin.getOrders();

        container.replaceChildren();

        container.appendChild(
            el("h2", "Live Order Management")
        );

        container.appendChild(
            el("p", `${orders.length} database orders`)
        );

        for (const order of orders) {

            const section = card(order.orderNumber);

            text(section, "Customer", order.customerName);
            text(section, "Amount", money(order.totalAmount));
            text(section, "Status", order.orderStatus);
            text(section, "Payment method", order.paymentMethod);

            section.appendChild(
                button("View Details", async () => {

                    const details = await api.admin.getOrder(
                        order.orderNumber
                    );

                    const previous =
                        section.querySelector(".live-order-details");

                    if (previous) previous.remove();

                    const info = el("div");
                    info.className = "live-order-details";

                    for (const item of details.items || []) {

                        text(
                            info,
                            item.productName,
                            `${item.quantity} x ${money(item.unitPrice)}`
                        );
                    }

                    for (const payment of details.payments || []) {

                        text(
                            info,
                            "Payment",
                            payment.paymentStatus
                        );
                    }

                    for (const shipment of details.shipments || []) {

                        text(
                            info,
                            "Shipment",
                            shipment.shipmentStatus
                        );

                        text(
                            info,
                            "Tracking number",
                            shipment.trackingNumber
                        );
                    }

                    section.appendChild(info);
                })
            );

            if (order.orderStatus === "PENDING") {

                section.appendChild(
                    button("Confirm Order", async () => {

                        if (!confirm("Confirm this order?")) return;

                        await api.admin.confirmOrder(
                            order.orderNumber
                        );

                        await renderOrders(container);
                    })
                );
            }

            if (!["CANCELLED", "DELIVERED"].includes(
                order.orderStatus
            )) {

                section.appendChild(
                    button("Manage Shipment", async () => {

                        const details = await api.admin.getOrder(
                            order.orderNumber
                        );

                        const oldPanel =
                            section.querySelector(".shipment-panel");

                        if (oldPanel) oldPanel.remove();

                        const shipment =
                            details.shipments?.[0] || {};

                        const panel = el("div");
                        panel.className = "shipment-panel";

                        const courier = field(
                            "text", shipment.courierName
                        );

                        courier.placeholder = "Courier name";

                        const tracking = field(
                            "text", shipment.trackingNumber
                        );

                        tracking.placeholder = "Tracking number";

                        const expected = field(
                            "date", shipment.expectedDelivery
                        );

                        const status = select(
                            [
                                "PENDING",
                                "PACKED",
                                "SHIPPED",
                                "IN_TRANSIT",
                                "DELIVERED"
                            ],
                            shipment.shipmentStatus || "PENDING"
                        );

                        panel.append(
                            courier,
                            tracking,
                            expected,
                            status,

                            button("Save Shipment", async () => {

                                await api.admin.updateShipment(
                                    order.orderNumber,
                                    {
                                        courierName:
                                            courier.value.trim(),

                                        trackingNumber:
                                            tracking.value.trim(),

                                        expectedDelivery:
                                            expected.value || null,

                                        shipmentStatus:
                                            status.value
                                    }
                                );

                                await renderOrders(container);
                            })
                        );

                        section.appendChild(panel);
                    })
                );
            }

            if (order.orderStatus === "DELIVERED" &&
                order.paymentMethod === "COD") {

                section.appendChild(
                    button("Confirm COD Collection", async () => {

                        const confirmed = confirm(
                            "Confirm only if the actual COD payment " +
                            "has been collected. Continue?"
                        );

                        if (!confirmed) return;

                        await api.admin.confirmCodPayment(
                            order.orderNumber
                        );

                        alert("COD collection recorded");
                        await renderOrders(container);
                    })
                );
            }

            container.appendChild(section);
        }
    }

    // =====================================
    // LIVE CUSTOMER MANAGEMENT
    // =====================================

    async function renderCustomers(container) {

        const customers =
            await api.admin.getCustomers();

        container.replaceChildren();

        container.appendChild(
            el("h2", "Registered Customers")
        );

        container.appendChild(
            el("p", `${customers.length} registered accounts`)
        );

        const search = field("search");
        search.placeholder = "Search customers";

        const results = el("div");

        container.append(search, results);

        function display() {

            results.replaceChildren();

            const keyword = search.value.toLowerCase();

            customers.filter(record => {

                const p = record.profile;

                return `${p.name} ${p.email} ${p.phone}`
                    .toLowerCase()
                    .includes(keyword);

            }).forEach(record => {

                const p = record.profile;
                const section = card(p.name);

                text(section, "Email", p.email);
                text(section, "Phone", p.phone);
                text(section, "Account status", p.accountStatus);
                text(section, "Total orders", record.totalOrders);

                results.appendChild(section);
            });
        }

        search.addEventListener("input", display);
        display();
    }

    // =====================================
    // LIVE CUSTOMIZATION MANAGEMENT
    // =====================================

    async function renderCustomizations(container) {

        const requests =
            await api.admin.getCustomizations();

        container.replaceChildren();

        container.appendChild(
            el("h2", "Live Customization Requests")
        );

        container.appendChild(
            el("p", `${requests.length} requests`)
        );

        for (const request of requests) {

            const section = card(request.requestNumber);

            text(section, "Customer", request.customerName);
            text(section, "Category", request.categoryName);
            text(section, "Design", request.designDescription);
            text(section, "Colour", request.preferredColor);
            text(section, "Size", request.preferredSize);
            text(section, "Measurements", request.measurements);
            text(section, "Quantity", request.quantity);
            text(section, "Occasion", request.occasion);
            text(section, "Budget", money(request.customerBudget));
            text(section, "Status", request.requestStatus);

            const closed = ["COMPLETED", "REJECTED"]
                .includes(request.requestStatus);

            if (!closed) {

                const status = select(
                    [
                        "PENDING",
                        "REVIEWING",
                        "APPROVED",
                        "IN_PROGRESS",
                        "COMPLETED",
                        "REJECTED"
                    ],
                    request.requestStatus
                );

                const quotation = field(
                    "number",
                    request.quotationAmount
                );

                quotation.placeholder = "Quotation amount";
                quotation.min = "0";
                quotation.step = "0.01";

                const date = field(
                    "date",
                    request.estimatedCompletion
                );

                const notes = el("textarea");

                notes.value = request.adminNotes || "";
                notes.placeholder = "Internal administrator notes";
                notes.maxLength = 2000;

                section.append(
                    status,
                    quotation,
                    date,
                    notes,

                    button("Save Request", async () => {

                        const amount = quotation.value === ""
                            ? null
                            : Number(quotation.value);

                        if (amount !== null &&
                            (!Number.isFinite(amount) ||
                            amount < 0)) {

                            throw new Error("Invalid quotation");
                        }

                        await api.admin.updateCustomization(
                            request.requestNumber,
                            {
                                requestStatus: status.value,
                                quotationAmount: amount,
                                estimatedCompletion:
                                    date.value || null,
                                adminNotes: notes.value
                            }
                        );

                        alert("Customization updated");

                        await renderCustomizations(container);
                    })
                );
            }

            container.appendChild(section);
        }
    }

    // =====================================
    // LIVE STORE SETTINGS
    // =====================================

    async function renderSettings(container) {

        const settings = await api.admin.getSettings();

        container.replaceChildren();

        container.appendChild(
            el("h2", "Database Store Settings")
        );

        for (const setting of settings) {

            const section = card(setting.settingKey);

            text(section, "Group", setting.settingGroup);
            text(section, "Description", setting.description);

            const input = el("textarea");

            input.value = setting.valueJson;

            input.style.cssText =
                "width:100%;min-height:80px;padding:10px;" +
                "border:1px solid #ccc;border-radius:6px;";

            section.append(
                input,

                button("Save Setting", async () => {

                    let value;

                    try {
                        value = JSON.parse(input.value);
                    } catch {
                        throw new Error("Invalid JSON value");
                    }

                    await api.admin.updateSetting(
                        setting.settingKey,
                        value
                    );

                    alert("Setting saved to MySQL");

                    await renderSettings(container);
                })
            );

            container.appendChild(section);
        }
    }

    // =====================================
    // INITIALIZE CORRECT ADMIN PAGE
    // =====================================

    async function initialize() {

        let panel;

        try {

            const response = await api.auth.me();
            const user = response.user || response;

            if (!user.roles?.includes("ADMIN")) {
                return;
            }

            panel = el("section");

            panel.id = "liveAdminOperations";

            panel.style.cssText =
                "padding:24px;margin:20px;" +
                "background:#f7faf8;color:#17352d;" +
                "border:1px solid #dce7e1;" +
                "border-radius:12px;";

            const main = document.querySelector(
                "main, .main-content, .admin-main"
            ) || document.body;

            main.prepend(panel);

            const page = location.pathname.split("/").pop();

            switch (page) {

                case "orders.html":
                    await renderOrders(panel);
                    break;

                case "customers.html":
                    await renderCustomers(panel);
                    break;

                case "customizations.html":
                    await renderCustomizations(panel);
                    break;

                case "settings.html":
                    await renderSettings(panel);
                    break;
            }

            console.log("LIVE ADMIN OPERATIONS LOADED");

        } catch (error) {

            console.error(error);

            if (panel) {

                panel.replaceChildren(
                    el("p", "Unable to load live data: " +
                        error.message)
                );
            }
        }
    }

    document.addEventListener(
        "DOMContentLoaded",
        initialize
    );

})();
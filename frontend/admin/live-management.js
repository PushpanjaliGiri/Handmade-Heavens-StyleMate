(function () {
    "use strict";

    const api = window.HandmadeAPI;

    function element(tag, value) {
        const node = document.createElement(tag);

        if (value !== undefined && value !== null) {
            node.textContent = String(value);
        }

        return node;
    }

    function button(label, action) {

        const btn = element("button", label);

        btn.style.cssText =
            "padding:8px 12px;margin:3px;border:0;" +
            "background:#176b55;color:white;" +
            "border-radius:6px;cursor:pointer;";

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

    function field(type, value) {

        const input = element("input");

        input.type = type;
        input.value = value ?? "";

        input.style.cssText =
            "padding:8px;border:1px solid #ccc;" +
            "border-radius:6px;width:100%;";

        return input;
    }

    function table(headers) {

        const wrapper = element("div");

        wrapper.style.overflowX = "auto";

        const tbl = element("table");

        tbl.style.cssText =
            "width:100%;border-collapse:collapse;" +
            "background:white;color:#17352d;";

        const head = element("thead");
        const row = element("tr");

        headers.forEach(label => {

            const th = element("th", label);

            th.style.cssText =
                "padding:12px;background:#e8f1ec;" +
                "text-align:left;";

            row.appendChild(th);
        });

        head.appendChild(row);

        const body = element("tbody");

        tbl.append(head, body);
        wrapper.appendChild(tbl);

        return { wrapper, body };
    }

    function addRow(body, values) {

        const row = element("tr");

        values.forEach(value => {

            const cell = element("td");

            cell.style.cssText =
                "padding:12px;border-bottom:1px solid #ddd;";

            if (value instanceof Node) {
                cell.appendChild(value);
            } else {
                cell.textContent = value ?? "-";
            }

            row.appendChild(cell);
        });

        body.appendChild(row);
    }

    const active = value =>
        value === true || value === 1 || value === "1";

    // =====================================
    // LIVE PRODUCT MANAGEMENT
    // =====================================

    async function renderProducts(container) {

        const products = await api.admin.getProducts();

        container.replaceChildren();

        container.appendChild(
            element("h2", "Live Product Management")
        );

        container.appendChild(
            element("p", `${products.length} database products`)
        );

        const search = field("search", "");
        search.placeholder = "Search products...";

        container.appendChild(search);

        const result = table([
            "Product Code",
            "Product Name",
            "Category",
            "Price",
            "Original Price",
            "Status",
            "Actions"
        ]);

        container.appendChild(result.wrapper);

        function renderRows(keyword = "") {

            result.body.replaceChildren();

            products.filter(p =>
                `${p.productName} ${p.productCode}`
                    .toLowerCase()
                    .includes(keyword.toLowerCase())
            ).forEach(p => {

                const price = field("number", p.price);
                price.min = "0.01";
                price.step = "0.01";

                const original = field(
                    "number",
                    p.originalPrice
                );

                original.min = "0.01";
                original.step = "0.01";

                const actions = element("div");

                actions.appendChild(
                    button("Save Price", async () => {

                        const sellingPrice = Number(price.value);

                        const originalPrice =
                            original.value === ""
                                ? null
                                : Number(original.value);

                        if (!Number.isFinite(sellingPrice) ||
                            sellingPrice <= 0) {

                            throw new Error("Invalid selling price");
                        }

                        if (originalPrice !== null &&
                            (!Number.isFinite(originalPrice) ||
                            originalPrice < sellingPrice)) {

                            throw new Error(
                                "Original price must be at least selling price"
                            );
                        }

                        await api.admin.updateProduct(
                            p.productId,
                            {
                                productCode: p.productCode,
                                categoryId: p.categoryId,
                                productName: p.productName,
                                description: p.description,
                                price: sellingPrice,
                                originalPrice,
                                imageUrl: p.imageUrl,
                                badge: p.badge,
                                collectionName: p.collectionName,
                                featured: active(p.featured),
                                customizable: active(p.customizable),
                                tryOnEnabled: active(p.tryOnEnabled),
                                active: active(p.active)
                            }
                        );

                        alert("Product price saved");

                        await renderProducts(container);
                    })
                );

                actions.appendChild(
                    button(
                        active(p.active)
                            ? "Deactivate"
                            : "Activate",

                        async () => {

                            if (!confirm(
                                "Change this product's availability?"
                            )) return;

                            await api.admin.updateProductStatus(
                                p.productId,
                                !active(p.active)
                            );

                            await renderProducts(container);
                        }
                    )
                );

                addRow(result.body, [
                    p.productCode,
                    p.productName,
                    p.categoryName,
                    price,
                    original,
                    active(p.active) ? "Active" : "Inactive",
                    actions
                ]);
            });
        }

        search.addEventListener("input", () => {
            renderRows(search.value);
        });

        renderRows();
    }

    // =====================================
    // LIVE INVENTORY MANAGEMENT
    // =====================================

    async function renderInventory(container) {

        const records = await api.admin.getInventory();

        container.replaceChildren();

        container.appendChild(
            element("h2", "Live Inventory Management")
        );

        container.appendChild(
            element("p", `${records.length} inventory records`)
        );

        const search = field("search", "");
        search.placeholder = "Search product or SKU";

        container.appendChild(search);

        const result = table([
            "Product",
            "SKU",
            "Size",
            "Stock",
            "Reserved",
            "Available",
            "Low Stock Threshold",
            "Action"
        ]);

        container.appendChild(result.wrapper);

        function renderRows(keyword = "") {

            result.body.replaceChildren();

            records.filter(item =>
                `${item.productName} ${item.sku}`
                    .toLowerCase()
                    .includes(keyword.toLowerCase())
            ).forEach(item => {

                const stock = field(
                    "number",
                    item.stockQuantity
                );

                stock.min = item.reservedQuantity;
                stock.step = "1";

                const threshold = field(
                    "number",
                    item.lowStockThreshold
                );

                threshold.min = "0";
                threshold.step = "1";

                const save = button(
                    "Save Stock",
                    async () => {

                        const stockQuantity =
                            Number(stock.value);

                        const lowStockThreshold =
                            Number(threshold.value);

                        if (stock.value === "" ||
                            threshold.value === "" ||
                            !Number.isInteger(stockQuantity) ||
                            !Number.isInteger(lowStockThreshold) ||
                            stockQuantity < item.reservedQuantity ||
                            lowStockThreshold < 0) {

                            throw new Error(
                                "Invalid inventory values"
                            );
                        }

                        await api.admin.updateInventory(
                            item.variantId,
                            {
                                stockQuantity,
                                lowStockThreshold
                            }
                        );

                        alert("Inventory updated successfully");

                        await renderInventory(container);
                    }
                );

                addRow(result.body, [
                    item.productName,
                    item.sku,
                    item.size,
                    stock,
                    item.reservedQuantity,
                    item.availableQuantity,
                    threshold,
                    save
                ]);
            });
        }

        search.addEventListener("input", () => {
            renderRows(search.value);
        });

        renderRows();
    }

    // =====================================
    // INITIALIZE ADMIN MANAGEMENT
    // =====================================

    async function initialize() {

        try {

            const response = await api.auth.me();
            const user = response.user || response;

            if (!user.roles?.includes("ADMIN")) {
                return;
            }

            const panel = element("section");

            panel.id = "liveManagementPanel";

            panel.style.cssText =
                "padding:24px;margin:20px;" +
                "background:#f7faf8;color:#17352d;" +
                "border:1px solid #ddd;border-radius:12px;";

            const navigation = element("div");
            const content = element("div");

            navigation.append(
                button("Manage Products", () =>
                    renderProducts(content)
                ),

                button("Manage Inventory", () =>
                    renderInventory(content)
                )
            );

            panel.append(navigation, content);

            const main = document.querySelector(
                "main, .main-content, .admin-main"
            ) || document.body;

            main.prepend(panel);

            await renderProducts(content);

        } catch (error) {

            console.error(
                "Admin management error:", error.message
            );
        }
    }

    document.addEventListener(
        "DOMContentLoaded",
        initialize
    );

})();
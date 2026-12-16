(function () {
    "use strict";

    const api = window.HandmadeAPI;
    const root = document.getElementById("liveCustomerRoot");

    function el(tag, value) {
        const node = document.createElement(tag);

        if (value !== undefined && value !== null) {
            node.textContent = String(value);
        }

        return node;
    }

    function money(value) {
        return Number(value || 0).toLocaleString("en-IN", {
            style: "currency",
            currency: "INR"
        });
    }

    function button(label, action) {

        const btn = el("button", label);
        btn.type = "button";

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

    function link(label, href) {

        const node = el("a", label);
        node.href = href;
        node.className = "action-link";

        return node;
    }

    function card(title) {

        const section = el("section");
        section.className = "live-card";
        section.appendChild(el("h3", title));

        return section;
    }

    function productImage(item) {

        const img = el("img");

        img.src = item.image ||
            item.fallbackImage ||
            "/images/logo.png";

        img.alt = item.name || "Product";
        img.className = "product-image";

        img.addEventListener("error", () => {
            img.src = "/images/logo.png";
        }, { once: true });

        return img;
    }

    function empty(message) {

        root.replaceChildren(
            el("h2", message),
            link("Continue Shopping", "/shop.html")
        );
    }

    // ====================================
    // LIVE SHOPPING CART
    // ====================================

    async function renderCart() {

        const cart = await api.cart.get();

        root.replaceChildren(
            el("h1", "Your Shopping Cart")
        );

        if (cart.empty || !cart.items?.length) {
            empty("Your cart is empty");
            return;
        }

        for (const item of cart.items) {

            const section = card(item.name);

            const quantity = el("input");
            quantity.type = "number";
            quantity.min = "1";
            quantity.max = String(
                Math.min(100, item.availableQuantity)
            );

            quantity.value = item.quantity;

            section.append(

                productImage(item),

                el("p", "Size: " + item.size),

                el("p", "Colour: " + item.color),

                el("p", "Unit Price: " + money(item.price)),

                el("p", "Available: " + item.availableQuantity),

                el("strong", "Total: " + money(item.total)),

                el("p", item.canCheckout
                    ? "Available for purchase"
                    : "Unavailable - please review quantity"),

                quantity,

                button("Update Quantity", async () => {

                    const value = Number(quantity.value);

                    if (!Number.isInteger(value) ||
                        value < 1 ||
                        value > 100 ||
                        value > item.availableQuantity) {

                        throw new Error("Invalid quantity");
                    }

                    await api.cart.update(
                        item.cartItemId,
                        value
                    );

                    await renderCart();
                }),

                button("Remove", async () => {

                    if (!confirm("Remove this product?")) {
                        return;
                    }

                    await api.cart.remove(item.cartItemId);

                    await renderCart();
                })
            );

            root.appendChild(section);
        }

        const summary = card("Cart Summary");

        summary.append(

            el("p", "Items: " + cart.totalQuantity),

            el("p", "Original Price: " +
                money(cart.originalPrice)),

            el("p", "Discount: " + money(cart.discount)),

            el("h2", "Subtotal: " + money(cart.subtotal)),

            el("p", "Delivery charges calculated at checkout."),

            button("Clear Cart", async () => {

                if (!confirm("Clear all cart items?")) {
                    return;
                }

                await api.cart.clear();

                await renderCart();
            })
        );

        if (cart.canCheckout) {

            summary.appendChild(
                link("Proceed to Checkout", "/checkout.html")
            );

        } else {

            summary.appendChild(
                el("p", "Review unavailable products before checkout.")
            );
        }

        summary.appendChild(
            link("Continue Shopping", "/shop.html")
        );

        root.appendChild(summary);
    }

    // ====================================
    // LIVE WISHLIST
    // ====================================

    async function renderWishlist() {

        const items = await api.wishlist.getAll();

        root.replaceChildren(
            el("h1", "Your Wishlist")
        );

        if (!items.length) {
            empty("Your wishlist is empty");
            return;
        }

        for (const item of items) {

            const section = card(item.name);

            section.append(

                productImage(item),

                el("p", item.categoryName),

                el("h3", money(item.price)),

                el("p", item.inStock
                    ? "In Stock"
                    : "Out of Stock"),

                link(
                    "View Product",
                    "/product.html?id=" +
                    encodeURIComponent(item.id)
                ),

                button("Select Variant", async () => {

                    const variants =
                        await api.products.getVariants(item.id);

                    const available = variants.filter(
                        v => v.availableQuantity > 0
                    );

                    if (!available.length) {
                        throw new Error("Product unavailable");
                    }

                    const old = section.querySelector(
                        ".variant-picker"
                    );

                    if (old) old.remove();

                    const picker = el("div");
                    picker.className = "variant-picker";

                    const select = el("select");

                    available.forEach(v => {

                        const option = el(
                            "option",
                            `${v.size} / ${v.color} - ${money(v.finalPrice)}`
                        );

                        option.value = v.variantId;

                        select.appendChild(option);
                    });

                    picker.append(

                        select,

                        button("Add to Cart", async () => {

                            await api.cart.add(
                                Number(select.value),
                                1
                            );

                            alert("Product added to cart");
                        })
                    );

                    section.appendChild(picker);
                }),

                button("Remove", async () => {

                    await api.wishlist.remove(item.id);

                    await renderWishlist();
                })
            );

            root.appendChild(section);
        }

        root.appendChild(
            button("Clear Wishlist", async () => {

                if (!confirm("Clear your wishlist?")) {
                    return;
                }

                await api.wishlist.clear();

                await renderWishlist();
            })
        );
    }

    // ====================================
    // REAL CUSTOMER ORDER HISTORY
    // ====================================

    async function renderOrders() {

        const orders = await api.orders.getAll();

        root.replaceChildren(
            el("h1", "My Orders")
        );

        if (!orders.length) {
            empty("You have not placed any orders");
            return;
        }

        for (const order of orders) {

            const section = card(order.orderNumber);

            section.append(

                el("p", "Status: " + order.orderStatus),

                el("p", "Payment Method: " + order.paymentMethod),

                el("p", "Placed: " +
                    new Date(order.createdAt).toLocaleString()),

                el("h3", "Total: " + money(order.totalAmount))
            );

            for (const item of order.items || []) {

                section.appendChild(
                    el("p",
                        `${item.productName} x ${item.quantity}` +
                        ` - ${money(item.totalPrice)}`
                    )
                );
            }

            section.appendChild(
                button("Track Order", async () => {

                    const [history, shipments, payments] =
                        await Promise.all([

                            api.orders.getHistory(order.orderNumber),

                            api.orders.getShipments(order.orderNumber),

                            api.orders.getPayments(order.orderNumber)
                        ]);

                    const old = section.querySelector(
                        ".tracking-details"
                    );

                    if (old) old.remove();

                    const details = el("div");
                    details.className = "tracking-details";

                    details.appendChild(
                        el("h3", "Order Tracking")
                    );

                    for (const event of history) {

                        details.appendChild(
                            el("p",
                                event.newStatus + " - " +
                                new Date(event.createdAt)
                                    .toLocaleString()
                            )
                        );
                    }

                    for (const shipment of shipments) {

                        details.append(

                            el("p", "Shipment: " +
                                shipment.shipmentStatus),

                            el("p", "Courier: " +
                                (shipment.courierName || "Not assigned")),

                            el("p", "Tracking: " +
                                (shipment.trackingNumber || "Not available")),

                            el("p", "Expected delivery: " +
                                (shipment.expectedDelivery || "Not assigned"))
                        );
                    }

                    for (const payment of payments) {

                        details.appendChild(
                            el("p",
                                "Payment Status: " +
                                payment.paymentStatus
                            )
                        );
                    }

                    section.appendChild(details);
                })
            );

            if (["PENDING", "CONFIRMED"].includes(
                order.orderStatus
            ) && order.paymentMethod === "COD") {

                section.appendChild(
                    button("Cancel Order", async () => {

                        if (!confirm(
                            "Are you sure you want to cancel this order?"
                        )) return;

                        await api.orders.cancel(order.orderNumber);

                        await renderOrders();
                    })
                );
            }

            root.appendChild(section);
        }
    }

    // ====================================
    // INITIALIZE CUSTOMER PAGE
    // ====================================

    async function initialize() {

        try {

            await api.auth.me();

            const page = location.pathname.split("/").pop();

            switch (page) {

                case "cart.html":
                    await renderCart();
                    break;

                case "wishlist.html":
                    await renderWishlist();
                    break;

                case "orders.html":
                    await renderOrders();
                    break;
            }

            console.log("LIVE CUSTOMER PAGE READY");

        } catch (error) {

            if (error.status === 401) {

                location.replace("/login.html");

                return;
            }

            root.replaceChildren(
                el("h2", "Unable to load your information"),
                el("p", error.message),
                button("Try Again", initialize)
            );
        }
    }

    document.addEventListener(
        "DOMContentLoaded",
        initialize
    );

})();
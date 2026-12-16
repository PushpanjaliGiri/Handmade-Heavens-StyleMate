(function () {
    "use strict";

    const api = window.HandmadeAPI;

    let selectedAddress = null;
    let summary = null;
    let placingOrder = false;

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

        btn.style.cssText =
            "padding:12px 20px;background:#176b55;" +
            "color:white;border:0;border-radius:8px;" +
            "margin:8px 0;cursor:pointer;";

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

    function field(label, name, required = true) {

        const wrapper = el("label", label);

        wrapper.style.cssText =
            "display:block;margin:12px 0;";

        const input = el("input");

        input.name = name;
        input.required = required;

        input.style.cssText =
            "display:block;width:100%;padding:12px;" +
            "border:1px solid #ccc;border-radius:8px;" +
            "margin-top:6px;box-sizing:border-box;";

        wrapper.appendChild(input);

        return wrapper;
    }

    function section(title) {

        const node = el("section");

        node.style.cssText =
            "background:white;padding:24px;" +
            "border:1px solid #dce7e1;" +
            "border-radius:14px;margin:18px 0;";

        node.appendChild(el("h2", title));

        return node;
    }

    function line(parent, label, value) {

        const row = el("div");

        row.style.cssText =
            "display:flex;justify-content:space-between;" +
            "gap:16px;padding:10px 0;" +
            "border-bottom:1px solid #eee;";

        row.append(
            el("span", label),
            el("strong", value)
        );

        parent.appendChild(row);
    }

    // ====================================
    // ADD NEW DELIVERY ADDRESS
    // ====================================

    function showAddressForm(container, onSaved) {

        const old = document.getElementById(
            "liveAddressForm"
        );

        if (old) {
            old.remove();
            return;
        }

        const form = el("form");

        form.id = "liveAddressForm";

        form.append(

            field("Recipient Name", "recipientName"),

            field("Mobile Number", "phone"),

            field("Alternate Mobile", "alternatePhone", false),

            field("House Number", "houseNumber", false),

            field("Street Address", "streetAddress"),

            field("Landmark", "landmark", false),

            field("City", "city"),

            field("District", "district", false),

            field("State", "state"),

            field("PIN Code", "pincode")
        );

        const type = el("select");

        type.name = "addressType";

        ["HOME", "OFFICE", "OTHER"].forEach(value => {

            const option = el("option", value);
            option.value = value;

            type.appendChild(option);
        });

        const typeLabel = el("label", "Address Type ");
        typeLabel.appendChild(type);

        const save = el("button", "Save Delivery Address");

        save.type = "submit";

        save.style.cssText =
            "display:block;margin-top:15px;padding:12px;" +
            "background:#176b55;color:white;" +
            "border:0;border-radius:8px;";

        form.append(typeLabel, save);

        form.addEventListener("submit", async event => {

            event.preventDefault();

            save.disabled = true;

            try {

                const data = Object.fromEntries(
                    new FormData(form)
                );

                Object.keys(data).forEach(key => {
                    data[key] = data[key].trim();
                });

                data.country = "India";
                data.isDefault = true;

                const address =
                    await api.customers.addAddress(data);

                selectedAddress = address.addressId;

                form.remove();

                await onSaved();

            } catch (error) {

                alert(error.message);

            } finally {

                save.disabled = false;
            }
        });

        container.appendChild(form);
    }

    // ====================================
    // SAVED DELIVERY ADDRESSES
    // ====================================

    async function renderAddresses(container, totals) {

        container.replaceChildren(
            el("h2", "Delivery Address")
        );

        const addresses =
            await api.customers.getAddresses();

        if (!addresses.some(
            address => address.addressId === selectedAddress
        )) {
            selectedAddress = null;
        }

        if (!selectedAddress && addresses.length) {

            selectedAddress = (
                addresses.find(address => address.isDefault)
                || addresses[0]
            ).addressId;
        }

        if (!addresses.length) {

            container.appendChild(
                el("p", "Please add a delivery address.")
            );
        }

        addresses.forEach(address => {

            const label = el("label");

            label.style.cssText =
                "display:block;padding:18px;margin:12px 0;" +
                "border:1px solid #ccc;border-radius:8px;" +
                "cursor:pointer;";

            const radio = el("input");

            radio.type = "radio";
            radio.name = "deliveryAddress";

            radio.checked =
                selectedAddress === address.addressId;

            radio.addEventListener("change", async () => {

                selectedAddress = address.addressId;

                await renderSummary(totals);
            });

            label.append(

                radio,

                el("strong",
                    " " + address.addressType +
                    (address.isDefault ? " - Default" : "")
                ),

                el("p", address.recipientName),

                el("p", [
                    address.houseNumber,
                    address.streetAddress,
                    address.city,
                    address.state,
                    address.pincode
                ].filter(Boolean).join(", ")),

                el("p", address.phone)
            );

            container.appendChild(label);
        });

        container.appendChild(
            button("+ Add New Address", async () => {

                showAddressForm(container, async () => {

                    await renderAddresses(container, totals);
                });
            })
        );

        await renderSummary(totals);
    }

    // ====================================
    // LIVE CHECKOUT SUMMARY
    // ====================================

    async function renderSummary(container) {

        summary = null;

        container.replaceChildren(
            el("h2", "Order Summary")
        );

        if (!selectedAddress) {

            container.appendChild(
                el("p", "Select a delivery address first.")
            );

            return;
        }

        const addressId = selectedAddress;

        container.appendChild(
            el("p", "Calculating your order...")
        );

        try {

            const result = await api.checkout.summary({
                addressId
            });

            if (addressId !== selectedAddress) return;

            summary = result;

            container.replaceChildren(
                el("h2", "Order Summary")
            );

            for (const item of summary.items) {

                line(
                    container,
                    `${item.name} x ${item.quantity}`,
                    money(item.total)
                );
            }

            line(container, "Subtotal", money(summary.subtotal));

            line(container, "Discount",
                "-" + money(summary.discount));

            line(container, "Delivery",
                money(summary.shippingCharge));

            line(container, "Total Amount",
                money(summary.totalAmount));

            container.appendChild(
                el("h3", "Payment Method")
            );

            container.appendChild(
                el("p", "Cash on Delivery (COD)")
            );

            const notes = el("textarea");

            notes.placeholder =
                "Order instructions (optional)";

            notes.maxLength = 1000;

            notes.style.cssText =
                "width:100%;padding:12px;" +
                "min-height:80px;border:1px solid #ccc;";

            container.appendChild(notes);

            const consentLabel = el("label");

            const consent = el("input");
            consent.type = "checkbox";

            consentLabel.append(
                consent,
                document.createTextNode(
                    " I confirm my delivery details and order."
                )
            );

            container.appendChild(consentLabel);

            // PLACE REAL ORDER

            const placeButton = button(
                "Place COD Order",
                async () => {

                    if (placingOrder) return;

                    if (!consent.checked) {
                        throw new Error(
                            "Please confirm your order."
                        );
                    }

                    if (addressId !== selectedAddress) {
                        throw new Error(
                            "Please review the updated order summary."
                        );
                    }

                    placingOrder = true;

                    try {

                        const order =
                            await api.orders.place({

                                addressId,

                                paymentMethod: "COD",

                                customerNotes:
                                    notes.value.trim(),

                                consent: true
                            });

                        showConfirmation(container, order);

                        if (window.HandmadeShopping) {
                            HandmadeShopping.refreshCounters();
                        }

                    } catch (error) {

                        if (!error.status ||
                            error.status >= 500) {

                            container.replaceChildren(
                                el("h2", "Check Your Order"),
                                el("p",
                                    "Order confirmation could not be received. " +
                                    "Check My Orders before trying again."
                                )
                            );

                            const link = el("a", "View My Orders");
                            link.href = "/orders.html";

                            container.appendChild(link);

                        } else {

                            throw error;
                        }

                    } finally {

                        placingOrder = false;
                    }
                }
            );

            container.appendChild(placeButton);

        } catch (error) {

            if (addressId !== selectedAddress) return;

            container.replaceChildren(
                el("h2", "Order Summary"),
                el("p", error.message)
            );

            const link = el("a", "Return to Cart");
            link.href = "/cart.html";

            container.appendChild(link);
        }
    }

    // ====================================
    // ORDER CONFIRMATION
    // ====================================

    function showConfirmation(container, order) {

        container.replaceChildren();

        container.append(

            el("h2", "Order Placed Successfully!"),

            el("p", "Order Number: " + order.orderNumber),

            el("p", "Total: " + money(order.totalAmount)),

            el("p", "Payment: Cash on Delivery"),

            el("p", "Status: " + order.orderStatus),

            button("View My Orders", async () => {
                location.href = "/orders.html";
            }),

            button("Continue Shopping", async () => {
                location.href = "/shop.html";
            })
        );
    }

    // ====================================
    // INITIALIZE CHECKOUT
    // ====================================

    async function initialize() {

        const root = document.getElementById(
            "liveCheckoutRoot"
        );

        if (!root) return;

        try {

            await api.auth.me();

            const cart = await api.cart.get();

            if (cart.empty || cart.totalQuantity === 0) {

                root.replaceChildren(
                    el("h2", "Your Cart Is Empty"),
                    button("Continue Shopping", async () => {
                        location.href = "/shop.html";
                    })
                );

                return;
            }

            if (!cart.canCheckout) {

                throw new Error(
                    "Some products are unavailable. Review your cart."
                );
            }

            const addresses = section("Delivery Address");
            const totals = section("Order Summary");

            root.replaceChildren(addresses, totals);

            await renderAddresses(addresses, totals);

            console.log("LIVE CHECKOUT READY");

        } catch (error) {

            if (error.status === 401) {

                location.replace("/login.html");

                return;
            }

            root.replaceChildren(
                el("p", error.message),
                button("Return to Cart", async () => {
                    location.href = "/cart.html";
                })
            );
        }
    }

    document.addEventListener(
        "DOMContentLoaded",
        initialize
    );

})();
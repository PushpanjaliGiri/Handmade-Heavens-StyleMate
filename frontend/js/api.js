
(function () {
    "use strict";

    const BASE_URL = "http://127.0.0.1:8000/api";

    let csrfToken = null;

    // =====================================
    // CSRF SECURITY
    // =====================================

    async function getCsrfToken() {
        const response = await fetch(
            `${BASE_URL}/auth/csrf`,
            {
                credentials: "include",
                cache: "no-store"
            }
        );

        if (!response.ok) {
            throw new Error(
                "Unable to initialize security session"
            );
        }

        csrfToken = await response.json();

        return csrfToken;
    }

    // =====================================
    // CENTRAL API REQUEST
    // =====================================

    async function request(
        endpoint,
        method = "GET",
        body = null
    ) {
        const controller = new AbortController();

        const timeout = setTimeout(
            () => controller.abort(),
            15000
        );

        try {

            const headers = {
                "Accept": "application/json"
            };

            const mutation = ![
                "GET",
                "HEAD",
                "OPTIONS"
            ].includes(method);

            if (mutation) {

                const csrf = await getCsrfToken();

                headers[csrf.headerName] =
                    csrf.token;
            }

            const options = {
                method,
                credentials: "include",
                headers,
                signal: controller.signal
            };

            if (body !== null) {

                headers["Content-Type"] =
                    "application/json";

                options.body = JSON.stringify(body);
            }

            const response = await fetch(
                `${BASE_URL}${endpoint}`,
                options
            );

            const raw = await response.text();

            let data = null;

            if (raw) {
                try {
                    data = JSON.parse(raw);
                } catch {
                    data = raw;
                }
            }

            if (!response.ok) {

                const messages = {
                    400: "Invalid request details.",
                    401: "Please login to continue.",
                    403: "Access denied.",
                    404: "Requested information not found.",
                    409: "Request conflicts with current data.",
                    500: "Server error. Please try again."
                };

                const error = new Error(
                    data?.message ||
                    messages[response.status] ||
                    "Request failed."
                );

                error.status = response.status;
                error.data = data;

                throw error;
            }

            return data;

        } catch (error) {

            if (error.name === "AbortError") {
                throw new Error(
                    "Request timed out."
                );
            }

            if (error instanceof TypeError) {
                throw new Error(
                    "Cannot connect to the backend. Check port 8000."
                );
            }

            throw error;

        } finally {

            clearTimeout(timeout);
        }
    }

    const encode = encodeURIComponent;

    // =====================================
    // AUTHENTICATION
    // =====================================

    const auth = {

        register: data =>
            request("/auth/register", "POST", data),

        login: async data => {

            const result = await request(
                "/auth/login",
                "POST",
                data
            );

            csrfToken = null;

            return result;
        },

        logout: async () => {

            const result = await request(
                "/auth/logout",
                "POST"
            );

            csrfToken = null;

            return result;
        },

        me: () =>
            request("/auth/me"),

        getCurrentUser: () =>
            request("/auth/me"),

        forgotPassword: async () => {
            throw new Error(
                "Password recovery is not enabled yet."
            );
        },

        resetPassword: async () => {
            throw new Error(
                "Password recovery is not enabled yet."
            );
        }
    };

    // =====================================
    // PRODUCTS
    // =====================================

    const products = {

        getAll: (filters = {}) => {

            const params = new URLSearchParams();

            Object.entries(filters).forEach(
                ([key, value]) => {

                    if (
                        value !== null &&
                        value !== undefined &&
                        value !== "" &&
                        value !== "all"
                    ) {
                        params.set(key, value);
                    }
                }
            );

            const query = params.toString();

            return request(
                `/products${query ? "?" + query : ""}`
            );
        },

        getById: id =>
            request(`/products/${encode(id)}`),

        getByCode: code =>
            request(`/products/${encode(code)}`),

        getFeatured: () =>
            request("/products/featured"),

        getByCategory: category =>
            request(
                `/products/category/${encode(category)}`
            ),

        search: keyword =>
            request(
                `/products/search?keyword=${encode(keyword)}`
            ),

        getCustomizable: () =>
            request("/products/customizable"),

        getVariants: code =>
            request(
                `/products/${encode(code)}/variants`
            ),

        getStock: code =>
            request(
                `/products/${encode(code)}/stock`
            ),

        getVariant: variantId =>
            request(
                `/products/variants/${encode(variantId)}`
            ),

        checkAvailability: (variantId, quantity) =>
            request(
                `/products/variants/${encode(variantId)}` +
                `/availability?quantity=${encode(quantity)}`
            )
    };

    // =====================================
    // CATEGORIES
    // =====================================

    const categories = {

        getAll: () =>
            request("/categories"),

        getBySlug: slug =>
            request(
                `/categories/${encode(slug)}`
            )
    };

    // =====================================
    // SHOPPING CART
    // =====================================

    const cart = {

        get: () =>
            request("/cart"),

        getAll: () =>
            request("/cart"),

        add: (variantId, quantity = 1) =>
            request(
                "/cart/items",
                "POST",
                typeof variantId === "object"
                    ? variantId
                    : { variantId, quantity }
            ),

        update: (cartItemId, quantity) =>
            request(
                `/cart/items/${encode(cartItemId)}`,
                "PATCH",
                typeof quantity === "object"
                    ? quantity
                    : { quantity }
            ),

        remove: cartItemId =>
            request(
                `/cart/items/${encode(cartItemId)}`,
                "DELETE"
            ),

        clear: () =>
            request("/cart", "DELETE")
    };

    // =====================================
    // WISHLIST
    // =====================================

    const wishlist = {

        getAll: () =>
            request("/wishlist"),

        get: () =>
            request("/wishlist"),

        add: productCode =>
            request(
                "/wishlist/items",
                "POST",
                typeof productCode === "object"
                    ? productCode
                    : { productCode }
            ),

        remove: productCode =>
            request(
                `/wishlist/items/${encode(productCode)}`,
                "DELETE"
            ),

        removeById: wishlistItemId =>
            request(
                `/wishlist/items/id/${encode(wishlistItemId)}`,
                "DELETE"
            ),

        check: productCode =>
            request(
                `/wishlist/check/${encode(productCode)}`
            ),

        count: () =>
            request("/wishlist/count"),

        clear: () =>
            request("/wishlist", "DELETE")
    };

    // =====================================
    // CUSTOMER PROFILE
    // =====================================

    const customers = {

        getProfile: () =>
            request("/customers/profile"),

        updateProfile: data =>
            request(
                "/customers/profile",
                "PATCH",
                data
            ),

        getAddresses: () =>
            request("/customers/addresses"),

        getAddress: addressId =>
            request(
                `/customers/addresses/${encode(addressId)}`
            ),

        addAddress: data =>
            request(
                "/customers/addresses",
                "POST",
                data
            ),

        updateAddress: (addressId, data) =>
            request(
                `/customers/addresses/${encode(addressId)}`,
                "PATCH",
                data
            ),

        deleteAddress: addressId =>
            request(
                `/customers/addresses/${encode(addressId)}`,
                "DELETE"
            ),

        getDefaultAddress: () =>
            request("/customers/addresses/default"),

        setDefaultAddress: addressId =>
            request(
                `/customers/addresses/${encode(addressId)}/default`,
                "PATCH"
            )
    };

    // =====================================
    // CHECKOUT
    // =====================================

    const checkout = {

        summary: data =>
            request(
                "/checkout/summary",
                "POST",
                typeof data === "object"
                    ? data
                    : { addressId: data }
            )
    };

    // =====================================
    // ORDER MANAGEMENT
    // =====================================

    const orders = {

        getAll: () =>
            request("/orders"),

        place: data =>
            request("/orders", "POST", data),

        create: data =>
            request("/orders", "POST", data),

        getById: number =>
            request(`/orders/${encode(number)}`),

        cancel: number =>
            request(
                `/orders/${encode(number)}/cancel`,
                "POST"
            ),

        getHistory: number =>
            request(
                `/orders/${encode(number)}/history`
            ),

        getPayments: number =>
            request(
                `/orders/${encode(number)}/payments`
            ),

        getShipments: number =>
            request(
                `/orders/${encode(number)}/shipments`
            )
    };

    // =====================================
    // CUSTOMIZATION
    // =====================================

    const customizations = {

        create: data =>
            request(
                "/customizations",
                "POST",
                data
            ),

        getAll: () =>
            request("/customizations"),

        getById: number =>
            request(
                `/customizations/${encode(number)}`
            )
    };

    // =====================================
    // ADMIN MANAGEMENT
    // =====================================

    const admin = {

        getDashboard: () =>
            request("/admin/dashboard"),

        getCustomers: () =>
            request("/admin/customers"),

        getCustomer: id =>
            request(
                `/admin/customers/${encode(id)}`
            ),

        getProducts: () =>
            request("/admin/products"),

        createProduct: data =>
            request(
                "/admin/products",
                "POST",
                data
            ),

        updateProduct: (id, data) =>
            request(
                `/admin/products/${encode(id)}`,
                "PUT",
                data
            ),

        updateProductStatus: (id, active) =>
            request(
                `/admin/products/${encode(id)}/status`,
                "PATCH",
                { active }
            ),

        getInventory: () =>
            request("/admin/inventory"),

        getInventorySummary: () =>
            request("/admin/inventory/summary"),

        updateInventory: (id, data) =>
            request(
                `/admin/inventory/${encode(id)}`,
                "PATCH",
                data
            ),

        getOrders: status =>
            request(
                "/admin/orders" +
                (status
                    ? `?status=${encode(status)}`
                    : "")
            ),

        getOrder: number =>
            request(
                `/admin/orders/${encode(number)}`
            ),

        confirmOrder: number =>
            request(
                `/admin/orders/${encode(number)}/confirm`,
                "PATCH"
            ),

        updateShipment: (number, data) =>
            request(
                `/admin/orders/${encode(number)}/shipment`,
                "PATCH",
                data
            ),

        confirmCodPayment: number =>
            request(
                `/admin/orders/${encode(number)}/payment/confirm-cod`,
                "POST"
            ),

        getCustomizations: () =>
            request("/admin/customizations"),

        updateCustomization: (number, data) =>
            request(
                `/admin/customizations/${encode(number)}`,
                "PATCH",
                data
            ),

        getSettings: () =>
            request("/admin/settings"),

        updateSetting: (key, value) =>
            request(
                `/admin/settings/${encode(key)}`,
                "PATCH",
                {
                    valueJson: JSON.stringify(value)
                }
            )
    };

    // =====================================
    // BACKEND CONNECTION CHECK
    // =====================================

    async function health() {

        try {

            const response = await fetch(
                "http://127.0.0.1:8000/actuator/health"
            );

            if (!response.ok) {
                return false;
            }

            const data = await response.json();

            return data.status === "UP";

        } catch {

            return false;
        }
    }

    // =====================================
    // PUBLIC API CLIENT
    // =====================================

    window.HandmadeAPI = Object.freeze({

        BASE_URL,

        request,
        health,
        getCsrfToken,

        auth,
        products,
        categories,
        cart,
        wishlist,
        customers,
        checkout,
        orders,
        customizations,
        admin

    });

    console.log(
        "Handmade Heavens API client initialized"
    );

})();

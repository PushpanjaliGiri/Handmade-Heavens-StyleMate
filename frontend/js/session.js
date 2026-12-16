(function () {
    "use strict";

    let currentUser = null;

    async function refresh() {

        try {

            const result = await HandmadeAPI.auth.me();

            currentUser = result.user || result;

            return currentUser;

        } catch (error) {

            currentUser = null;

            if (error.status === 401) {
                return null;
            }

            throw error;
        }
    }

    async function login(email, password, rememberMe = false) {

        const result = await HandmadeAPI.auth.login({
            email,
            password,
            rememberMe
        });

        currentUser = result.user || null;

        return result;
    }

    async function register(data) {

        return HandmadeAPI.auth.register(data);
    }

    async function logout() {

        await HandmadeAPI.auth.logout();

        currentUser = null;

        window.location.href = "/login.html";
    }

    async function requireLogin() {

        const user = await refresh();

        if (!user) {

            window.location.href = "/login.html";

            return null;
        }

        return user;
    }

    async function requireAdmin() {

        const user = await refresh();

        if (!user) {

            window.location.href = "/login.html";

            return null;
        }

        if (!user.roles?.includes("ADMIN")) {

            window.location.href = "/index.html";

            return null;
        }

        return user;
    }

    function getUser() {
        return currentUser;
    }

    window.HandmadeSession = Object.freeze({
        refresh,
        login,
        register,
        logout,
        requireLogin,
        requireAdmin,
        getUser
    });

    console.log("Customer session manager ready");

})();
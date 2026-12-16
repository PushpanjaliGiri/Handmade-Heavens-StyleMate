
"use strict";

// ==========================================
// HANDMADE HEAVENS - STYLEMATE
// File: js/auth.js
// LOGIN AND REGISTRATION
// ==========================================

(function () {

    const $ = id => document.getElementById(id);

    const REMEMBER_EMAIL_KEY = "hh_remember_email";

    // ==========================================
    // NOTIFICATION
    // ==========================================

    function notify(message) {

        if (typeof showToast === "function") {

            showToast(message);

        } else {

            alert(message);

        }

    }

    // ==========================================
    // DISPLAY STATUS MESSAGE
    // ==========================================

    function showStatus(id, message, type = "info") {

        const element = $(id);

        if (!element) return;

        element.textContent = message;

        element.className = `auth-status ${type}`;

        element.hidden = false;

    }

    function clearStatus(id) {

        const element = $(id);

        if (!element) return;

        element.textContent = "";

        element.hidden = true;

        element.className = "auth-status";

    }

    // ==========================================
    // FIELD VALIDATION ERRORS
    // ==========================================

    function setFieldError(fieldId, message) {

        const field = $(fieldId);

        const error = $(`${fieldId}Error`);

        if (!field) return;

        field.setAttribute("aria-invalid", "true");

        const wrapper = field.closest(

            ".auth-input-wrapper"

        );

        if (wrapper) {

            wrapper.classList.add("invalid");

            wrapper.classList.remove("valid");

        }

        if (error) {

            error.textContent = message;

        }

    }

    function clearFieldError(fieldId) {

        const field = $(fieldId);

        const error = $(`${fieldId}Error`);

        if (!field) return;

        field.removeAttribute("aria-invalid");

        const wrapper = field.closest(

            ".auth-input-wrapper"

        );

        if (wrapper) {

            wrapper.classList.remove(

                "invalid",

                "error"

            );

        }

        if (error) {

            error.textContent = "";

        }

    }

    function markFieldValid(fieldId) {

        clearFieldError(fieldId);

        const field = $(fieldId);

        const wrapper = field?.closest(

            ".auth-input-wrapper"

        );

        if (wrapper) {

            wrapper.classList.add("valid");

        }

    }

    // ==========================================
    // EMAIL VALIDATION
    // ==========================================

    function isValidEmail(email) {

        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/

            .test(email);

    }

    // ==========================================
    // MOBILE NUMBER VALIDATION
    // ==========================================

    function isValidPhone(phone) {

        return /^[6-9][0-9]{9}$/.test(phone);

    }

    // ==========================================
    // PASSWORD SHOW / HIDE
    // ==========================================

    function initializePasswordToggles() {

        document.querySelectorAll(

            ".password-toggle"

        ).forEach(button => {

            button.addEventListener(

                "click",

                function () {

                    const input = $(

                        this.dataset.target

                    );

                    if (!input) return;

                    const visible =

                        input.type === "password";

                    input.type = visible

                        ? "text"

                        : "password";

                    this.setAttribute(

                        "aria-label",

                        visible

                            ? "Hide password"

                            : "Show password"

                    );

                    this.setAttribute(

                        "aria-pressed",

                        String(visible)

                    );

                    const icon =

                        this.querySelector("i");

                    if (icon) {

                        icon.className = visible

                            ? "fa-regular fa-eye-slash"

                            : "fa-regular fa-eye";

                    }

                }

            );

        });

    }

    // ==========================================
    // PASSWORD REQUIREMENTS
    // ==========================================

    function getPasswordRules(password) {

        return {

            requireLength:

                password.length >= 15,

            requireUppercase:

                /[A-Z]/.test(password),

            requireLowercase:

                /[a-z]/.test(password),

            requireNumber:

                /[0-9]/.test(password),

            requireSpecial:

                /[^A-Za-z0-9\s]/.test(password)

        };

    }

    // ==========================================
    // UPDATE PASSWORD STRENGTH
    // ==========================================

    function updatePasswordStrength() {

        const passwordInput = $("registerPassword");

        if (!passwordInput) return;

        const password = passwordInput.value;

        const rules = getPasswordRules(password);

        Object.entries(rules).forEach(

            ([id, passed]) => {

                const element = $(id);

                if (!element) return;

                element.classList.toggle(

                    "valid",

                    passed

                );

                const icon =

                    element.querySelector("i");

                if (icon) {

                    icon.className = passed

                        ? "fa-solid fa-circle-check"

                        : "fa-regular fa-circle";

                }

            }

        );

        const strengthBar = $("passwordStrengthBar");

        const strengthText = $("passwordStrengthText");

        const score = Object.values(rules)

            .filter(Boolean).length;

        strengthBar.className =

            "password-strength-bar";

        if (!password.length) {

            strengthText.textContent =

                "Password strength";

            return;

        }

        if (password.length < 15) {

            strengthBar.classList.add("weak");

            strengthText.textContent =

                "Too short — minimum 15 characters";

        } else if (score <= 2) {

            strengthBar.classList.add("fair");

            strengthText.textContent =

                "Minimum length met";

        } else if (score <= 4) {

            strengthBar.classList.add("good");

            strengthText.textContent =

                "Good password variety";

        } else {

            strengthBar.classList.add("strong");

            strengthText.textContent =

                "Meets length and variety recommendations";

        }

    }

    // ==========================================
    // CONFIRM PASSWORD VALIDATION
    // ==========================================

    function checkPasswordMatch() {

        const passwordInput = $("registerPassword");

        const confirmInput = $("confirmPassword");

        const status = $("passwordMatchStatus");

        if (!passwordInput || !confirmInput) {

            return false;

        }

        const password = passwordInput.value;

        const confirmPassword = confirmInput.value;

        clearFieldError("confirmPassword");

        confirmInput.setCustomValidity("");

        status.textContent = "";

        status.className = "password-match-status";

        if (!confirmPassword) {

            return false;

        }

        if (password !== confirmPassword) {

            status.textContent =

                "Passwords do not match.";

            status.classList.add("error");

            confirmInput.setCustomValidity(

                "Passwords do not match."

            );

            setFieldError(

                "confirmPassword",

                "Please enter the same password."

            );

            return false;

        }

        status.textContent = "Passwords match.";

        status.classList.add("success");

        markFieldValid("confirmPassword");

        return true;

    }

    // ==========================================
    // LOADING BUTTON
    // ==========================================

    function setButtonLoading(button, loading, text) {

        if (!button) return;

        if (loading) {

            button.dataset.originalContent =

                button.innerHTML;

            button.disabled = true;

            button.classList.add("loading");

            button.setAttribute("aria-busy", "true");

            button.innerHTML = "";

            const spinner = document.createElement(

                "span"

            );

            spinner.className = "auth-spinner";

            const label = document.createElement(

                "span"

            );

            label.textContent = text || "Please wait";

            button.append(spinner, label);

        } else {

            button.disabled = false;

            button.classList.remove("loading");

            button.removeAttribute("aria-busy");

            if (button.dataset.originalContent) {

                button.innerHTML =

                    button.dataset.originalContent;

                delete button.dataset.originalContent;

            }

        }

    }

    // ==========================================
    // CHECK BACKEND API
    // ==========================================

    function checkAPI(method, statusId) {

        if (

            !window.HandmadeAPI ||

            typeof window.HandmadeAPI[method] !== "function"

        ) {

            showStatus(

                statusId,

                "Authentication service is not connected yet. " +

                "Please complete the backend setup.",

                "warning"

            );

            return false;

        }

        return true;

    }

    // ==========================================
    // REMEMBER CUSTOMER EMAIL
    // ==========================================

    function loadRememberedEmail() {

        const emailInput = $("loginEmail");

        const rememberMe = $("rememberMe");

        if (!emailInput || !rememberMe) return;

        try {

            const savedEmail = localStorage.getItem(

                REMEMBER_EMAIL_KEY

            );

            if (savedEmail) {

                emailInput.value = savedEmail;

                rememberMe.checked = true;

            }

        } catch (error) {

            console.warn(

                "Unable to read remembered email."

            );

        }

    }

    function saveRememberedEmail(email, remember) {

        try {

            if (remember) {

                localStorage.setItem(

                    REMEMBER_EMAIL_KEY,

                    email

                );

            } else {

                localStorage.removeItem(

                    REMEMBER_EMAIL_KEY

                );

            }

        } catch (error) {

            console.warn(

                "Unable to update remembered email."

            );

        }

    }

    // ==========================================
    // LOGIN FORM VALIDATION
    // ==========================================

    function validateLoginForm() {

        clearStatus("loginStatus");

        clearFieldError("loginEmail");

        clearFieldError("loginPassword");

        const email = $("loginEmail").value.trim();

        const password = $("loginPassword").value;

        let valid = true;

        if (!isValidEmail(email)) {

            setFieldError(

                "loginEmail",

                "Please enter a valid email address."

            );

            valid = false;

        } else {

            markFieldValid("loginEmail");

        }

        if (!password) {

            setFieldError(

                "loginPassword",

                "Please enter your password."

            );

            valid = false;

        }

        return valid;

    }

    // ==========================================
    // LOGIN SUBMISSION
    // ==========================================

    async function submitLogin(event) {

        event.preventDefault();

        if (!validateLoginForm()) {

            return;

        }

        if (!checkAPI("login", "loginStatus")) {

            return;

        }

        const email =

            $("loginEmail").value.trim().toLowerCase();

        const password =

            $("loginPassword").value;

        const rememberMe =

            $("rememberMe").checked;

        const button = $("loginButton");

        setButtonLoading(

            button,

            true,

            "Signing in..."

        );

        try {

            const response =

                await window.HandmadeAPI.login({

                    email: email,

                    password: password,

                    rememberMe: rememberMe

                });

            if (!response || response.success !== true) {

                throw new Error(

                    "Unable to sign in. Please check your details."

                );

            }

            saveRememberedEmail(email, rememberMe);

            $("loginPassword").value = "";

            showStatus(

                "loginStatus",

                "Login successful! Welcome back.",

                "success"

            );

            window.location.href = "index.html";

        } catch (error) {

            showStatus(

                "loginStatus",

                error.message ||

                "Unable to sign in. Please try again.",

                "error"

            );

        } finally {

            setButtonLoading(button, false);

        }

    }

    // ==========================================
    // REGISTRATION FORM VALIDATION
    // ==========================================

    function validateRegistrationForm() {

        clearStatus("registerStatus");

        const fields = [

            "registerName",

            "registerEmail",

            "registerPhone",

            "registerPassword",

            "confirmPassword"

        ];

        fields.forEach(clearFieldError);

        const name = $("registerName").value.trim();

        const email = $("registerEmail").value.trim();

        const phone = $("registerPhone").value.trim();

        const password = $("registerPassword").value;

        const confirmPassword =

            $("confirmPassword").value;

        let valid = true;

        // FULL NAME

        if (name.length < 2 || name.length > 100) {

            setFieldError(

                "registerName",

                "Please enter a valid full name."

            );

            valid = false;

        } else {

            markFieldValid("registerName");

        }

        // EMAIL

        if (!isValidEmail(email)) {

            setFieldError(

                "registerEmail",

                "Please enter a valid email address."

            );

            valid = false;

        } else {

            markFieldValid("registerEmail");

        }

        // PHONE NUMBER

        if (!isValidPhone(phone)) {

            setFieldError(

                "registerPhone",

                "Please enter a valid 10-digit Indian mobile number."

            );

            valid = false;

        } else {

            markFieldValid("registerPhone");

        }

        // PASSWORD

        if (

            password.length < 15 ||

            password.length > 128

        ) {

            setFieldError(

                "registerPassword",

                "Password must contain 15 to 128 characters."

            );

            valid = false;

        } else {

            markFieldValid("registerPassword");

        }

        // CONFIRM PASSWORD

        if (!confirmPassword) {

            setFieldError(

                "confirmPassword",

                "Please confirm your password."

            );

            valid = false;

        } else if (!checkPasswordMatch()) {

            valid = false;

        }

        // PRIVACY CONSENT

        if (!$("registerConsent").checked) {

            showStatus(

                "registerStatus",

                "Please accept the Privacy Policy.",

                "warning"

            );

            valid = false;

        }

        return valid;

    }

    // ==========================================
    // REGISTRATION SUBMISSION
    // ==========================================

    async function submitRegistration(event) {

        event.preventDefault();

        if (!validateRegistrationForm()) {

            return;

        }

        if (!checkAPI("register", "registerStatus")) {

            return;

        }

        const customer = {

            name:

                $("registerName").value.trim(),

            email:

                $("registerEmail")

                    .value.trim().toLowerCase(),

            phone:

                "+91" +

                $("registerPhone").value.trim(),

            password:

                $("registerPassword").value,

            privacyConsent:

                $("registerConsent").checked,

            marketingConsent:

                $("marketingConsent").checked

        };

        const button = $("registerButton");

        setButtonLoading(

            button,

            true,

            "Creating your account..."

        );

        try {

            const response =

                await window.HandmadeAPI.register(

                    customer

                );

            if (!response || response.success !== true) {

                throw new Error(

                    "Unable to create your account."

                );

            }

            const customerName = customer.name;

            $("registerForm").reset();

            updatePasswordStrength();

            checkPasswordMatch();

            document.querySelector(

                ".auth-container"

            ).hidden = true;

            $("registrationSuccess").hidden = false;

            $("registrationSuccessMessage")

                .textContent =

                `Welcome, ${customerName}! ` +

                "Your account has been created successfully. " +

                "You can now sign in.";

            $("registrationSuccess").scrollIntoView({

                behavior: "smooth",

                block: "start"

            });

            notify(

                "Your account has been created!"

            );

        } catch (error) {

            showStatus(

                "registerStatus",

                error.message ||

                "Registration failed. Please try again.",

                "error"

            );

        } finally {

            customer.password = "";

            setButtonLoading(button, false);

        }

    }

    // ==========================================
    // FORGOT PASSWORD DIALOG
    // ==========================================

    function initializeForgotPassword() {

        const dialog = $("forgotPasswordDialog");

        const openButton = $("forgotPasswordButton");

        if (!dialog || !openButton) return;

        openButton.addEventListener(

            "click",

            function () {

                clearStatus("recoveryStatus");

                $("recoveryEmail").value =

                    $("loginEmail").value.trim();

                dialog.showModal();

            }

        );

        $("closeForgotPassword").addEventListener(

            "click",

            function () {

                dialog.close();

            }

        );

        $("backToLogin").addEventListener(

            "click",

            function () {

                dialog.close();

            }

        );

        $("forgotPasswordForm").addEventListener(

            "submit",

            submitPasswordRecovery

        );

        $("recoveryButton").disabled = false;

    }

    // ==========================================
    // PASSWORD RECOVERY REQUEST
    // ==========================================

    async function submitPasswordRecovery(event) {

        event.preventDefault();

        clearStatus("recoveryStatus");

        const email = $("recoveryEmail")

            .value.trim().toLowerCase();

        if (!isValidEmail(email)) {

            showStatus(

                "recoveryStatus",

                "Please enter a valid email address.",

                "error"

            );

            return;

        }

        if (

            !checkAPI(

                "forgotPassword",

                "recoveryStatus"

            )

        ) {

            return;

        }

        const button = $("recoveryButton");

        setButtonLoading(

            button,

            true,

            "Requesting password reset..."

        );

        try {

            const response =

                await window.HandmadeAPI.forgotPassword({

                    email: email

                });

            if (!response || response.success !== true) {

                throw new Error(

                    "Unable to process password recovery."

                );

            }

            showStatus(

                "recoveryStatus",

                "If an account exists with this email address, " +

                "password recovery instructions will be sent.",

                "success"

            );

        } catch (error) {

            showStatus(

                "recoveryStatus",

                "Unable to process your request. " +

                "Please try again later.",

                "error"

            );

        } finally {

            setButtonLoading(button, false);

        }

    }

    // ==========================================
    // LOGIN PAGE INITIALIZATION
    // ==========================================

    function initializeLoginPage() {

        const form = $("loginForm");

        if (!form) return;

        loadRememberedEmail();

        form.addEventListener(

            "submit",

            submitLogin

        );

        $("loginEmail").addEventListener(

            "input",

            function () {

                clearFieldError("loginEmail");

                clearStatus("loginStatus");

            }

        );

        $("loginPassword").addEventListener(

            "input",

            function () {

                clearFieldError("loginPassword");

                clearStatus("loginStatus");

            }

        );

        $("loginButton").disabled = false;

        initializeForgotPassword();

    }

    // ==========================================
    // REGISTER PAGE INITIALIZATION
    // ==========================================

    function initializeRegistrationPage() {

        const form = $("registerForm");

        if (!form) return;

        form.addEventListener(

            "submit",

            submitRegistration

        );

        $("registerPhone").addEventListener(

            "input",

            function () {

                this.value = this.value

                    .replace(/\D/g, "")

                    .slice(0, 10);

                clearFieldError("registerPhone");

            }

        );

        $("registerPassword").addEventListener(

            "input",

            function () {

                clearFieldError("registerPassword");

                updatePasswordStrength();

                checkPasswordMatch();

            }

        );

        $("confirmPassword").addEventListener(

            "input",

            checkPasswordMatch

        );

        [

            "registerName",

            "registerEmail"

        ].forEach(id => {

            $(id).addEventListener(

                "input",

                function () {

                    clearFieldError(id);

                    clearStatus("registerStatus");

                }

            );

        });

        $("registerConsent").addEventListener(

            "change",

            function () {

                clearStatus("registerStatus");

            }

        );

        $("registerButton").disabled = false;

        updatePasswordStrength();

    }

    // ==========================================
    // CUSTOMER LOGOUT
    // ==========================================

    window.logoutCustomer = async function () {

        if (

            !window.HandmadeAPI ||

            typeof window.HandmadeAPI.logout !== "function"

        ) {

            notify(

                "Authentication service is not connected."

            );

            return;

        }

        try {

            const response =

                await window.HandmadeAPI.logout();

            if (!response || response.success !== true) {

                throw new Error("Logout failed.");

            }

            window.location.href = "login.html";

        } catch (error) {

            notify(

                "Unable to sign out. Please try again."

            );

        }

    };

    // ==========================================
    // INITIALIZE AUTHENTICATION
    // ==========================================

    document.addEventListener(

        "DOMContentLoaded",

        function () {

            initializePasswordToggles();

            initializeLoginPage();

            initializeRegistrationPage();

            console.log(

                "Handmade Heavens: Authentication initialized."

            );

        }

    );

})();

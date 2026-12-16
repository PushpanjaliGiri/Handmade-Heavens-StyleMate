
-- =============================================
-- HANDMADE HEAVENS STYLEMATE
-- DATABASE SCHEMA
-- MySQL 8.0.16+
-- =============================================

CREATE DATABASE IF NOT EXISTS handmade_heavens_stylemate
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE handmade_heavens_stylemate;


-- =============================================
-- 1. USERS
-- =============================================

CREATE TABLE IF NOT EXISTS users (

    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15),

    password_hash VARCHAR(255) NOT NULL,

    account_status ENUM(
        'ACTIVE',
        'INACTIVE',
        'BLOCKED'
    ) DEFAULT 'ACTIVE',

    email_verified BOOLEAN DEFAULT FALSE,
    phone_verified BOOLEAN DEFAULT FALSE,

    privacy_consent_at DATETIME NOT NULL,
    marketing_consent BOOLEAN DEFAULT FALSE,

    last_login DATETIME NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP

);


-- =============================================
-- 2. ROLES
-- =============================================

CREATE TABLE IF NOT EXISTS roles (

    role_id INT AUTO_INCREMENT PRIMARY KEY,

    role_name VARCHAR(50) NOT NULL UNIQUE,

    description VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);


-- =============================================
-- 3. USER ROLES
-- =============================================

CREATE TABLE IF NOT EXISTS user_roles (

    user_id BIGINT NOT NULL,

    role_id INT NOT NULL,

    PRIMARY KEY (user_id, role_id),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (role_id)
        REFERENCES roles(role_id)

);


-- =============================================
-- 4. CATEGORIES
-- =============================================

CREATE TABLE IF NOT EXISTS categories (

    category_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    category_name VARCHAR(100) NOT NULL,

    slug VARCHAR(100) NOT NULL UNIQUE,

    description TEXT,

    image_url VARCHAR(500),

    is_active BOOLEAN DEFAULT TRUE,

    display_order INT DEFAULT 0,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP

);


-- =============================================
-- 5. PRODUCTS
-- =============================================

CREATE TABLE IF NOT EXISTS products (

    product_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    product_code VARCHAR(50) NOT NULL UNIQUE,

    category_id BIGINT NOT NULL,

    product_name VARCHAR(200) NOT NULL,

    description TEXT,

    price DECIMAL(12,2) NOT NULL,

    original_price DECIMAL(12,2),

    image_url VARCHAR(500),

    badge VARCHAR(50),

    collection_name VARCHAR(100),

    is_featured BOOLEAN DEFAULT FALSE,

    is_customizable BOOLEAN DEFAULT FALSE,

    is_tryon_enabled BOOLEAN DEFAULT FALSE,

    is_active BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (price >= 0),

    CHECK (
        original_price IS NULL OR
        original_price >= price
    ),

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id),

    INDEX idx_product_category (category_id),

    INDEX idx_product_name (product_name)

);


-- =============================================
-- 6. PRODUCT IMAGES
-- =============================================

CREATE TABLE IF NOT EXISTS product_images (

    image_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    product_id BIGINT NOT NULL,

    image_url VARCHAR(500) NOT NULL,

    alt_text VARCHAR(200),

    is_primary BOOLEAN DEFAULT FALSE,

    display_order INT DEFAULT 0,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE

);


-- =============================================
-- 7. PRODUCT VARIANTS
-- =============================================

CREATE TABLE IF NOT EXISTS product_variants (

    variant_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    product_id BIGINT NOT NULL,

    sku VARCHAR(100) NOT NULL UNIQUE,

    size VARCHAR(50) NOT NULL DEFAULT 'STANDARD',

    color VARCHAR(100) NOT NULL DEFAULT 'DEFAULT',

    additional_price DECIMAL(12,2) DEFAULT 0,

    is_active BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CHECK (additional_price >= 0),

    UNIQUE (product_id, size, color),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE

);


-- =============================================
-- 8. INVENTORY
-- =============================================

CREATE TABLE IF NOT EXISTS inventory (

    inventory_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    variant_id BIGINT NOT NULL UNIQUE,

    stock_quantity INT NOT NULL DEFAULT 0,

    reserved_quantity INT NOT NULL DEFAULT 0,

    low_stock_threshold INT NOT NULL DEFAULT 5,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (stock_quantity >= 0),

    CHECK (reserved_quantity >= 0),

    CHECK (reserved_quantity <= stock_quantity),

    CHECK (low_stock_threshold >= 0),

    FOREIGN KEY (variant_id)
        REFERENCES product_variants(variant_id)
        ON DELETE CASCADE

);


-- =============================================
-- 9. CUSTOMER ADDRESSES
-- =============================================

CREATE TABLE IF NOT EXISTS addresses (

    address_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    user_id BIGINT NOT NULL,

    recipient_name VARCHAR(100) NOT NULL,

    phone VARCHAR(15) NOT NULL,

    alternate_phone VARCHAR(15),

    house_number VARCHAR(100) NOT NULL,

    street_address VARCHAR(255) NOT NULL,

    landmark VARCHAR(150),

    city VARCHAR(100) NOT NULL,

    district VARCHAR(100),

    state VARCHAR(100) NOT NULL,

    pincode VARCHAR(10) NOT NULL,

    country VARCHAR(100) DEFAULT 'India',

    address_type ENUM(
        'HOME',
        'OFFICE',
        'OTHER'
    ) DEFAULT 'HOME',

    is_default BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);


-- =============================================
-- 10. SHOPPING CARTS
-- =============================================

CREATE TABLE IF NOT EXISTS carts (

    cart_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    user_id BIGINT NOT NULL UNIQUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);


-- =============================================
-- 11. CART ITEMS
-- =============================================

CREATE TABLE IF NOT EXISTS cart_items (

    cart_item_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    cart_id BIGINT NOT NULL,

    variant_id BIGINT NOT NULL,

    quantity INT NOT NULL DEFAULT 1,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (quantity > 0),

    UNIQUE (cart_id, variant_id),

    FOREIGN KEY (cart_id)
        REFERENCES carts(cart_id)
        ON DELETE CASCADE,

    FOREIGN KEY (variant_id)
        REFERENCES product_variants(variant_id)

);


-- =============================================
-- 12. WISHLIST
-- =============================================

CREATE TABLE IF NOT EXISTS wishlist_items (

    wishlist_item_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    user_id BIGINT NOT NULL,

    product_id BIGINT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (user_id, product_id),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE CASCADE

);


-- =============================================
-- 13. ORDERS
-- =============================================

CREATE TABLE IF NOT EXISTS orders (

    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_number VARCHAR(60) NOT NULL UNIQUE,

    user_id BIGINT NULL,

    customer_name VARCHAR(100) NOT NULL,

    customer_email VARCHAR(150),

    customer_phone VARCHAR(15) NOT NULL,

    alternate_phone VARCHAR(15),

    delivery_address JSON NOT NULL,

    subtotal DECIMAL(12,2) NOT NULL,

    discount DECIMAL(12,2) DEFAULT 0,

    shipping_charge DECIMAL(12,2) DEFAULT 0,

    total_amount DECIMAL(12,2) NOT NULL,

    payment_method ENUM(
        'COD',
        'UPI',
        'ONLINE'
    ) NOT NULL,

    order_status ENUM(
        'PENDING',
        'CONFIRMED',
        'PROCESSING',
        'SHIPPED',
        'DELIVERED',
        'CANCELLED'
    ) DEFAULT 'PENDING',

    customer_notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (subtotal >= 0),

    CHECK (discount >= 0 AND discount <= subtotal),

    CHECK (shipping_charge >= 0),

    CHECK (
        total_amount = subtotal - discount + shipping_charge
    ),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL,

    INDEX idx_order_status (order_status),

    INDEX idx_order_date (created_at)

);


-- =============================================
-- 14. ORDER ITEMS
-- =============================================

CREATE TABLE IF NOT EXISTS order_items (

    order_item_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_id BIGINT NOT NULL,

    variant_id BIGINT NULL,

    product_name VARCHAR(200) NOT NULL,

    product_code VARCHAR(50) NOT NULL,

    size VARCHAR(50),

    color VARCHAR(100),

    unit_price DECIMAL(12,2) NOT NULL,

    quantity INT NOT NULL,

    total_price DECIMAL(12,2)
        GENERATED ALWAYS AS (
            unit_price * quantity
        ) STORED,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CHECK (quantity > 0),

    CHECK (unit_price >= 0),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (variant_id)
        REFERENCES product_variants(variant_id)
        ON DELETE SET NULL

);


-- =============================================
-- 15. PAYMENTS
-- =============================================

CREATE TABLE IF NOT EXISTS payments (

    payment_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_id BIGINT NOT NULL,

    transaction_id VARCHAR(200) UNIQUE,

    gateway_order_id VARCHAR(200),

    payment_provider VARCHAR(50),

    amount DECIMAL(12,2) NOT NULL,

    payment_method ENUM(
        'COD',
        'UPI',
        'CARD',
        'NET_BANKING',
        'OTHER'
    ) NOT NULL,

    payment_status ENUM(
        'PENDING',
        'SUCCESS',
        'FAILED',
        'REFUNDED'
    ) DEFAULT 'PENDING',

    verified_at DATETIME NULL,

    paid_at DATETIME NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (amount >= 0),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)

);


-- =============================================
-- 16. SHIPMENTS
-- =============================================

CREATE TABLE IF NOT EXISTS shipments (

    shipment_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_id BIGINT NOT NULL,

    courier_name VARCHAR(100),

    tracking_number VARCHAR(150),

    shipment_status ENUM(
        'PENDING',
        'PACKED',
        'SHIPPED',
        'IN_TRANSIT',
        'DELIVERED',
        'RETURNED'
    ) DEFAULT 'PENDING',

    shipped_at DATETIME NULL,

    expected_delivery DATE NULL,

    delivered_at DATETIME NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)

);


-- =============================================
-- 17. CUSTOMIZATION REQUESTS
-- =============================================

CREATE TABLE IF NOT EXISTS customizations (

    customization_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    request_number VARCHAR(60) NOT NULL UNIQUE,

    user_id BIGINT NULL,

    category_id BIGINT NOT NULL,

    product_id BIGINT NULL,

    customer_name VARCHAR(100) NOT NULL,

    customer_email VARCHAR(150),

    customer_phone VARCHAR(15) NOT NULL,

    preferred_color VARCHAR(100),

    preferred_size VARCHAR(100),

    measurements TEXT,

    quantity INT NOT NULL DEFAULT 1,

    occasion VARCHAR(100),

    customer_budget DECIMAL(12,2),

    preferred_date DATE,

    design_description TEXT NOT NULL,

    quotation_amount DECIMAL(12,2),

    estimated_completion DATE,

    request_status ENUM(
        'PENDING',
        'REVIEWING',
        'APPROVED',
        'IN_PROGRESS',
        'COMPLETED',
        'REJECTED'
    ) DEFAULT 'PENDING',

    admin_notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CHECK (quantity > 0),

    CHECK (customer_budget >= 0),

    CHECK (quotation_amount >= 0),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL,

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE SET NULL

);


-- =============================================
-- 18. CUSTOMIZATION IMAGES
-- =============================================

CREATE TABLE IF NOT EXISTS customization_images (

    image_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    customization_id BIGINT NOT NULL,

    storage_key VARCHAR(500) NOT NULL,

    original_filename VARCHAR(255),

    content_type VARCHAR(100),

    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customization_id)
        REFERENCES customizations(customization_id)
        ON DELETE CASCADE

);


-- =============================================
-- 19. STORE SETTINGS
-- =============================================

CREATE TABLE IF NOT EXISTS store_settings (

    setting_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    setting_key VARCHAR(100) NOT NULL UNIQUE,

    setting_value JSON NOT NULL,

    setting_group VARCHAR(50),

    description VARCHAR(255),

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP

);


-- =============================================
-- 20. NOTIFICATIONS
-- =============================================

CREATE TABLE IF NOT EXISTS notifications (

    notification_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    user_id BIGINT NOT NULL,

    title VARCHAR(200) NOT NULL,

    message TEXT NOT NULL,

    notification_type VARCHAR(50),

    reference_id VARCHAR(100),

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);


-- =============================================
-- 21. ORDER STATUS HISTORY
-- =============================================

CREATE TABLE IF NOT EXISTS order_status_history (

    history_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_id BIGINT NOT NULL,

    changed_by BIGINT NULL,

    previous_status VARCHAR(50),

    new_status VARCHAR(50) NOT NULL,

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (changed_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL

);


-- =============================================
-- 22. CONTACT ENQUIRIES
-- =============================================

CREATE TABLE IF NOT EXISTS contact_enquiries (

    enquiry_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    enquiry_number VARCHAR(60) NOT NULL UNIQUE,

    customer_name VARCHAR(100) NOT NULL,

    email VARCHAR(150),

    phone VARCHAR(15),

    subject VARCHAR(200) NOT NULL,

    message TEXT NOT NULL,

    enquiry_status ENUM(
        'NEW',
        'IN_PROGRESS',
        'RESOLVED',
        'CLOSED'
    ) DEFAULT 'NEW',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP

);


-- =============================================
-- 23. ADMIN AUDIT LOGS
-- =============================================

CREATE TABLE IF NOT EXISTS audit_logs (

    log_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    admin_user_id BIGINT NULL,

    action_type VARCHAR(100) NOT NULL,

    entity_type VARCHAR(100),

    entity_id VARCHAR(100),

    description TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (admin_user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL,

    INDEX idx_audit_date (created_at)

);


-- =============================================
-- INITIAL ROLE DATA
-- =============================================

INSERT INTO roles (
    role_name,
    description
)
VALUES
(
    'CUSTOMER',
    'Customer shopping account'
),
(
    'ADMIN',
    'Authorized store administrator'
)
ON DUPLICATE KEY UPDATE
    role_name = roles.role_name;


-- =============================================
-- INITIAL PRODUCT CATEGORIES
-- =============================================

INSERT INTO categories (
    category_name,
    slug,
    description,
    image_url,
    display_order
)
VALUES
(
    'Thread Bangles',
    'bangles',
    'Handcrafted designer thread bangles',
    'images/categories/bangles.png',
    1
),
(
    'Earrings',
    'earrings',
    'Handmade traditional and modern earrings',
    'images/categories/earrings.png',
    2
),
(
    'Necklaces',
    'necklaces',
    'Handcrafted designer necklaces',
    'images/categories/necklaces.png',
    3
),
(
    'Sarees',
    'sarees',
    'Elegant traditional and embroidered sarees',
    'images/categories/sarees.png',
    4
),
(
    'Blouses',
    'blouses',
    'Customized and embroidered designer blouses',
    'images/categories/blouses.png',
    5
),
(
    'Tops',
    'tops',
    'Handcrafted and embroidered fashion tops',
    'images/categories/tops.png',
    6
)
ON DUPLICATE KEY UPDATE
    slug = categories.slug;


-- =============================================
-- INITIAL STORE CONFIGURATION
-- =============================================

INSERT INTO store_settings (
    setting_key,
    setting_value,
    setting_group
)
VALUES
(
    'store_name',
    JSON_QUOTE('Handmade Heavens StyleMate'),
    'GENERAL'
),
(
    'currency',
    JSON_QUOTE('INR'),
    'GENERAL'
),
(
    'timezone',
    JSON_QUOTE('Asia/Kolkata'),
    'GENERAL'
),
(
    'low_stock_threshold',
    '5',
    'INVENTORY'
),
(
    'default_stock',
    '20',
    'INVENTORY'
),
(
    'payment_gateway',
    JSON_QUOTE('none'),
    'PAYMENT'
),
(
    'virtual_tryon_enabled',
    'false',
    'FEATURES'
)
ON DUPLICATE KEY UPDATE
    setting_key = store_settings.setting_key;


-- =============================================
-- DATABASE VERIFICATION
-- =============================================

SELECT DATABASE() AS database_name;

SHOW TABLES;

SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'handmade_heavens_stylemate'
AND table_type = 'BASE TABLE';

SELECT * FROM roles;

SELECT * FROM categories;

SELECT * FROM store_settings;

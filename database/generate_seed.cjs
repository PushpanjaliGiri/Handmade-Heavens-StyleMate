
const fs = require("fs");
const path = require("path");
const vm = require("vm");

// =============================================
// HANDMADE HEAVENS STYLEMATE
// CORRECTED DATABASE SEED GENERATOR
// =============================================

const sourcePath = path.join(
    __dirname,
    "../frontend/js/products.js"
);

const outputPath = path.join(
    __dirname,
    "seed_final.sql"
);

// =============================================
// READ EXISTING PRODUCT CATALOGUE
// =============================================

if (!fs.existsSync(sourcePath)) {

    throw new Error(
        "Product catalogue file not found: " +
        sourcePath
    );

}

const source = fs.readFileSync(
    sourcePath,
    "utf8"
);

// =============================================
// MOCK BROWSER ENVIRONMENT
// =============================================

const context = vm.createContext({

    console,

    Intl,

    document: {

        addEventListener() {},

        querySelector() {
            return null;
        },

        querySelectorAll() {
            return [];
        },

        getElementById() {
            return null;
        }

    },

    window: {

        addEventListener() {}

    },

    localStorage: {

        getItem() {
            return null;
        },

        setItem() {},

        removeItem() {}

    }

});

// =============================================
// LOAD PRODUCTS
// =============================================

vm.runInContext(

    source,

    context,

    {
        filename: sourcePath,
        timeout: 5000
    }

);

const products = vm.runInContext(

    `typeof getAllProducts === "function"
        ? getAllProducts()
        : products`,

    context,

    {
        timeout: 5000
    }

);

if (!Array.isArray(products) ||
    products.length === 0) {

    throw new Error(
        "No products found in the catalogue."
    );

}

// =============================================
// SQL STRING CONVERSION
// =============================================

function sql(value) {

    if (value === null ||
        value === undefined) {

        return "NULL";

    }

    const text = String(value)

        .replace(/\\/g, "\\\\")

        .replace(/\0/g, "\\0")

        .replace(/\r/g, "\\r")

        .replace(/\n/g, "\\n")

        .replace(/\x1a/g, "\\Z")

        .replace(/'/g, "''");

    return "'" + text + "'";

}

// =============================================
// PRICE VALIDATION
// =============================================

function money(value) {

    const number = Number(value);

    if (

        !Number.isFinite(number) ||

        number < 0 ||

        number > 9999999999.99

    ) {

        throw new Error(
            "Invalid product price: " + value
        );

    }

    return number.toFixed(2);

}

// =============================================
// BOOLEAN CONVERSION
// =============================================

function boolean(value) {

    return value ? "TRUE" : "FALSE";

}

// =============================================
// PRODUCT SIZE OPTIONS
// =============================================

const SIZE_OPTIONS = {

    bangles: [

        "2-2",
        "2-4",
        "2-6",
        "2-8",
        "2-10"

    ],

    blouses: [

        "XS",
        "S",
        "M",
        "L",
        "XL",
        "XXL"

    ],

    tops: [

        "XS",
        "S",
        "M",
        "L",
        "XL",
        "XXL"

    ],

    earrings: [
        "STANDARD"
    ],

    necklaces: [
        "STANDARD"
    ],

    sarees: [
        "STANDARD"
    ]

};

// =============================================
// INITIAL SQL CONFIGURATION
// =============================================

const statements = [

    "-- =============================================",

    "-- HANDMADE HEAVENS STYLEMATE",

    "-- FINAL PRODUCT SEED DATA",

    "-- Generated from frontend/js/products.js",

    "-- =============================================",

    "USE handmade_heavens_stylemate;",

    "SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;",

    "SET @previous_sql_mode = @@SESSION.sql_mode;",

    "SET SESSION sql_mode = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION';",

    "START TRANSACTION;"

];

let totalVariants = 0;

let totalStock = 0;

const seenIds = new Set();

// =============================================
// GENERATE PRODUCT INSERT STATEMENTS
// =============================================

for (const product of products) {

    // Validate product ID

    if (!product.id ||
        seenIds.has(product.id)) {

        throw new Error(

            "Missing or duplicate product ID: " +

            product.id

        );

    }

    seenIds.add(product.id);

    // Validate product information

    if (!product.name || !product.image) {

        throw new Error(

            "Missing name or image for product: " +

            product.id

        );

    }

    // Validate category

    const sizes = SIZE_OPTIONS[product.category];

    if (!sizes) {

        throw new Error(

            "Unknown category: " +

            product.category

        );

    }

    // Validate stock

    const stock = Number(product.stock ?? 0);

    if (!Number.isInteger(stock) || stock < 0) {

        throw new Error(

            "Invalid stock for product: " +

            product.id

        );

    }

    // Validate price

    const price = money(product.price);

    const originalPrice = product.oldPrice == null

        ? "NULL"

        : money(product.oldPrice);

    if (

        product.oldPrice != null &&

        Number(product.oldPrice) < Number(price)

    ) {

        throw new Error(

            "Original price cannot be lower than selling price: " +

            product.id

        );

    }

    // =========================================
    // INSERT PRODUCT
    // =========================================

    statements.push(`

-- =============================================
-- PRODUCT: ${String(product.id).replace(/[\r\n]/g, " ")}
-- =============================================

INSERT INTO products (

    product_code,

    category_id,

    product_name,

    description,

    price,

    original_price,

    image_url,

    badge,

    collection_name,

    is_featured,

    is_customizable,

    is_tryon_enabled,

    is_active

)

VALUES (

    ${sql(product.id)},

    (
        SELECT category_id
        FROM categories
        WHERE slug = ${sql(product.category)}
    ),

    ${sql(product.name)},

    ${sql(product.description)},

    ${price},

    ${originalPrice},

    ${sql(product.image)},

    ${sql(product.badge || null)},

    ${sql(product.collection || null)},

    ${boolean(product.featured)},

    ${boolean(product.customizable)},

    FALSE,

    TRUE

)

ON DUPLICATE KEY UPDATE

    product_code = products.product_code;


-- =============================================
-- PRODUCT IMAGE
-- =============================================

INSERT INTO product_images (

    product_id,

    image_url,

    alt_text,

    is_primary,

    display_order

)

SELECT

    p.product_id,

    ${sql(product.image)},

    ${sql(product.name)},

    TRUE,

    1

FROM products p

WHERE p.product_code = ${sql(product.id)}

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = ${sql(product.image)}

);

`);

    // =========================================
    // DISTRIBUTE STOCK AMONG PRODUCT SIZES
    // =========================================

    const baseStock = Math.floor(

        stock / sizes.length

    );

    const remainder = stock % sizes.length;

    sizes.forEach((size, index) => {

        const sku = (

            product.id + "-" + size

        ).toUpperCase();

        const variantStock = baseStock +

            (index < remainder ? 1 : 0);

        // =====================================
        // INSERT PRODUCT VARIANT
        // =====================================

        statements.push(`

-- =============================================
-- VARIANT: ${sku.replace(/[\r\n]/g, " ")}
-- =============================================

INSERT INTO product_variants (

    product_id,

    sku,

    size,

    color,

    additional_price,

    is_active

)

VALUES (

    (
        SELECT product_id

        FROM products

        WHERE product_code = ${sql(product.id)}
    ),

    ${sql(sku)},

    ${sql(size)},

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE

    sku = product_variants.sku;


-- =============================================
-- INVENTORY RECORD
-- =============================================

INSERT INTO inventory (

    variant_id,

    stock_quantity,

    reserved_quantity,

    low_stock_threshold

)

SELECT

    pv.variant_id,

    ${variantStock},

    0,

    5

FROM product_variants pv

WHERE pv.sku = ${sql(sku)}

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;

`);

        totalVariants++;

        totalStock += variantStock;

    });

}

// =============================================
// COMMIT AND VERIFY
// =============================================

statements.push(`

COMMIT;

SET SESSION sql_mode = @previous_sql_mode;


-- =============================================
-- DATABASE IMPORT SUMMARY
-- =============================================

SELECT

    (SELECT COUNT(*) FROM categories)
        AS categories,

    (SELECT COUNT(*) FROM products)
        AS products,

    (SELECT COUNT(*) FROM product_images)
        AS images,

    (SELECT COUNT(*) FROM product_variants)
        AS variants,

    (SELECT COUNT(*) FROM inventory)
        AS inventory_records,

    (
        SELECT COALESCE(SUM(stock_quantity), 0)
        FROM inventory
    ) AS total_stock;


-- =============================================
-- CATEGORY-WISE PRODUCT SUMMARY
-- =============================================

SELECT

    c.category_name,

    COUNT(DISTINCT p.product_id)
        AS total_products,

    COUNT(DISTINCT pv.variant_id)
        AS total_variants,

    COALESCE(SUM(i.stock_quantity), 0)
        AS total_stock

FROM categories c

LEFT JOIN products p

    ON p.category_id = c.category_id

LEFT JOIN product_variants pv

    ON pv.product_id = p.product_id

LEFT JOIN inventory i

    ON i.variant_id = pv.variant_id

GROUP BY

    c.category_id,

    c.category_name

ORDER BY

    c.category_name;

`);

// =============================================
// GENERATE FINAL SQL FILE
// =============================================

fs.writeFileSync(

    outputPath,

    statements.join("\n\n"),

    "utf8"

);

// =============================================
// SUCCESS MESSAGE
// =============================================

console.log("\n========================================");

console.log("FINAL SEED FILE GENERATED SUCCESSFULLY");

console.log("========================================");

console.log("Products:", products.length);

console.log("Variants:", totalVariants);

console.log("Stock Units:", totalStock);

console.log("Output File:", outputPath);

console.log("Collation: utf8mb4_unicode_ci");

console.log("SQL Format: Standard String Literals");

console.log("========================================\n");

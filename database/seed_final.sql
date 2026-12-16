-- =============================================

-- HANDMADE HEAVENS STYLEMATE

-- FINAL PRODUCT SEED DATA

-- Generated from frontend/js/products.js

-- =============================================

USE handmade_heavens_stylemate;

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

SET @previous_sql_mode = @@SESSION.sql_mode;

SET SESSION sql_mode = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION';

START TRANSACTION;



-- =============================================
-- PRODUCT: bangles-001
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

    'bangles-001',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'bangles'
    ),

    'Royal Green Bangles',

    'Royal Green Bangles, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    399.00,

    499.00,

    'images/products/bangles-1.png',

    'Bestseller',

    'festive',

    TRUE,

    TRUE,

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

    'images/products/bangles-1.png',

    'Royal Green Bangles',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'bangles-001'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/bangles-1.png'

);





-- =============================================
-- VARIANT: BANGLES-001-2-2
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

        WHERE product_code = 'bangles-001'
    ),

    'BANGLES-001-2-2',

    '2-2',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-001-2-2'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-001-2-4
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

        WHERE product_code = 'bangles-001'
    ),

    'BANGLES-001-2-4',

    '2-4',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-001-2-4'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-001-2-6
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

        WHERE product_code = 'bangles-001'
    ),

    'BANGLES-001-2-6',

    '2-6',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-001-2-6'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-001-2-8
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

        WHERE product_code = 'bangles-001'
    ),

    'BANGLES-001-2-8',

    '2-8',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-001-2-8'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-001-2-10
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

        WHERE product_code = 'bangles-001'
    ),

    'BANGLES-001-2-10',

    '2-10',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-001-2-10'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: bangles-002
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

    'bangles-002',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'bangles'
    ),

    'Bridal Maroon Bangles',

    'Bridal Maroon Bangles, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    799.00,

    999.00,

    'images/products/bangles-2.png',

    NULL,

    'festive',

    FALSE,

    TRUE,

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

    'images/products/bangles-2.png',

    'Bridal Maroon Bangles',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'bangles-002'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/bangles-2.png'

);





-- =============================================
-- VARIANT: BANGLES-002-2-2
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

        WHERE product_code = 'bangles-002'
    ),

    'BANGLES-002-2-2',

    '2-2',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-002-2-2'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-002-2-4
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

        WHERE product_code = 'bangles-002'
    ),

    'BANGLES-002-2-4',

    '2-4',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-002-2-4'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-002-2-6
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

        WHERE product_code = 'bangles-002'
    ),

    'BANGLES-002-2-6',

    '2-6',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-002-2-6'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-002-2-8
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

        WHERE product_code = 'bangles-002'
    ),

    'BANGLES-002-2-8',

    '2-8',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-002-2-8'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-002-2-10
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

        WHERE product_code = 'bangles-002'
    ),

    'BANGLES-002-2-10',

    '2-10',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-002-2-10'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: bangles-003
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

    'bangles-003',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'bangles'
    ),

    'Pearl Pink Bangles',

    'Pearl Pink Bangles, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    449.00,

    599.00,

    'images/products/bangles-3.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/bangles-3.png',

    'Pearl Pink Bangles',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'bangles-003'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/bangles-3.png'

);





-- =============================================
-- VARIANT: BANGLES-003-2-2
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

        WHERE product_code = 'bangles-003'
    ),

    'BANGLES-003-2-2',

    '2-2',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-003-2-2'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-003-2-4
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

        WHERE product_code = 'bangles-003'
    ),

    'BANGLES-003-2-4',

    '2-4',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-003-2-4'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-003-2-6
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

        WHERE product_code = 'bangles-003'
    ),

    'BANGLES-003-2-6',

    '2-6',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-003-2-6'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-003-2-8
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

        WHERE product_code = 'bangles-003'
    ),

    'BANGLES-003-2-8',

    '2-8',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-003-2-8'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-003-2-10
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

        WHERE product_code = 'bangles-003'
    ),

    'BANGLES-003-2-10',

    '2-10',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-003-2-10'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: bangles-004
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

    'bangles-004',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'bangles'
    ),

    'Royal Blue Bangles',

    'Royal Blue Bangles, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    499.00,

    649.00,

    'images/products/bangles-4.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/bangles-4.png',

    'Royal Blue Bangles',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'bangles-004'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/bangles-4.png'

);





-- =============================================
-- VARIANT: BANGLES-004-2-2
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

        WHERE product_code = 'bangles-004'
    ),

    'BANGLES-004-2-2',

    '2-2',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-004-2-2'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-004-2-4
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

        WHERE product_code = 'bangles-004'
    ),

    'BANGLES-004-2-4',

    '2-4',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-004-2-4'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-004-2-6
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

        WHERE product_code = 'bangles-004'
    ),

    'BANGLES-004-2-6',

    '2-6',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-004-2-6'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-004-2-8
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

        WHERE product_code = 'bangles-004'
    ),

    'BANGLES-004-2-8',

    '2-8',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-004-2-8'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-004-2-10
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

        WHERE product_code = 'bangles-004'
    ),

    'BANGLES-004-2-10',

    '2-10',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-004-2-10'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: bangles-005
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

    'bangles-005',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'bangles'
    ),

    'Multicolour Bangles',

    'Multicolour Bangles, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    599.00,

    749.00,

    'images/products/bangles-5.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/bangles-5.png',

    'Multicolour Bangles',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'bangles-005'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/bangles-5.png'

);





-- =============================================
-- VARIANT: BANGLES-005-2-2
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

        WHERE product_code = 'bangles-005'
    ),

    'BANGLES-005-2-2',

    '2-2',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-005-2-2'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-005-2-4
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

        WHERE product_code = 'bangles-005'
    ),

    'BANGLES-005-2-4',

    '2-4',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-005-2-4'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-005-2-6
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

        WHERE product_code = 'bangles-005'
    ),

    'BANGLES-005-2-6',

    '2-6',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-005-2-6'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-005-2-8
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

        WHERE product_code = 'bangles-005'
    ),

    'BANGLES-005-2-8',

    '2-8',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-005-2-8'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-005-2-10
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

        WHERE product_code = 'bangles-005'
    ),

    'BANGLES-005-2-10',

    '2-10',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-005-2-10'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: bangles-006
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

    'bangles-006',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'bangles'
    ),

    'Golden Festive Bangles',

    'Golden Festive Bangles, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    699.00,

    899.00,

    'images/products/bangles-6.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/bangles-6.png',

    'Golden Festive Bangles',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'bangles-006'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/bangles-6.png'

);





-- =============================================
-- VARIANT: BANGLES-006-2-2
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

        WHERE product_code = 'bangles-006'
    ),

    'BANGLES-006-2-2',

    '2-2',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-006-2-2'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-006-2-4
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

        WHERE product_code = 'bangles-006'
    ),

    'BANGLES-006-2-4',

    '2-4',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-006-2-4'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-006-2-6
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

        WHERE product_code = 'bangles-006'
    ),

    'BANGLES-006-2-6',

    '2-6',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-006-2-6'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-006-2-8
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

        WHERE product_code = 'bangles-006'
    ),

    'BANGLES-006-2-8',

    '2-8',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-006-2-8'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BANGLES-006-2-10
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

        WHERE product_code = 'bangles-006'
    ),

    'BANGLES-006-2-10',

    '2-10',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BANGLES-006-2-10'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: earrings-001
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

    'earrings-001',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'earrings'
    ),

    'Traditional Golden Jhumkas',

    'Traditional Golden Jhumkas, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    399.00,

    499.00,

    'images/products/earrings-1.png',

    'Bestseller',

    'festive',

    TRUE,

    TRUE,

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

    'images/products/earrings-1.png',

    'Traditional Golden Jhumkas',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'earrings-001'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/earrings-1.png'

);





-- =============================================
-- VARIANT: EARRINGS-001-STANDARD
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

        WHERE product_code = 'earrings-001'
    ),

    'EARRINGS-001-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'EARRINGS-001-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: earrings-002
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

    'earrings-002',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'earrings'
    ),

    'Pearl Drop Earrings',

    'Pearl Drop Earrings, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    299.00,

    399.00,

    'images/products/earrings-2.png',

    NULL,

    'festive',

    FALSE,

    TRUE,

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

    'images/products/earrings-2.png',

    'Pearl Drop Earrings',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'earrings-002'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/earrings-2.png'

);





-- =============================================
-- VARIANT: EARRINGS-002-STANDARD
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

        WHERE product_code = 'earrings-002'
    ),

    'EARRINGS-002-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'EARRINGS-002-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: earrings-003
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

    'earrings-003',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'earrings'
    ),

    'Royal Kundan Earrings',

    'Royal Kundan Earrings, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    599.00,

    799.00,

    'images/products/earrings-3.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/earrings-3.png',

    'Royal Kundan Earrings',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'earrings-003'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/earrings-3.png'

);





-- =============================================
-- VARIANT: EARRINGS-003-STANDARD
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

        WHERE product_code = 'earrings-003'
    ),

    'EARRINGS-003-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'EARRINGS-003-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: earrings-004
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

    'earrings-004',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'earrings'
    ),

    'Floral Thread Earrings',

    'Floral Thread Earrings, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    199.00,

    299.00,

    'images/products/earrings-4.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/earrings-4.png',

    'Floral Thread Earrings',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'earrings-004'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/earrings-4.png'

);





-- =============================================
-- VARIANT: EARRINGS-004-STANDARD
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

        WHERE product_code = 'earrings-004'
    ),

    'EARRINGS-004-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'EARRINGS-004-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: earrings-005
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

    'earrings-005',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'earrings'
    ),

    'Bridal Chandbali Earrings',

    'Bridal Chandbali Earrings, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    549.00,

    699.00,

    'images/products/earrings-5.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/earrings-5.png',

    'Bridal Chandbali Earrings',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'earrings-005'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/earrings-5.png'

);





-- =============================================
-- VARIANT: EARRINGS-005-STANDARD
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

        WHERE product_code = 'earrings-005'
    ),

    'EARRINGS-005-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'EARRINGS-005-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: earrings-006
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

    'earrings-006',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'earrings'
    ),

    'Emerald Designer Earrings',

    'Emerald Designer Earrings, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    449.00,

    599.00,

    'images/products/earrings-6.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/earrings-6.png',

    'Emerald Designer Earrings',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'earrings-006'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/earrings-6.png'

);





-- =============================================
-- VARIANT: EARRINGS-006-STANDARD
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

        WHERE product_code = 'earrings-006'
    ),

    'EARRINGS-006-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'EARRINGS-006-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: necklaces-001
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

    'necklaces-001',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'necklaces'
    ),

    'Royal Kundan Necklace',

    'Royal Kundan Necklace, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1299.00,

    1599.00,

    'images/products/necklaces-1.png',

    'Bestseller',

    'festive',

    TRUE,

    TRUE,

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

    'images/products/necklaces-1.png',

    'Royal Kundan Necklace',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'necklaces-001'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/necklaces-1.png'

);





-- =============================================
-- VARIANT: NECKLACES-001-STANDARD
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

        WHERE product_code = 'necklaces-001'
    ),

    'NECKLACES-001-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'NECKLACES-001-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: necklaces-002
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

    'necklaces-002',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'necklaces'
    ),

    'Traditional Temple Necklace',

    'Traditional Temple Necklace, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1499.00,

    1899.00,

    'images/products/necklaces-2.png',

    NULL,

    'festive',

    FALSE,

    TRUE,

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

    'images/products/necklaces-2.png',

    'Traditional Temple Necklace',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'necklaces-002'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/necklaces-2.png'

);





-- =============================================
-- VARIANT: NECKLACES-002-STANDARD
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

        WHERE product_code = 'necklaces-002'
    ),

    'NECKLACES-002-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'NECKLACES-002-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: necklaces-003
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

    'necklaces-003',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'necklaces'
    ),

    'Pearl Handmade Necklace',

    'Pearl Handmade Necklace, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    699.00,

    899.00,

    'images/products/necklaces-3.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/necklaces-3.png',

    'Pearl Handmade Necklace',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'necklaces-003'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/necklaces-3.png'

);





-- =============================================
-- VARIANT: NECKLACES-003-STANDARD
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

        WHERE product_code = 'necklaces-003'
    ),

    'NECKLACES-003-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'NECKLACES-003-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: necklaces-004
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

    'necklaces-004',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'necklaces'
    ),

    'Emerald Bridal Necklace',

    'Emerald Bridal Necklace, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1399.00,

    1799.00,

    'images/products/necklaces-4.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/necklaces-4.png',

    'Emerald Bridal Necklace',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'necklaces-004'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/necklaces-4.png'

);





-- =============================================
-- VARIANT: NECKLACES-004-STANDARD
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

        WHERE product_code = 'necklaces-004'
    ),

    'NECKLACES-004-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'NECKLACES-004-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: necklaces-005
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

    'necklaces-005',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'necklaces'
    ),

    'Floral Thread Necklace',

    'Floral Thread Necklace, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    499.00,

    699.00,

    'images/products/necklaces-5.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/necklaces-5.png',

    'Floral Thread Necklace',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'necklaces-005'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/necklaces-5.png'

);





-- =============================================
-- VARIANT: NECKLACES-005-STANDARD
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

        WHERE product_code = 'necklaces-005'
    ),

    'NECKLACES-005-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'NECKLACES-005-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: necklaces-006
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

    'necklaces-006',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'necklaces'
    ),

    'Antique Golden Necklace',

    'Antique Golden Necklace, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    999.00,

    1299.00,

    'images/products/necklaces-6.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/necklaces-6.png',

    'Antique Golden Necklace',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'necklaces-006'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/necklaces-6.png'

);





-- =============================================
-- VARIANT: NECKLACES-006-STANDARD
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

        WHERE product_code = 'necklaces-006'
    ),

    'NECKLACES-006-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'NECKLACES-006-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: sarees-001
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

    'sarees-001',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'sarees'
    ),

    'Royal Green Embroidered Saree',

    'Royal Green Embroidered Saree, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    2499.00,

    2999.00,

    'images/products/sarees-1.png',

    'Bestseller',

    'festive',

    TRUE,

    TRUE,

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

    'images/products/sarees-1.png',

    'Royal Green Embroidered Saree',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'sarees-001'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/sarees-1.png'

);





-- =============================================
-- VARIANT: SAREES-001-STANDARD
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

        WHERE product_code = 'sarees-001'
    ),

    'SAREES-001-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'SAREES-001-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: sarees-002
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

    'sarees-002',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'sarees'
    ),

    'Crimson Bridal Saree',

    'Crimson Bridal Saree, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    3999.00,

    4999.00,

    'images/products/sarees-2.png',

    NULL,

    'festive',

    FALSE,

    TRUE,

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

    'images/products/sarees-2.png',

    'Crimson Bridal Saree',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'sarees-002'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/sarees-2.png'

);





-- =============================================
-- VARIANT: SAREES-002-STANDARD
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

        WHERE product_code = 'sarees-002'
    ),

    'SAREES-002-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'SAREES-002-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: sarees-003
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

    'sarees-003',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'sarees'
    ),

    'Pastel Floral Saree',

    'Pastel Floral Saree, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1999.00,

    2499.00,

    'images/products/sarees-3.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/sarees-3.png',

    'Pastel Floral Saree',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'sarees-003'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/sarees-3.png'

);





-- =============================================
-- VARIANT: SAREES-003-STANDARD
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

        WHERE product_code = 'sarees-003'
    ),

    'SAREES-003-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'SAREES-003-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: sarees-004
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

    'sarees-004',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'sarees'
    ),

    'Golden Festive Saree',

    'Golden Festive Saree, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    2999.00,

    3599.00,

    'images/products/sarees-4.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/sarees-4.png',

    'Golden Festive Saree',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'sarees-004'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/sarees-4.png'

);





-- =============================================
-- VARIANT: SAREES-004-STANDARD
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

        WHERE product_code = 'sarees-004'
    ),

    'SAREES-004-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'SAREES-004-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: sarees-005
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

    'sarees-005',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'sarees'
    ),

    'Royal Blue Designer Saree',

    'Royal Blue Designer Saree, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    2799.00,

    3299.00,

    'images/products/sarees-5.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/sarees-5.png',

    'Royal Blue Designer Saree',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'sarees-005'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/sarees-5.png'

);





-- =============================================
-- VARIANT: SAREES-005-STANDARD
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

        WHERE product_code = 'sarees-005'
    ),

    'SAREES-005-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'SAREES-005-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: sarees-006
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

    'sarees-006',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'sarees'
    ),

    'Traditional Ivory Saree',

    'Traditional Ivory Saree, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1499.00,

    1999.00,

    'images/products/sarees-6.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/sarees-6.png',

    'Traditional Ivory Saree',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'sarees-006'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/sarees-6.png'

);





-- =============================================
-- VARIANT: SAREES-006-STANDARD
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

        WHERE product_code = 'sarees-006'
    ),

    'SAREES-006-STANDARD',

    'STANDARD',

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

    20,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'SAREES-006-STANDARD'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: blouses-001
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

    'blouses-001',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'blouses'
    ),

    'Royal Peacock Maggam Blouse',

    'Royal Peacock Maggam Blouse, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    2499.00,

    2999.00,

    'images/products/blouses-1.png',

    'Bestseller',

    'festive',

    TRUE,

    TRUE,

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

    'images/products/blouses-1.png',

    'Royal Peacock Maggam Blouse',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'blouses-001'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/blouses-1.png'

);





-- =============================================
-- VARIANT: BLOUSES-001-XS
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

        WHERE product_code = 'blouses-001'
    ),

    'BLOUSES-001-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-001-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-001-S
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

        WHERE product_code = 'blouses-001'
    ),

    'BLOUSES-001-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-001-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-001-M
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

        WHERE product_code = 'blouses-001'
    ),

    'BLOUSES-001-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-001-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-001-L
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

        WHERE product_code = 'blouses-001'
    ),

    'BLOUSES-001-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-001-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-001-XL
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

        WHERE product_code = 'blouses-001'
    ),

    'BLOUSES-001-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-001-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-001-XXL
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

        WHERE product_code = 'blouses-001'
    ),

    'BLOUSES-001-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-001-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: blouses-002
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

    'blouses-002',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'blouses'
    ),

    'Bridal Crimson Blouse',

    'Bridal Crimson Blouse, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    2999.00,

    3599.00,

    'images/products/blouses-2.png',

    NULL,

    'festive',

    FALSE,

    TRUE,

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

    'images/products/blouses-2.png',

    'Bridal Crimson Blouse',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'blouses-002'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/blouses-2.png'

);





-- =============================================
-- VARIANT: BLOUSES-002-XS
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

        WHERE product_code = 'blouses-002'
    ),

    'BLOUSES-002-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-002-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-002-S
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

        WHERE product_code = 'blouses-002'
    ),

    'BLOUSES-002-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-002-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-002-M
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

        WHERE product_code = 'blouses-002'
    ),

    'BLOUSES-002-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-002-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-002-L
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

        WHERE product_code = 'blouses-002'
    ),

    'BLOUSES-002-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-002-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-002-XL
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

        WHERE product_code = 'blouses-002'
    ),

    'BLOUSES-002-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-002-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-002-XXL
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

        WHERE product_code = 'blouses-002'
    ),

    'BLOUSES-002-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-002-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: blouses-003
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

    'blouses-003',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'blouses'
    ),

    'Floral Embroidered Blouse',

    'Floral Embroidered Blouse, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1499.00,

    1899.00,

    'images/products/blouses-3.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/blouses-3.png',

    'Floral Embroidered Blouse',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'blouses-003'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/blouses-3.png'

);





-- =============================================
-- VARIANT: BLOUSES-003-XS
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

        WHERE product_code = 'blouses-003'
    ),

    'BLOUSES-003-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-003-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-003-S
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

        WHERE product_code = 'blouses-003'
    ),

    'BLOUSES-003-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-003-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-003-M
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

        WHERE product_code = 'blouses-003'
    ),

    'BLOUSES-003-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-003-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-003-L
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

        WHERE product_code = 'blouses-003'
    ),

    'BLOUSES-003-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-003-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-003-XL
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

        WHERE product_code = 'blouses-003'
    ),

    'BLOUSES-003-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-003-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-003-XXL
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

        WHERE product_code = 'blouses-003'
    ),

    'BLOUSES-003-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-003-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: blouses-004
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

    'blouses-004',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'blouses'
    ),

    'Golden Zari Work Blouse',

    'Golden Zari Work Blouse, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1999.00,

    2499.00,

    'images/products/blouses-4.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/blouses-4.png',

    'Golden Zari Work Blouse',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'blouses-004'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/blouses-4.png'

);





-- =============================================
-- VARIANT: BLOUSES-004-XS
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

        WHERE product_code = 'blouses-004'
    ),

    'BLOUSES-004-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-004-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-004-S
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

        WHERE product_code = 'blouses-004'
    ),

    'BLOUSES-004-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-004-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-004-M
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

        WHERE product_code = 'blouses-004'
    ),

    'BLOUSES-004-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-004-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-004-L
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

        WHERE product_code = 'blouses-004'
    ),

    'BLOUSES-004-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-004-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-004-XL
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

        WHERE product_code = 'blouses-004'
    ),

    'BLOUSES-004-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-004-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-004-XXL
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

        WHERE product_code = 'blouses-004'
    ),

    'BLOUSES-004-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-004-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: blouses-005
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

    'blouses-005',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'blouses'
    ),

    'Pearl Designer Blouse',

    'Pearl Designer Blouse, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1799.00,

    2299.00,

    'images/products/blouses-5.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/blouses-5.png',

    'Pearl Designer Blouse',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'blouses-005'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/blouses-5.png'

);





-- =============================================
-- VARIANT: BLOUSES-005-XS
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

        WHERE product_code = 'blouses-005'
    ),

    'BLOUSES-005-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-005-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-005-S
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

        WHERE product_code = 'blouses-005'
    ),

    'BLOUSES-005-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-005-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-005-M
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

        WHERE product_code = 'blouses-005'
    ),

    'BLOUSES-005-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-005-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-005-L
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

        WHERE product_code = 'blouses-005'
    ),

    'BLOUSES-005-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-005-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-005-XL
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

        WHERE product_code = 'blouses-005'
    ),

    'BLOUSES-005-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-005-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-005-XXL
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

        WHERE product_code = 'blouses-005'
    ),

    'BLOUSES-005-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-005-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: blouses-006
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

    'blouses-006',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'blouses'
    ),

    'Traditional Silk Blouse',

    'Traditional Silk Blouse, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    999.00,

    1299.00,

    'images/products/blouses-6.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/blouses-6.png',

    'Traditional Silk Blouse',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'blouses-006'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/blouses-6.png'

);





-- =============================================
-- VARIANT: BLOUSES-006-XS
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

        WHERE product_code = 'blouses-006'
    ),

    'BLOUSES-006-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-006-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-006-S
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

        WHERE product_code = 'blouses-006'
    ),

    'BLOUSES-006-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-006-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-006-M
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

        WHERE product_code = 'blouses-006'
    ),

    'BLOUSES-006-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-006-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-006-L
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

        WHERE product_code = 'blouses-006'
    ),

    'BLOUSES-006-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-006-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-006-XL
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

        WHERE product_code = 'blouses-006'
    ),

    'BLOUSES-006-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-006-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: BLOUSES-006-XXL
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

        WHERE product_code = 'blouses-006'
    ),

    'BLOUSES-006-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'BLOUSES-006-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: tops-001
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

    'tops-001',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'tops'
    ),

    'Floral Embroidered Top',

    'Floral Embroidered Top, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    899.00,

    1199.00,

    'images/products/tops-1.png',

    'Bestseller',

    'festive',

    TRUE,

    TRUE,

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

    'images/products/tops-1.png',

    'Floral Embroidered Top',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'tops-001'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/tops-1.png'

);





-- =============================================
-- VARIANT: TOPS-001-XS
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

        WHERE product_code = 'tops-001'
    ),

    'TOPS-001-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-001-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-001-S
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

        WHERE product_code = 'tops-001'
    ),

    'TOPS-001-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-001-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-001-M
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

        WHERE product_code = 'tops-001'
    ),

    'TOPS-001-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-001-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-001-L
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

        WHERE product_code = 'tops-001'
    ),

    'TOPS-001-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-001-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-001-XL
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

        WHERE product_code = 'tops-001'
    ),

    'TOPS-001-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-001-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-001-XXL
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

        WHERE product_code = 'tops-001'
    ),

    'TOPS-001-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-001-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: tops-002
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

    'tops-002',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'tops'
    ),

    'Ivory Handmade Kurti',

    'Ivory Handmade Kurti, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    999.00,

    1299.00,

    'images/products/tops-2.png',

    NULL,

    'festive',

    FALSE,

    TRUE,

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

    'images/products/tops-2.png',

    'Ivory Handmade Kurti',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'tops-002'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/tops-2.png'

);





-- =============================================
-- VARIANT: TOPS-002-XS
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

        WHERE product_code = 'tops-002'
    ),

    'TOPS-002-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-002-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-002-S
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

        WHERE product_code = 'tops-002'
    ),

    'TOPS-002-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-002-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-002-M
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

        WHERE product_code = 'tops-002'
    ),

    'TOPS-002-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-002-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-002-L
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

        WHERE product_code = 'tops-002'
    ),

    'TOPS-002-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-002-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-002-XL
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

        WHERE product_code = 'tops-002'
    ),

    'TOPS-002-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-002-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-002-XXL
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

        WHERE product_code = 'tops-002'
    ),

    'TOPS-002-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-002-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: tops-003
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

    'tops-003',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'tops'
    ),

    'Royal Blue Designer Top',

    'Royal Blue Designer Top, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1199.00,

    1499.00,

    'images/products/tops-3.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/tops-3.png',

    'Royal Blue Designer Top',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'tops-003'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/tops-3.png'

);





-- =============================================
-- VARIANT: TOPS-003-XS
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

        WHERE product_code = 'tops-003'
    ),

    'TOPS-003-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-003-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-003-S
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

        WHERE product_code = 'tops-003'
    ),

    'TOPS-003-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-003-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-003-M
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

        WHERE product_code = 'tops-003'
    ),

    'TOPS-003-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-003-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-003-L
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

        WHERE product_code = 'tops-003'
    ),

    'TOPS-003-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-003-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-003-XL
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

        WHERE product_code = 'tops-003'
    ),

    'TOPS-003-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-003-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-003-XXL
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

        WHERE product_code = 'tops-003'
    ),

    'TOPS-003-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-003-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: tops-004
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

    'tops-004',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'tops'
    ),

    'Pastel Pink Embroidered Top',

    'Pastel Pink Embroidered Top, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    799.00,

    999.00,

    'images/products/tops-4.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/tops-4.png',

    'Pastel Pink Embroidered Top',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'tops-004'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/tops-4.png'

);





-- =============================================
-- VARIANT: TOPS-004-XS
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

        WHERE product_code = 'tops-004'
    ),

    'TOPS-004-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-004-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-004-S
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

        WHERE product_code = 'tops-004'
    ),

    'TOPS-004-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-004-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-004-M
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

        WHERE product_code = 'tops-004'
    ),

    'TOPS-004-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-004-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-004-L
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

        WHERE product_code = 'tops-004'
    ),

    'TOPS-004-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-004-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-004-XL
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

        WHERE product_code = 'tops-004'
    ),

    'TOPS-004-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-004-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-004-XXL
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

        WHERE product_code = 'tops-004'
    ),

    'TOPS-004-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-004-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: tops-005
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

    'tops-005',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'tops'
    ),

    'Traditional Festive Top',

    'Traditional Festive Top, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    1499.00,

    1899.00,

    'images/products/tops-5.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/tops-5.png',

    'Traditional Festive Top',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'tops-005'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/tops-5.png'

);





-- =============================================
-- VARIANT: TOPS-005-XS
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

        WHERE product_code = 'tops-005'
    ),

    'TOPS-005-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-005-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-005-S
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

        WHERE product_code = 'tops-005'
    ),

    'TOPS-005-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-005-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-005-M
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

        WHERE product_code = 'tops-005'
    ),

    'TOPS-005-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-005-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-005-L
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

        WHERE product_code = 'tops-005'
    ),

    'TOPS-005-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-005-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-005-XL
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

        WHERE product_code = 'tops-005'
    ),

    'TOPS-005-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-005-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-005-XXL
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

        WHERE product_code = 'tops-005'
    ),

    'TOPS-005-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-005-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- PRODUCT: tops-006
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

    'tops-006',

    (
        SELECT category_id
        FROM categories
        WHERE slug = 'tops'
    ),

    'Minimal Cotton Embroidered Top',

    'Minimal Cotton Embroidered Top, inspired by traditional Indian craftsmanship. Designed for special occasions and elegant everyday styling.',

    699.00,

    899.00,

    'images/products/tops-6.png',

    NULL,

    'regular',

    FALSE,

    TRUE,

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

    'images/products/tops-6.png',

    'Minimal Cotton Embroidered Top',

    TRUE,

    1

FROM products p

WHERE p.product_code = 'tops-006'

AND NOT EXISTS (

    SELECT 1

    FROM product_images pi

    WHERE pi.product_id = p.product_id

    AND pi.image_url = 'images/products/tops-6.png'

);





-- =============================================
-- VARIANT: TOPS-006-XS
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

        WHERE product_code = 'tops-006'
    ),

    'TOPS-006-XS',

    'XS',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-006-XS'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-006-S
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

        WHERE product_code = 'tops-006'
    ),

    'TOPS-006-S',

    'S',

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

    4,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-006-S'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-006-M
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

        WHERE product_code = 'tops-006'
    ),

    'TOPS-006-M',

    'M',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-006-M'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-006-L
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

        WHERE product_code = 'tops-006'
    ),

    'TOPS-006-L',

    'L',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-006-L'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-006-XL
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

        WHERE product_code = 'tops-006'
    ),

    'TOPS-006-XL',

    'XL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-006-XL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- =============================================
-- VARIANT: TOPS-006-XXL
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

        WHERE product_code = 'tops-006'
    ),

    'TOPS-006-XXL',

    'XXL',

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

    3,

    0,

    5

FROM product_variants pv

WHERE pv.sku = 'TOPS-006-XXL'

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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


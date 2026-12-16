-- HANDMADE HEAVENS STYLEMATE

-- Generated from frontend/js/products.js

-- Product catalogue seed data

USE handmade_heavens_stylemate;

START TRANSACTION;



-- PRODUCT: bangles-001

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

    (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'62616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c20477265656e2042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c20477265656e2042616e676c65732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    399.00,

    499.00,

    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4265737473656c6c6572' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    TRUE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c20477265656e2042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030312d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030312d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030312d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030312d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030312d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030312d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030312d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030312d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030312d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030312d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: bangles-002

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

    (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'62616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42726964616c204d61726f6f6e2042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'42726964616c204d61726f6f6e2042616e676c65732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    799.00,

    999.00,

    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'42726964616c204d61726f6f6e2042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030322d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030322d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030322d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030322d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030322d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030322d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030322d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030322d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030322d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030322d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: bangles-003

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

    (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'62616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'506561726c2050696e6b2042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'506561726c2050696e6b2042616e676c65732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    449.00,

    599.00,

    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'506561726c2050696e6b2042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030332d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030332d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030332d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030332d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030332d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030332d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030332d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030332d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030332d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030332d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: bangles-004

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

    (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'62616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c20426c75652042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c20426c75652042616e676c65732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    499.00,

    649.00,

    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c20426c75652042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030342d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030342d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030342d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030342d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030342d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030342d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030342d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030342d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030342d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030342d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: bangles-005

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

    (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'62616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4d756c7469636f6c6f75722042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d756c7469636f6c6f75722042616e676c65732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    599.00,

    749.00,

    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'4d756c7469636f6c6f75722042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030352d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030352d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030352d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030352d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030352d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030352d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030352d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030352d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030352d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030352d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: bangles-006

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

    (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'62616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'476f6c64656e20466573746976652042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'476f6c64656e20466573746976652042616e676c65732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    699.00,

    899.00,

    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'476f6c64656e20466573746976652042616e676c6573' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f62616e676c65732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030362d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030362d322d32' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030362d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030362d322d34' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030362d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030362d322d36' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030362d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030362d322d38' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'62616e676c65732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42414e474c45532d3030362d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'42414e474c45532d3030362d322d3130' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: earrings-001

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

    (CONVERT(X'65617272696e67732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'65617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'547261646974696f6e616c20476f6c64656e204a68756d6b6173' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'547261646974696f6e616c20476f6c64656e204a68756d6b61732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    399.00,

    499.00,

    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4265737473656c6c6572' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    TRUE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'547261646974696f6e616c20476f6c64656e204a68756d6b6173' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'65617272696e67732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'65617272696e67732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'45415252494e47532d3030312d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'45415252494e47532d3030312d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: earrings-002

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

    (CONVERT(X'65617272696e67732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'65617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'506561726c2044726f702045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'506561726c2044726f702045617272696e67732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    299.00,

    399.00,

    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'506561726c2044726f702045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'65617272696e67732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'65617272696e67732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'45415252494e47532d3030322d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'45415252494e47532d3030322d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: earrings-003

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

    (CONVERT(X'65617272696e67732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'65617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c204b756e64616e2045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c204b756e64616e2045617272696e67732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    599.00,

    799.00,

    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c204b756e64616e2045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'65617272696e67732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'65617272696e67732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'45415252494e47532d3030332d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'45415252494e47532d3030332d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: earrings-004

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

    (CONVERT(X'65617272696e67732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'65617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'466c6f72616c205468726561642045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'466c6f72616c205468726561642045617272696e67732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    199.00,

    299.00,

    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'466c6f72616c205468726561642045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'65617272696e67732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'65617272696e67732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'45415252494e47532d3030342d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'45415252494e47532d3030342d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: earrings-005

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

    (CONVERT(X'65617272696e67732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'65617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42726964616c204368616e6462616c692045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'42726964616c204368616e6462616c692045617272696e67732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    549.00,

    699.00,

    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'42726964616c204368616e6462616c692045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'65617272696e67732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'65617272696e67732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'45415252494e47532d3030352d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'45415252494e47532d3030352d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: earrings-006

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

    (CONVERT(X'65617272696e67732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'65617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'456d6572616c642044657369676e65722045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'456d6572616c642044657369676e65722045617272696e67732c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    449.00,

    599.00,

    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'456d6572616c642044657369676e65722045617272696e6773' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'65617272696e67732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f65617272696e67732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'65617272696e67732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'45415252494e47532d3030362d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'45415252494e47532d3030362d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: necklaces-001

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

    (CONVERT(X'6e65636b6c616365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'6e65636b6c61636573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c204b756e64616e204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c204b756e64616e204e65636b6c6163652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1299.00,

    1599.00,

    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4265737473656c6c6572' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    TRUE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c204b756e64616e204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'6e65636b6c616365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'6e65636b6c616365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4e45434b4c414345532d3030312d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'4e45434b4c414345532d3030312d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: necklaces-002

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

    (CONVERT(X'6e65636b6c616365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'6e65636b6c61636573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'547261646974696f6e616c2054656d706c65204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'547261646974696f6e616c2054656d706c65204e65636b6c6163652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1499.00,

    1899.00,

    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'547261646974696f6e616c2054656d706c65204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'6e65636b6c616365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'6e65636b6c616365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4e45434b4c414345532d3030322d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'4e45434b4c414345532d3030322d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: necklaces-003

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

    (CONVERT(X'6e65636b6c616365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'6e65636b6c61636573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'506561726c2048616e646d616465204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'506561726c2048616e646d616465204e65636b6c6163652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    699.00,

    899.00,

    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'506561726c2048616e646d616465204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'6e65636b6c616365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'6e65636b6c616365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4e45434b4c414345532d3030332d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'4e45434b4c414345532d3030332d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: necklaces-004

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

    (CONVERT(X'6e65636b6c616365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'6e65636b6c61636573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'456d6572616c642042726964616c204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'456d6572616c642042726964616c204e65636b6c6163652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1399.00,

    1799.00,

    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'456d6572616c642042726964616c204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'6e65636b6c616365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'6e65636b6c616365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4e45434b4c414345532d3030342d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'4e45434b4c414345532d3030342d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: necklaces-005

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

    (CONVERT(X'6e65636b6c616365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'6e65636b6c61636573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'466c6f72616c20546872656164204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'466c6f72616c20546872656164204e65636b6c6163652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    499.00,

    699.00,

    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'466c6f72616c20546872656164204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'6e65636b6c616365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'6e65636b6c616365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4e45434b4c414345532d3030352d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'4e45434b4c414345532d3030352d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: necklaces-006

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

    (CONVERT(X'6e65636b6c616365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'6e65636b6c61636573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'416e746971756520476f6c64656e204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'416e746971756520476f6c64656e204e65636b6c6163652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    999.00,

    1299.00,

    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'416e746971756520476f6c64656e204e65636b6c616365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'6e65636b6c616365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f6e65636b6c616365732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'6e65636b6c616365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4e45434b4c414345532d3030362d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'4e45434b4c414345532d3030362d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: sarees-001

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

    (CONVERT(X'7361726565732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'736172656573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c20477265656e20456d62726f696465726564205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c20477265656e20456d62726f6964657265642053617265652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    2499.00,

    2999.00,

    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4265737473656c6c6572' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    TRUE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c20477265656e20456d62726f696465726564205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'7361726565732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f7361726565732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'7361726565732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'5341524545532d3030312d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'5341524545532d3030312d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: sarees-002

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

    (CONVERT(X'7361726565732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'736172656573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4372696d736f6e2042726964616c205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4372696d736f6e2042726964616c2053617265652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    3999.00,

    4999.00,

    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'4372696d736f6e2042726964616c205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'7361726565732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f7361726565732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'7361726565732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'5341524545532d3030322d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'5341524545532d3030322d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: sarees-003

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

    (CONVERT(X'7361726565732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'736172656573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'50617374656c20466c6f72616c205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'50617374656c20466c6f72616c2053617265652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1999.00,

    2499.00,

    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'50617374656c20466c6f72616c205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'7361726565732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f7361726565732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'7361726565732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'5341524545532d3030332d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'5341524545532d3030332d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: sarees-004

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

    (CONVERT(X'7361726565732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'736172656573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'476f6c64656e2046657374697665205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'476f6c64656e20466573746976652053617265652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    2999.00,

    3599.00,

    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'476f6c64656e2046657374697665205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'7361726565732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f7361726565732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'7361726565732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'5341524545532d3030342d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'5341524545532d3030342d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: sarees-005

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

    (CONVERT(X'7361726565732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'736172656573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c20426c75652044657369676e6572205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c20426c75652044657369676e65722053617265652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    2799.00,

    3299.00,

    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c20426c75652044657369676e6572205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'7361726565732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f7361726565732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'7361726565732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'5341524545532d3030352d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'5341524545532d3030352d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: sarees-006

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

    (CONVERT(X'7361726565732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'736172656573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'547261646974696f6e616c2049766f7279205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'547261646974696f6e616c2049766f72792053617265652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1499.00,

    1999.00,

    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f7361726565732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'547261646974696f6e616c2049766f7279205361726565' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'7361726565732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f7361726565732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'7361726565732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'5341524545532d3030362d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'5341524545532d3030362d5354414e44415244' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: blouses-001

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

    (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'626c6f75736573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c20506561636f636b204d616767616d20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c20506561636f636b204d616767616d20426c6f7573652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    2499.00,

    2999.00,

    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4265737473656c6c6572' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    TRUE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c20506561636f636b204d616767616d20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030312d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030312d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030312d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030312d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030312d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030312d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030312d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030312d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030312d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030312d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030312d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030312d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: blouses-002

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

    (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'626c6f75736573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'42726964616c204372696d736f6e20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'42726964616c204372696d736f6e20426c6f7573652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    2999.00,

    3599.00,

    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'42726964616c204372696d736f6e20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030322d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030322d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030322d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030322d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030322d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030322d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030322d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030322d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030322d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030322d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030322d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030322d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: blouses-003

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

    (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'626c6f75736573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'466c6f72616c20456d62726f69646572656420426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'466c6f72616c20456d62726f69646572656420426c6f7573652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1499.00,

    1899.00,

    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'466c6f72616c20456d62726f69646572656420426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030332d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030332d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030332d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030332d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030332d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030332d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030332d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030332d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030332d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030332d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030332d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030332d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: blouses-004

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

    (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'626c6f75736573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'476f6c64656e205a61726920576f726b20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'476f6c64656e205a61726920576f726b20426c6f7573652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1999.00,

    2499.00,

    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'476f6c64656e205a61726920576f726b20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030342d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030342d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030342d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030342d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030342d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030342d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030342d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030342d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030342d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030342d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030342d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030342d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: blouses-005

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

    (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'626c6f75736573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'506561726c2044657369676e657220426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'506561726c2044657369676e657220426c6f7573652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1799.00,

    2299.00,

    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'506561726c2044657369676e657220426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030352d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030352d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030352d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030352d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030352d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030352d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030352d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030352d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030352d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030352d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030352d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030352d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: blouses-006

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

    (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'626c6f75736573' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'547261646974696f6e616c2053696c6b20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'547261646974696f6e616c2053696c6b20426c6f7573652c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    999.00,

    1299.00,

    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'547261646974696f6e616c2053696c6b20426c6f757365' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f626c6f757365732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030362d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030362d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030362d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030362d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030362d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030362d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030362d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030362d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030362d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030362d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'626c6f757365732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'424c4f555345532d3030362d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'424c4f555345532d3030362d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: tops-001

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

    (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'746f7073' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'466c6f72616c20456d62726f69646572656420546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'466c6f72616c20456d62726f69646572656420546f702c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    899.00,

    1199.00,

    (CONVERT(X'696d616765732f70726f64756374732f746f70732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4265737473656c6c6572' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    TRUE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f746f70732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'466c6f72616c20456d62726f69646572656420546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f746f70732d312e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030312d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030312d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030312d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030312d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030312d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030312d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030312d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030312d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030312d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030312d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303031' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030312d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030312d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: tops-002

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

    (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'746f7073' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'49766f72792048616e646d616465204b75727469' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'49766f72792048616e646d616465204b757274692c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    999.00,

    1299.00,

    (CONVERT(X'696d616765732f70726f64756374732f746f70732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'66657374697665' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f746f70732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'49766f72792048616e646d616465204b75727469' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f746f70732d322e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030322d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030322d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030322d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030322d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030322d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030322d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030322d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030322d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030322d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030322d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303032' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030322d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030322d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: tops-003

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

    (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'746f7073' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'526f79616c20426c75652044657369676e657220546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'526f79616c20426c75652044657369676e657220546f702c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1199.00,

    1499.00,

    (CONVERT(X'696d616765732f70726f64756374732f746f70732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f746f70732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'526f79616c20426c75652044657369676e657220546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f746f70732d332e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030332d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030332d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030332d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030332d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030332d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030332d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030332d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030332d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030332d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030332d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303033' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030332d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030332d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: tops-004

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

    (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'746f7073' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'50617374656c2050696e6b20456d62726f69646572656420546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'50617374656c2050696e6b20456d62726f69646572656420546f702c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    799.00,

    999.00,

    (CONVERT(X'696d616765732f70726f64756374732f746f70732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f746f70732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'50617374656c2050696e6b20456d62726f69646572656420546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f746f70732d342e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030342d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030342d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030342d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030342d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030342d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030342d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030342d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030342d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030342d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030342d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303034' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030342d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030342d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: tops-005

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

    (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'746f7073' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'547261646974696f6e616c204665737469766520546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'547261646974696f6e616c204665737469766520546f702c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    1499.00,

    1899.00,

    (CONVERT(X'696d616765732f70726f64756374732f746f70732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f746f70732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'547261646974696f6e616c204665737469766520546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f746f70732d352e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030352d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030352d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030352d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030352d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030352d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030352d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030352d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030352d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030352d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030352d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303035' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030352d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030352d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





-- PRODUCT: tops-006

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

    (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (
        SELECT category_id
        FROM categories
        WHERE slug = (CONVERT(X'746f7073' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'4d696e696d616c20436f74746f6e20456d62726f69646572656420546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d696e696d616c20436f74746f6e20456d62726f69646572656420546f702c20696e73706972656420627920747261646974696f6e616c20496e6469616e206372616674736d616e736869702e2044657369676e656420666f72207370656369616c206f63636173696f6e7320616e6420656c6567616e74206576657279646179207374796c696e672e' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    699.00,

    899.00,

    (CONVERT(X'696d616765732f70726f64756374732f746f70732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    NULL,

    (CONVERT(X'726567756c6172' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    FALSE,

    TRUE,

    FALSE,

    TRUE

)
ON DUPLICATE KEY UPDATE
    product_code = products.product_code;


INSERT INTO product_images (

    product_id,
    image_url,
    alt_text,
    is_primary,
    display_order

)

SELECT

    p.product_id,
    (CONVERT(X'696d616765732f70726f64756374732f746f70732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    (CONVERT(X'4d696e696d616c20436f74746f6e20456d62726f69646572656420546f70' USING utf8mb4) COLLATE utf8mb4_unicode_ci),
    TRUE,
    1

FROM products p

WHERE p.product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

AND NOT EXISTS (

    SELECT 1
    FROM product_images pi
    WHERE pi.product_id = p.product_id
    AND pi.image_url = (CONVERT(X'696d616765732f70726f64756374732f746f70732d362e706e67' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

);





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
        WHERE product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030362d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030362d5853' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030362d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'53' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030362d53' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030362d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030362d4d' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030362d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030362d4c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030362d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030362d584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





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
        WHERE product_code = (CONVERT(X'746f70732d303036' USING utf8mb4) COLLATE utf8mb4_unicode_ci)
    ),

    (CONVERT(X'544f50532d3030362d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    (CONVERT(X'58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci),

    'DEFAULT',

    0,

    TRUE

)

ON DUPLICATE KEY UPDATE
    sku = product_variants.sku;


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

WHERE pv.sku = (CONVERT(X'544f50532d3030362d58584c' USING utf8mb4) COLLATE utf8mb4_unicode_ci)

ON DUPLICATE KEY UPDATE

    inventory_id = inventory.inventory_id;





COMMIT;


-- =========================================
-- VERIFY IMPORTED DATA
-- =========================================

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_product_images
FROM product_images;

SELECT COUNT(*) AS total_variants
FROM product_variants;

SELECT COUNT(*) AS inventory_records
FROM inventory;

SELECT SUM(stock_quantity) AS total_stock
FROM inventory;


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

GROUP BY c.category_id, c.category_name

ORDER BY c.category_name;



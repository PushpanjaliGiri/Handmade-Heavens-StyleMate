package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.AdminManagementRequest.*;
import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.repository.UserRepository;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.util.*;

@Service
public class AdminManagementService {

    private final JdbcTemplate jdbc;
    private final UserRepository users;

    public AdminManagementService(
        JdbcTemplate jdbc,
        UserRepository users
    ) {
        this.jdbc = jdbc;
        this.users = users;
    }

    // =====================================
    // ADMIN AUTHORIZATION
    // =====================================

    private User requireAdmin(String email) {

        User user = users.findByEmailIgnoreCase(email)
            .filter(User::isAccountActive)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED
                )
            );

        if (user.getRoles().stream().noneMatch(
            role -> "ADMIN".equals(role.getRoleName())
        )) {
            throw new ResponseStatusException(
                HttpStatus.FORBIDDEN,
                "Administrator access required"
            );
        }

        return user;
    }

    // =====================================
    // GET ALL PRODUCTS
    // =====================================

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getProducts(
        String email
    ) {

        requireAdmin(email);

        return jdbc.queryForList("""
            SELECT
                p.product_id AS productId,
                p.product_code AS productCode,
                p.product_name AS productName,
                p.category_id AS categoryId,
                c.category_name AS categoryName,
                p.description,
                p.price,
                p.original_price AS originalPrice,
                p.image_url AS imageUrl,
                p.badge,
                p.collection_name AS collectionName,
                p.is_featured AS featured,
                p.is_customizable AS customizable,
                p.is_tryon_enabled AS tryOnEnabled,
                p.is_active AS active,
                p.created_at AS createdAt
            FROM products p
            JOIN categories c
                ON c.category_id = p.category_id
            ORDER BY p.product_id DESC
            """);
    }

    // =====================================
    // CREATE PRODUCT
    // =====================================

    @Transactional
    public Map<String, Object> createProduct(
        String email,
        ProductRequest r
    ) {

        requireAdmin(email);
        validateProduct(r);

        Long existing = jdbc.queryForObject(
            """
            SELECT COUNT(*) FROM products
            WHERE product_code = ?
            """,
            Long.class,
            r.productCode()
        );

        if (existing != null && existing > 0) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Product code already exists"
            );
        }

        jdbc.update("""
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
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """,
            r.productCode(),
            r.categoryId(),
            r.productName().trim(),
            r.description(),
            r.price(),
            r.originalPrice(),
            r.imageUrl(),
            r.badge(),
            r.collectionName(),
            r.featured(),
            r.customizable(),
            r.tryOnEnabled(),
            r.active()
        );

        Long productId = jdbc.queryForObject(
            """
            SELECT product_id FROM products
            WHERE product_code = ?
            """,
            Long.class,
            r.productCode()
        );

        // Create an initial standard variant

        String sku = r.productCode() + "-STANDARD";

        jdbc.update("""
            INSERT INTO product_variants (
                product_id,
                sku,
                size,
                color,
                additional_price,
                is_active
            )
            VALUES (?, ?, 'STANDARD', 'DEFAULT', 0, TRUE)
            """,
            productId,
            sku
        );

        Long variantId = jdbc.queryForObject(
            """
            SELECT variant_id FROM product_variants
            WHERE sku = ?
            """,
            Long.class,
            sku
        );

        // New products begin with zero stock

        jdbc.update("""
            INSERT INTO inventory (
                variant_id,
                stock_quantity,
                reserved_quantity,
                low_stock_threshold
            )
            VALUES (?, 0, 0, 5)
            """,
            variantId
        );

        return Map.of(
            "success", true,
            "message", "Product created successfully",
            "productId", productId,
            "variantId", variantId
        );
    }

    // =====================================
    // UPDATE PRODUCT
    // =====================================

    @Transactional
    public Map<String, Object> updateProduct(
        String email,
        Long productId,
        ProductRequest r
    ) {

        requireAdmin(email);
        validateProduct(r);

        List<Map<String, Object>> current =
            jdbc.queryForList(
                """
                SELECT product_code
                FROM products
                WHERE product_id = ?
                FOR UPDATE
                """,
                productId
            );

        if (current.isEmpty()) {
            throw notFound("Product not found");
        }

        if (!r.productCode().equals(
                current.getFirst().get("product_code"))) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Existing product code cannot be changed"
            );
        }

        jdbc.update("""
            UPDATE products
            SET category_id = ?,
                product_name = ?,
                description = ?,
                price = ?,
                original_price = ?,
                image_url = ?,
                badge = ?,
                collection_name = ?,
                is_featured = ?,
                is_customizable = ?,
                is_tryon_enabled = ?,
                is_active = ?
            WHERE product_id = ?
            """,
            r.categoryId(),
            r.productName().trim(),
            r.description(),
            r.price(),
            r.originalPrice(),
            r.imageUrl(),
            r.badge(),
            r.collectionName(),
            r.featured(),
            r.customizable(),
            r.tryOnEnabled(),
            r.active(),
            productId
        );

        return Map.of(
            "success", true,
            "message", "Product updated successfully",
            "productId", productId
        );
    }

    // =====================================
    // ACTIVATE OR DEACTIVATE PRODUCT
    // =====================================

    @Transactional
    public Map<String, Object> changeProductStatus(
        String email,
        Long productId,
        boolean active
    ) {

        requireAdmin(email);

        Long count = jdbc.queryForObject(
            "SELECT COUNT(*) FROM products WHERE product_id = ?",
            Long.class,
            productId
        );

        if (count == null || count == 0) {
            throw notFound("Product not found");
        }

        jdbc.update("""
            UPDATE products
            SET is_active = ?
            WHERE product_id = ?
            """,
            active,
            productId
        );

        return Map.of(
            "success", true,
            "productId", productId,
            "active", active
        );
    }

    // =====================================
    // GET INVENTORY
    // =====================================

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getInventory(
        String email
    ) {

        requireAdmin(email);

        return jdbc.queryForList("""
            SELECT
                i.inventory_id AS inventoryId,
                v.variant_id AS variantId,
                p.product_code AS productCode,
                p.product_name AS productName,
                v.sku,
                v.size,
                v.color,
                i.stock_quantity AS stockQuantity,
                i.reserved_quantity AS reservedQuantity,
                i.stock_quantity - i.reserved_quantity
                    AS availableQuantity,
                i.low_stock_threshold AS lowStockThreshold,
                i.updated_at AS updatedAt
            FROM inventory i
            JOIN product_variants v
                ON v.variant_id = i.variant_id
            JOIN products p
                ON p.product_id = v.product_id
            ORDER BY p.product_id, v.variant_id
            """);
    }

    // =====================================
    // UPDATE INVENTORY
    // =====================================

    @Transactional
    public Map<String, Object> updateInventory(
        String email,
        Long variantId,
        StockRequest r
    ) {

        requireAdmin(email);

        List<Map<String, Object>> rows =
            jdbc.queryForList("""
                SELECT reserved_quantity
                FROM inventory
                WHERE variant_id = ?
                FOR UPDATE
                """,
                variantId
            );

        if (rows.isEmpty()) {
            throw notFound("Inventory not found");
        }

        int reserved = ((Number) rows.getFirst()
            .get("reserved_quantity")).intValue();

        if (r.stockQuantity() < reserved) {

            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Stock cannot be lower than reserved quantity"
            );
        }

        jdbc.update("""
            UPDATE inventory
            SET stock_quantity = ?,
                low_stock_threshold = ?
            WHERE variant_id = ?
            """,
            r.stockQuantity(),
            r.lowStockThreshold(),
            variantId
        );

        return Map.of(
            "success", true,
            "variantId", variantId,
            "stockQuantity", r.stockQuantity(),
            "reservedQuantity", reserved,
            "availableQuantity",
                r.stockQuantity() - reserved
        );
    }

    // =====================================
    // GET STORE SETTINGS
    // =====================================

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getSettings(
        String email
    ) {

        requireAdmin(email);

        return jdbc.queryForList("""
            SELECT
                setting_id AS settingId,
                setting_key AS settingKey,
                CAST(setting_value AS CHAR) AS valueJson,
                setting_group AS settingGroup,
                description,
                updated_at AS updatedAt
            FROM store_settings
            ORDER BY setting_group, setting_key
            """);
    }

    // =====================================
    // UPDATE STORE SETTINGS
    // =====================================

    @Transactional
    public Map<String, Object> updateSetting(
        String email,
        String key,
        SettingRequest request
    ) {

        requireAdmin(email);

        Long count = jdbc.queryForObject(
            """
            SELECT COUNT(*) FROM store_settings
            WHERE setting_key = ?
            """,
            Long.class,
            key
        );

        if (count == null || count == 0) {
            throw notFound("Setting not found");
        }

        Integer valid = jdbc.queryForObject(
            "SELECT JSON_VALID(?)",
            Integer.class,
            request.valueJson()
        );

        if (valid == null || valid != 1) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Invalid JSON setting value"
            );
        }

        jdbc.update("""
            UPDATE store_settings
            SET setting_value = CAST(? AS JSON)
            WHERE setting_key = ?
            """,
            request.valueJson(),
            key
        );

        return Map.of(
            "success", true,
            "settingKey", key,
            "message", "Setting saved successfully"
        );
    }

    // =====================================
    // PRODUCT VALIDATION
    // =====================================

    private void validateProduct(ProductRequest r) {

        if (r.originalPrice() != null
            && r.originalPrice().compareTo(r.price()) < 0) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Original price cannot be lower than selling price"
            );
        }

        Long count = jdbc.queryForObject(
            """
            SELECT COUNT(*) FROM categories
            WHERE category_id = ?
            AND is_active = TRUE
            """,
            Long.class,
            r.categoryId()
        );

        if (count == null || count == 0) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Invalid product category"
            );
        }
    }

    private ResponseStatusException notFound(
        String message
    ) {

        return new ResponseStatusException(
            HttpStatus.NOT_FOUND,
            message
        );
    }
}
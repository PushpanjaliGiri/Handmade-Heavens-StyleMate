
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.ProductVariant;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductVariantRepository
        extends JpaRepository<ProductVariant, Long> {

    // Get all variants of a product

    List<ProductVariant> findByProduct_ProductId(
            Long productId
    );

    // Get active variants by product ID

    List<ProductVariant>
        findByProduct_ProductIdAndIsActiveTrue(
            Long productId
    );

    // Get active variants by product code

    List<ProductVariant>
        findByProduct_ProductCodeAndIsActiveTrueOrderByVariantIdAsc(
            String productCode
    );

    // Find variant using SKU

    Optional<ProductVariant> findBySku(String sku);

    // Find variant using product, size and color

    Optional<ProductVariant>
        findByProduct_ProductIdAndSizeAndColorAndIsActiveTrue(
            Long productId,
            String size,
            String color
    );

    // Get all active variants

    List<ProductVariant> findByIsActiveTrue();

    // Check whether SKU already exists

    boolean existsBySku(String sku);

    // Count all active variants

    long countByIsActiveTrue();

    // Count active variants of a product

    long countByProduct_ProductIdAndIsActiveTrue(
            Long productId
    );
}

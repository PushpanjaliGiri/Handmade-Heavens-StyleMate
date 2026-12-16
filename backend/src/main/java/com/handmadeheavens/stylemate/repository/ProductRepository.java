
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Product;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository
        extends JpaRepository<Product, Long> {

    // Get all active products
    List<Product> findByIsActiveTrueOrderByProductIdAsc();

    // Find product using product code
    Optional<Product> findByProductCode(String productCode);

    // Find active product using product code
    Optional<Product> findByProductCodeAndIsActiveTrue(
            String productCode
    );

    // Get products by category slug
    List<Product> findByCategory_SlugAndIsActiveTrue(
            String slug
    );

    // Get featured products
    List<Product> findByIsFeaturedTrueAndIsActiveTrue();

    // Search products by name
    List<Product> findByProductNameContainingIgnoreCaseAndIsActiveTrue(
            String keyword
    );

    // Filter products by price range
    List<Product> findByPriceBetweenAndIsActiveTrue(
            BigDecimal minimumPrice,
            BigDecimal maximumPrice
    );

    // Sort products by price: low to high
    List<Product> findByIsActiveTrueOrderByPriceAsc();

    // Sort products by price: high to low
    List<Product> findByIsActiveTrueOrderByPriceDesc();

    // Get latest products
    List<Product> findByIsActiveTrueOrderByCreatedAtDesc();

    // Get customizable products
    List<Product> findByIsCustomizableTrueAndIsActiveTrue();

    // Check whether product code exists
    boolean existsByProductCode(String productCode);

    // Count active products
    long countByIsActiveTrue();

    // Count active products by category
    long countByCategory_SlugAndIsActiveTrue(
            String slug
    );
}

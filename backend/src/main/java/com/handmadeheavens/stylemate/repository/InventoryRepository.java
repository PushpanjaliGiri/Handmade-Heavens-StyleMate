
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Inventory;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.persistence.LockModeType;

import java.util.List;
import java.util.Optional;

@Repository
public interface InventoryRepository
        extends JpaRepository<Inventory, Long> {

    // Find inventory by variant ID

    Optional<Inventory> findByVariant_VariantId(
            Long variantId
    );

    // Get inventory records by product ID

    List<Inventory> findByVariant_Product_ProductId(
            Long productId
    );

    // Get inventory records by product code

    List<Inventory> findByVariant_Product_ProductCode(
            String productCode
    );

    // Calculate total available stock for a product

    @Query("""
        SELECT COALESCE(
            SUM(i.stockQuantity - i.reservedQuantity), 0
        )
        FROM Inventory i
        WHERE i.variant.product.productId = :productId
        AND i.variant.isActive = true
        """)
    Long getAvailableStockByProductId(
            @Param("productId") Long productId
    );

    // Calculate total physical stock

    @Query("""
        SELECT COALESCE(SUM(i.stockQuantity), 0)
        FROM Inventory i
        """)
    Long getTotalStock();

    // Calculate total reserved stock

    @Query("""
        SELECT COALESCE(SUM(i.reservedQuantity), 0)
        FROM Inventory i
        """)
    Long getTotalReservedStock();

    // Calculate total available stock

    @Query("""
        SELECT COALESCE(
            SUM(i.stockQuantity - i.reservedQuantity), 0
        )
        FROM Inventory i
        """)
    Long getTotalAvailableStock();

    // Retrieve low-stock inventory records

    @Query("""
        SELECT i FROM Inventory i
        WHERE (i.stockQuantity - i.reservedQuantity)
              <= i.lowStockThreshold
        AND (i.stockQuantity - i.reservedQuantity) > 0
        """)
    List<Inventory> findLowStockItems();

    // Retrieve out-of-stock inventory records

    @Query("""
        SELECT i FROM Inventory i
        WHERE i.stockQuantity <= i.reservedQuantity
        """)
    List<Inventory> findOutOfStockItems();

    // Lock inventory during future order processing

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT i FROM Inventory i
        WHERE i.variant.variantId = :variantId
        """)
    Optional<Inventory> findByVariantIdForUpdate(
            @Param("variantId") Long variantId
    );
}

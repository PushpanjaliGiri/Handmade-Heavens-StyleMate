
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.WishlistItem;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface WishlistRepository
        extends JpaRepository<WishlistItem, Long> {

    // Retrieve all saved products for a customer

    @EntityGraph(attributePaths = {
        "product",
        "product.category"
    })
    List<WishlistItem>
        findByUser_UserIdOrderByCreatedAtDesc(
            Long userId
    );

    // Find a particular product in the wishlist

    Optional<WishlistItem>
        findByUser_UserIdAndProduct_ProductId(
            Long userId,
            Long productId
    );

    // Find wishlist item with customer ownership

    Optional<WishlistItem>
        findByWishlistItemIdAndUser_UserId(
            Long wishlistItemId,
            Long userId
    );

    // Find wishlist item using product code

    Optional<WishlistItem>
        findByUser_UserIdAndProduct_ProductCode(
            Long userId,
            String productCode
    );

    // Check whether product is already saved

    boolean existsByUser_UserIdAndProduct_ProductId(
            Long userId,
            Long productId
    );

    // Count customer's saved products

    long countByUser_UserId(
            Long userId
    );

    // Remove a specific product from wishlist

    long deleteByUser_UserIdAndProduct_ProductId(
            Long userId,
            Long productId
    );

    // Remove wishlist item with ownership check

    long deleteByWishlistItemIdAndUser_UserId(
            Long wishlistItemId,
            Long userId
    );

    // Clear customer's entire wishlist

    long deleteByUser_UserId(
            Long userId
    );
}

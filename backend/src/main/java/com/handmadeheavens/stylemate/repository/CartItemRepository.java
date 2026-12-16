
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.CartItem;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CartItemRepository
        extends JpaRepository<CartItem, Long> {

    // Retrieve all items in a customer's cart

    @EntityGraph(attributePaths = {
        "variant",
        "variant.product",
        "variant.product.category"
    })
    List<CartItem> findByCart_CartIdOrderByCartItemIdAsc(
            Long cartId
    );

    // Find an existing product variant in the cart

    Optional<CartItem>
        findByCart_CartIdAndVariant_VariantId(
            Long cartId,
            Long variantId
    );

    // Find a cart item belonging to a particular cart

    Optional<CartItem>
        findByCartItemIdAndCart_CartId(
            Long cartItemId,
            Long cartId
    );

    // Find a cart item belonging to a particular user

    Optional<CartItem>
        findByCartItemIdAndCart_User_UserId(
            Long cartItemId,
            Long userId
    );

    // Check whether a variant already exists in the cart

    boolean existsByCart_CartIdAndVariant_VariantId(
            Long cartId,
            Long variantId
    );

    // Count distinct cart items

    long countByCart_CartId(
            Long cartId
    );

    // Calculate total quantity of all cart items

    @Query("""
        SELECT COALESCE(SUM(ci.quantity), 0)
        FROM CartItem ci
        WHERE ci.cart.cartId = :cartId
        """)
    Long getTotalQuantity(
            @Param("cartId") Long cartId
    );

    // Remove a particular item from a customer's cart

    long deleteByCartItemIdAndCart_CartId(
            Long cartItemId,
            Long cartId
    );

    // Clear all items from a customer's cart

    long deleteByCart_CartId(
            Long cartId
    );
}

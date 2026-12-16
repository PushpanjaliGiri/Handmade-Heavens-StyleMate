
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.WishlistItem;
import com.handmadeheavens.stylemate.entity.Product;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record WishlistResponse(

        Long wishlistItemId,
        Long productId,
        String id,
        String name,
        String category,
        String categoryName,
        String image,
        String fallbackImage,
        BigDecimal price,
        BigDecimal oldPrice,
        int discount,
        String description,
        String badge,
        String collection,
        boolean customizable,
        boolean tryOn,
        long availableStock,
        boolean inStock,
        boolean active,
        LocalDateTime addedAt

) {

    public static WishlistResponse fromEntity(
            WishlistItem wishlistItem,
            long availableStock
    ) {

        Product product = wishlistItem.getProduct();

        ProductResponse details =
                ProductResponse.fromEntity(product);

        // Check product availability

        boolean active =
                Boolean.TRUE.equals(
                    product.getIsActive()
                )

                && Boolean.TRUE.equals(
                    product.getCategory().getIsActive()
                );

        // Calculate available stock

        long stock = active
                ? Math.max(0, availableStock)
                : 0;

        boolean inStock = active && stock > 0;

        // Return wishlist product details

        return new WishlistResponse(

                wishlistItem.getWishlistItemId(),

                product.getProductId(),

                details.id(),

                details.name(),

                details.category(),

                details.categoryName(),

                details.image(),

                details.fallbackImage(),

                details.price(),

                details.oldPrice(),

                details.discount(),

                details.description(),

                details.badge(),

                details.collection(),

                details.customizable(),

                details.tryOn(),

                stock,

                inStock,

                active,

                wishlistItem.getCreatedAt()
        );
    }
}

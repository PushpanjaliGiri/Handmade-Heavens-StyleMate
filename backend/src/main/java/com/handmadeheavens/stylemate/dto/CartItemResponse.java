
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.CartItem;
import com.handmadeheavens.stylemate.entity.Product;
import com.handmadeheavens.stylemate.entity.ProductVariant;
import com.handmadeheavens.stylemate.entity.Inventory;

import java.math.BigDecimal;

public record CartItemResponse(

        Long cartItemId,
        Long variantId,
        String id,
        String name,
        String category,
        String categoryName,
        String image,
        String fallbackImage,
        String sku,
        String size,
        String color,
        BigDecimal price,
        BigDecimal oldPrice,
        int quantity,
        BigDecimal total,
        BigDecimal originalTotal,
        BigDecimal discount,
        int availableQuantity,
        boolean inStock,
        boolean canCheckout,
        String stockStatus

) {

    public static CartItemResponse fromEntity(
            CartItem cartItem,
            Inventory inventory
    ) {

        ProductVariant variant = cartItem.getVariant();

        Product product = variant.getProduct();

        // Calculate additional variant price

        BigDecimal additionalPrice =
                variant.getAdditionalPrice() == null
                    ? BigDecimal.ZERO
                    : variant.getAdditionalPrice();

        // Calculate current selling price

        BigDecimal price = product.getPrice()
                .add(additionalPrice);

        // Calculate original price

        BigDecimal oldPrice =
                product.getOriginalPrice() == null
                    ? price
                    : product.getOriginalPrice()
                        .add(additionalPrice);

        // Calculate quantity and totals

        int quantity = cartItem.getQuantity();

        BigDecimal total = price.multiply(
                BigDecimal.valueOf(quantity)
        );

        BigDecimal originalTotal = oldPrice.multiply(
                BigDecimal.valueOf(quantity)
        );

        BigDecimal discount = originalTotal
                .subtract(total)
                .max(BigDecimal.ZERO);

        // Check product and variant availability

        boolean active =
                Boolean.TRUE.equals(product.getIsActive())

                && Boolean.TRUE.equals(
                    variant.getIsActive()
                )

                && Boolean.TRUE.equals(
                    product.getCategory().getIsActive()
                );

        // Calculate available stock

        int availableQuantity =
                inventory == null || !active
                    ? 0
                    : inventory.getAvailableQuantity();

        boolean inStock =
                active && availableQuantity > 0;

        boolean canCheckout =
                inStock && availableQuantity >= quantity;

        // Determine stock status

        String stockStatus;

        if (!active) {

            stockStatus = "UNAVAILABLE";

        } else if (availableQuantity == 0) {

            stockStatus = "OUT_OF_STOCK";

        } else if (availableQuantity < quantity) {

            stockStatus = "INSUFFICIENT_STOCK";

        } else if (inventory.isLowStock()) {

            stockStatus = "LOW_STOCK";

        } else {

            stockStatus = "IN_STOCK";
        }

        // Return frontend-compatible response

        return new CartItemResponse(

                cartItem.getCartItemId(),

                variant.getVariantId(),

                product.getProductCode(),

                product.getProductName(),

                product.getCategory().getSlug(),

                product.getCategory().getCategoryName(),

                product.getImageUrl(),

                product.getCategory().getImageUrl(),

                variant.getSku(),

                variant.getSize(),

                variant.getColor(),

                price,

                oldPrice,

                quantity,

                total,

                originalTotal,

                discount,

                availableQuantity,

                inStock,

                canCheckout,

                stockStatus
        );
    }
}

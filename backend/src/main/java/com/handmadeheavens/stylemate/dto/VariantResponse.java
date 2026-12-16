
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.ProductVariant;
import com.handmadeheavens.stylemate.entity.Inventory;

import java.math.BigDecimal;

public record VariantResponse(

        Long variantId,
        String productCode,
        String sku,
        String size,
        String color,
        BigDecimal basePrice,
        BigDecimal additionalPrice,
        BigDecimal finalPrice,
        int availableQuantity,
        boolean inStock,
        String stockStatus

) {

    public static VariantResponse fromEntity(
            ProductVariant variant,
            Inventory inventory
    ) {

        BigDecimal basePrice =
                variant.getProduct().getPrice();

        BigDecimal additionalPrice =
                variant.getAdditionalPrice() == null
                        ? BigDecimal.ZERO
                        : variant.getAdditionalPrice();

        BigDecimal finalPrice =
                basePrice.add(additionalPrice);

        int availableQuantity = inventory == null
                ? 0
                : inventory.getAvailableQuantity();

        boolean active =
                Boolean.TRUE.equals(variant.getIsActive());

        boolean inStock =
                active && availableQuantity > 0;

        String stockStatus;

        if (!active) {

            stockStatus = "UNAVAILABLE";

        } else if (availableQuantity == 0) {

            stockStatus = "OUT_OF_STOCK";

        } else if (inventory != null
                && inventory.isLowStock()) {

            stockStatus = "LOW_STOCK";

        } else {

            stockStatus = "IN_STOCK";
        }

        return new VariantResponse(

                variant.getVariantId(),
                variant.getProduct().getProductCode(),
                variant.getSku(),
                variant.getSize(),
                variant.getColor(),
                basePrice,
                additionalPrice,
                finalPrice,
                active ? availableQuantity : 0,
                inStock,
                stockStatus
        );
    }
}

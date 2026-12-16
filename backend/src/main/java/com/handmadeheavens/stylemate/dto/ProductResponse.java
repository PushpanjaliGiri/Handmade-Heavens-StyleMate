
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Product;

import java.math.BigDecimal;
import java.math.RoundingMode;

public record ProductResponse(

        Long productId,
        String id,
        String name,
        String category,
        String categoryName,
        BigDecimal price,
        BigDecimal oldPrice,
        String image,
        String fallbackImage,
        String description,
        String badge,
        String collection,
        boolean featured,
        boolean customizable,
        boolean tryOn,
        int discount

) {

    public static ProductResponse fromEntity(Product product) {

        BigDecimal price = product.getPrice();

        BigDecimal oldPrice = product.getOriginalPrice();

        if (oldPrice == null) {
            oldPrice = price;
        }

        int discount = 0;

        if (oldPrice.signum() > 0
                && oldPrice.compareTo(price) > 0) {

            discount = oldPrice.subtract(price)
                    .multiply(BigDecimal.valueOf(100))
                    .divide(
                        oldPrice,
                        0,
                        RoundingMode.HALF_UP
                    )
                    .intValue();
        }

        return new ProductResponse(

                product.getProductId(),

                product.getProductCode(),

                product.getProductName(),

                product.getCategory().getSlug(),

                product.getCategory().getCategoryName(),

                price,

                oldPrice,

                product.getImageUrl(),

                product.getCategory().getImageUrl(),

                product.getDescription(),

                product.getBadge(),

                product.getCollectionName(),

                Boolean.TRUE.equals(
                    product.getIsFeatured()
                ),

                Boolean.TRUE.equals(
                    product.getIsCustomizable()
                ),

                Boolean.TRUE.equals(
                    product.getIsTryonEnabled()
                ),

                discount
        );
    }
}

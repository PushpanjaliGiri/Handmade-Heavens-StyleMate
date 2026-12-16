package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.OrderItem;
import java.math.BigDecimal;

public record OrderItemResponse(

    Long orderItemId,
    Long variantId,
    String productCode,
    String productName,
    String size,
    String color,
    BigDecimal unitPrice,
    Integer quantity,
    BigDecimal totalPrice

) {

    public static OrderItemResponse fromEntity(
        OrderItem item
    ) {

        return new OrderItemResponse(

            item.getOrderItemId(),

            item.getVariant() == null
                ? null
                : item.getVariant().getVariantId(),

            item.getProductCode(),
            item.getProductName(),
            item.getSize(),
            item.getColor(),
            item.getUnitPrice(),
            item.getQuantity(),
            item.getTotalPrice()
        );
    }
}
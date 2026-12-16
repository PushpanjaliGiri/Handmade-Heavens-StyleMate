
package com.handmadeheavens.stylemate.dto;

import java.math.BigDecimal;
import java.util.List;

public record CartResponse(

        Long cartId,
        List<CartItemResponse> items,
        int totalItems,
        int totalQuantity,
        BigDecimal originalPrice,
        BigDecimal subtotal,
        BigDecimal discount,
        boolean empty,
        boolean canCheckout

) {

    // Create complete shopping cart response

    public static CartResponse fromItems(
            Long cartId,
            List<CartItemResponse> cartItems
    ) {

        List<CartItemResponse> items =
                List.copyOf(cartItems);

        // Count distinct cart items

        int totalItems = items.size();

        // Calculate total product quantity

        int totalQuantity = items.stream()
                .mapToInt(CartItemResponse::quantity)
                .sum();

        // Calculate original total price

        BigDecimal originalPrice = items.stream()
                .map(CartItemResponse::originalTotal)
                .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add
                );

        // Calculate current selling price

        BigDecimal subtotal = items.stream()
                .map(CartItemResponse::total)
                .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add
                );

        // Calculate total product discount

        BigDecimal discount = items.stream()
                .map(CartItemResponse::discount)
                .reduce(
                    BigDecimal.ZERO,
                    BigDecimal::add
                );

        // Check whether cart is empty

        boolean empty = items.isEmpty();

        // Check whether all products can be purchased

        boolean canCheckout = !empty
                && items.stream()
                    .allMatch(
                        CartItemResponse::canCheckout
                    );

        return new CartResponse(

                cartId,
                items,
                totalItems,
                totalQuantity,
                originalPrice,
                subtotal,
                discount,
                empty,
                canCheckout
        );
    }

    // Return an empty cart response

    public static CartResponse emptyCart(
            Long cartId
    ) {

        return fromItems(
                cartId,
                List.of()
        );
    }
}

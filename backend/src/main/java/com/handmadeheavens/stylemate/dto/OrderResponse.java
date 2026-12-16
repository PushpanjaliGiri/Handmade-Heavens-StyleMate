package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Order;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

public record OrderResponse(

    Long orderId,
    String orderNumber,
    String customerName,
    String customerEmail,
    String customerPhone,
    String alternatePhone,

    Map<String, Object> deliveryAddress,

    List<OrderItemResponse> items,

    BigDecimal subtotal,
    BigDecimal discount,
    BigDecimal shippingCharge,
    BigDecimal totalAmount,

    String paymentMethod,
    String orderStatus,
    String customerNotes,

    LocalDateTime createdAt,
    LocalDateTime updatedAt

) {

    public static OrderResponse fromEntity(

        Order order,
        List<OrderItemResponse> items

    ) {

        return new OrderResponse(

            order.getOrderId(),
            order.getOrderNumber(),
            order.getCustomerName(),
            order.getCustomerEmail(),
            order.getCustomerPhone(),
            order.getAlternatePhone(),

            order.getDeliveryAddress(),

            items,

            order.getSubtotal(),
            order.getDiscount(),
            order.getShippingCharge(),
            order.getTotalAmount(),

            order.getPaymentMethod().name(),
            order.getOrderStatus().name(),
            order.getCustomerNotes(),

            order.getCreatedAt(),
            order.getUpdatedAt()
        );
    }
}
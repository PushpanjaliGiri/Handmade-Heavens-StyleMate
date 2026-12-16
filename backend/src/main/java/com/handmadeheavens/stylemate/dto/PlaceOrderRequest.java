package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Order;
import jakarta.validation.constraints.*;

public record PlaceOrderRequest(

    @NotNull(message = "Delivery address is required")
    @Positive
    Long addressId,

    @NotNull(message = "Payment method is required")
    Order.PaymentMethod paymentMethod,

    @Size(max = 1000)
    String customerNotes,

    @NotNull
    @AssertTrue(message = "Please confirm your order")
    Boolean consent

) {}
package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.*;

public record CheckoutRequest(

    @NotNull(message = "Select a delivery address")
    @Positive
    Long addressId

) {}
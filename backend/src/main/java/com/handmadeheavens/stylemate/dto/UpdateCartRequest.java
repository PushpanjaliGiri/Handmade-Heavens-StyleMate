
package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.*;

public record UpdateCartRequest(

        @NotNull(message = "Quantity is required")

        @Min(
            value = 1,
            message = "Quantity must be at least 1"
        )

        @Max(
            value = 100,
            message = "Quantity cannot exceed 100"
        )

        Integer quantity

) {
}

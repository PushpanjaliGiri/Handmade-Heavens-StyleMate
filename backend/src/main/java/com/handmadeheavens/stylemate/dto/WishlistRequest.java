
package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record WishlistRequest(

        @NotBlank(
            message = "Product code is required"
        )

        @Size(
            max = 50,
            message = "Product code cannot exceed 50 characters"
        )

        String productCode

) {
}

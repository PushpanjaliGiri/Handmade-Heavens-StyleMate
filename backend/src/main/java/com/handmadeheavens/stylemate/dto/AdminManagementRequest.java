package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.*;
import java.math.BigDecimal;

public final class AdminManagementRequest {

    private AdminManagementRequest() {}

    public record ProductRequest(

        @NotBlank
        @Pattern(regexp = "^[a-z0-9-]{3,50}$")
        String productCode,

        @NotNull
        @Positive
        Long categoryId,

        @NotBlank
        @Size(max = 200)
        String productName,

        @Size(max = 5000)
        String description,

        @NotNull
        @DecimalMin("0.01")
        @Digits(integer = 10, fraction = 2)
        BigDecimal price,

        @DecimalMin("0.01")
        @Digits(integer = 10, fraction = 2)
        BigDecimal originalPrice,

        @Size(max = 500)
        String imageUrl,

        @Size(max = 50)
        String badge,

        @Size(max = 100)
        String collectionName,

        boolean featured,

        boolean customizable,

        boolean tryOnEnabled,

        boolean active

    ) {}

    public record StockRequest(

        @NotNull
        @Min(0)
        @Max(1000000)
        Integer stockQuantity,

        @NotNull
        @Min(0)
        @Max(1000000)
        Integer lowStockThreshold

    ) {}

    public record ProductStatusRequest(

        @NotNull
        Boolean active

    ) {}

    public record SettingRequest(

        @NotBlank
        @Size(max = 10000)
        String valueJson

    ) {}
}
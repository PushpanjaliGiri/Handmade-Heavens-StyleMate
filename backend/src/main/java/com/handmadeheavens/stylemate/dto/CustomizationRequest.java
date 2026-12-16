package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.*;

import java.math.BigDecimal;
import java.time.LocalDate;

public record CustomizationRequest(

    @NotBlank
    @Size(max = 100)
    String category,

    @Size(max = 50)
    String productCode,

    @Size(max = 100)
    String preferredColor,

    @Size(max = 50)
    String preferredSize,

    @Size(max = 2000)
    String measurements,

    @NotNull
    @Min(1)
    @Max(100)
    Integer quantity,

    @Size(max = 100)
    String occasion,

    @DecimalMin("0.00")
    @Digits(integer = 10, fraction = 2)
    BigDecimal customerBudget,

    @FutureOrPresent
    LocalDate preferredDate,

    @NotBlank
    @Size(min = 10, max = 5000)
    String designDescription,

    @NotNull
    @AssertTrue
    Boolean consent

) {}
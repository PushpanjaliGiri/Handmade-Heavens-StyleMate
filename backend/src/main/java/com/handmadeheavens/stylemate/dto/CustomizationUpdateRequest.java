package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Customization;

import jakarta.validation.constraints.*;
import java.math.BigDecimal;
import java.time.LocalDate;

public record CustomizationUpdateRequest(

    @NotNull
    Customization.RequestStatus requestStatus,

    @DecimalMin("0.00")
    @Digits(integer = 10, fraction = 2)
    BigDecimal quotationAmount,

    @FutureOrPresent
    LocalDate estimatedCompletion,

    @Size(max = 2000)
    String adminNotes

) {}
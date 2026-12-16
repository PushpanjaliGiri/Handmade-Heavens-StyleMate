package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Shipment;
import jakarta.validation.constraints.*;
import java.time.LocalDate;

public record ShipmentUpdateRequest(

    @Size(max = 100)
    String courierName,

    @Size(max = 100)
    String trackingNumber,

    @NotNull
    Shipment.ShipmentStatus shipmentStatus,

    LocalDate expectedDelivery

) {}
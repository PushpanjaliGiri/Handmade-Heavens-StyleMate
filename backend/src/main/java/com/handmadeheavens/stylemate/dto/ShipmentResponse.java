package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Shipment;

import java.time.LocalDate;
import java.time.LocalDateTime;

public record ShipmentResponse(

    Long shipmentId,
    String orderNumber,
    String courierName,
    String trackingNumber,
    String shipmentStatus,
    LocalDateTime shippedAt,
    LocalDate expectedDelivery,
    LocalDateTime deliveredAt,
    LocalDateTime createdAt

) {

    public static ShipmentResponse fromEntity(
        Shipment shipment
    ) {

        return new ShipmentResponse(
            shipment.getShipmentId(),
            shipment.getOrder().getOrderNumber(),
            shipment.getCourierName(),
            shipment.getTrackingNumber(),
            shipment.getShipmentStatus().name(),
            shipment.getShippedAt(),
            shipment.getExpectedDelivery(),
            shipment.getDeliveredAt(),
            shipment.getCreatedAt()
        );
    }
}
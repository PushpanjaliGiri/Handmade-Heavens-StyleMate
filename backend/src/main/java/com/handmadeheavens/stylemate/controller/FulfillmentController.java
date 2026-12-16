package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.*;
import com.handmadeheavens.stylemate.service.FulfillmentService;

import jakarta.validation.Valid;

import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class FulfillmentController {

    private final FulfillmentService service;

    public FulfillmentController(
        FulfillmentService service
    ) {
        this.service = service;
    }

    @GetMapping("/orders/{orderNumber}/payments")
    public List<PaymentResponse> getPayments(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {
        return service.getPayments(
            authentication.getName(),
            orderNumber
        );
    }

    @GetMapping("/orders/{orderNumber}/shipments")
    public List<ShipmentResponse> getShipments(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {
        return service.getShipments(
            authentication.getName(),
            orderNumber
        );
    }

    @PatchMapping("/admin/orders/{orderNumber}/shipment")
    public ShipmentResponse updateShipment(
        @PathVariable("orderNumber") String orderNumber,
        @Valid @RequestBody ShipmentUpdateRequest request,
        Authentication authentication
    ) {
        return service.updateShipment(
            authentication.getName(),
            orderNumber,
            request
        );
    }

    @PostMapping("/admin/orders/{orderNumber}/payment/confirm-cod")
    public PaymentResponse confirmCod(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {
        return service.confirmCodPayment(
            authentication.getName(),
            orderNumber
        );
    }
}
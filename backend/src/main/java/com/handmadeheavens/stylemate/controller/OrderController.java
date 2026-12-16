package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.*;
import com.handmadeheavens.stylemate.service.OrderService;

import jakarta.validation.Valid;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @PostMapping
    public ResponseEntity<OrderResponse> placeOrder(
        @Valid @RequestBody PlaceOrderRequest request,
        Authentication authentication
    ) {

        return ResponseEntity
            .status(HttpStatus.CREATED)
            .body(
                orderService.placeOrder(
                    authentication.getName(),
                    request
                )
            );
    }

    @GetMapping
    public List<OrderResponse> getOrders(
        Authentication authentication
    ) {

        return orderService.getOrders(
            authentication.getName()
        );
    }

    @GetMapping("/{orderNumber}")
    public OrderResponse getOrder(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {

        return orderService.getOrder(
            authentication.getName(),
            orderNumber
        );
    }

    @PostMapping("/{orderNumber}/cancel")
    public OrderResponse cancelOrder(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {

        return orderService.cancelOrder(
            authentication.getName(),
            orderNumber
        );
    }

    @GetMapping("/{orderNumber}/history")
    public List<OrderStatusHistoryResponse> getHistory(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {

        return orderService.getHistory(
            authentication.getName(),
            orderNumber
        );
    }
}
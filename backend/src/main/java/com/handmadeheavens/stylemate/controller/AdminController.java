package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.entity.Order;
import com.handmadeheavens.stylemate.service.AdminService;

import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminController {

    private final AdminService service;

    public AdminController(AdminService service) {
        this.service = service;
    }

    @GetMapping("/dashboard")
    public Map<String, Object> dashboard(
        Authentication authentication
    ) {

        return service.dashboard(
            authentication.getName()
        );
    }

    @GetMapping("/customers")
    public List<Map<String, Object>> getCustomers(
        Authentication authentication
    ) {

        return service.getCustomers(
            authentication.getName()
        );
    }

    @GetMapping("/customers/{customerId}")
    public Map<String, Object> getCustomer(
        @PathVariable("customerId") Long customerId,
        Authentication authentication
    ) {

        return service.getCustomer(
            authentication.getName(),
            customerId
        );
    }

    @GetMapping("/orders")
    public List<Map<String, Object>> getOrders(
        @RequestParam(
            name = "status",
            required = false
        )
        Order.OrderStatus status,
        Authentication authentication
    ) {

        return service.getOrders(
            authentication.getName(),
            status
        );
    }

    @GetMapping("/orders/{orderNumber}")
    public Map<String, Object> getOrder(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {

        return service.getOrder(
            authentication.getName(),
            orderNumber
        );
    }

    @PatchMapping("/orders/{orderNumber}/confirm")
    public Map<String, Object> confirmOrder(
        @PathVariable("orderNumber") String orderNumber,
        Authentication authentication
    ) {

        return service.confirmOrder(
            authentication.getName(),
            orderNumber
        );
    }
}
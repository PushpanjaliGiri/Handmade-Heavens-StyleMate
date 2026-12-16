package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.CheckoutRequest;
import com.handmadeheavens.stylemate.service.CheckoutService;

import jakarta.validation.Valid;

import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/checkout")
public class CheckoutController {

    private final CheckoutService checkoutService;

    public CheckoutController(
        CheckoutService checkoutService
    ) {
        this.checkoutService = checkoutService;
    }

    @PostMapping("/summary")
    public Map<String, Object> getSummary(
        @Valid @RequestBody CheckoutRequest request,
        Authentication authentication
    ) {

        return checkoutService.getSummary(
            authentication.getName(),
            request
        );
    }
}
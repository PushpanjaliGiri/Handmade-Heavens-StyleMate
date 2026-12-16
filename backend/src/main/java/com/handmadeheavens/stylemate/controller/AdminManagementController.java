package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.AdminManagementRequest.*;
import com.handmadeheavens.stylemate.service.AdminManagementService;

import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminManagementController {

    private final AdminManagementService service;

    public AdminManagementController(
        AdminManagementService service
    ) {
        this.service = service;
    }

    @GetMapping("/products")
    public List<Map<String, Object>> getProducts(
        Authentication auth
    ) {
        return service.getProducts(auth.getName());
    }

    @PostMapping("/products")
    public ResponseEntity<Map<String, Object>> createProduct(
        @Valid @RequestBody ProductRequest request,
        Authentication auth
    ) {
        return ResponseEntity
            .status(HttpStatus.CREATED)
            .body(service.createProduct(
                auth.getName(),
                request
            ));
    }

    @PutMapping("/products/{productId}")
    public Map<String, Object> updateProduct(
        @PathVariable("productId") Long productId,
        @Valid @RequestBody ProductRequest request,
        Authentication auth
    ) {
        return service.updateProduct(
            auth.getName(),
            productId,
            request
        );
    }

    @PatchMapping("/products/{productId}/status")
    public Map<String, Object> updateStatus(
        @PathVariable("productId") Long productId,
        @Valid @RequestBody ProductStatusRequest request,
        Authentication auth
    ) {
        return service.changeProductStatus(
            auth.getName(),
            productId,
            request.active()
        );
    }

    @GetMapping("/inventory")
    public List<Map<String, Object>> getInventory(
        Authentication auth
    ) {
        return service.getInventory(auth.getName());
    }

    @PatchMapping("/inventory/{variantId}")
    public Map<String, Object> updateInventory(
        @PathVariable("variantId") Long variantId,
        @Valid @RequestBody StockRequest request,
        Authentication auth
    ) {
        return service.updateInventory(
            auth.getName(),
            variantId,
            request
        );
    }

    @GetMapping("/settings")
    public List<Map<String, Object>> getSettings(
        Authentication auth
    ) {
        return service.getSettings(auth.getName());
    }

    @PatchMapping("/settings/{key}")
    public Map<String, Object> updateSetting(
        @PathVariable("key") String key,
        @Valid @RequestBody SettingRequest request,
        Authentication auth
    ) {
        return service.updateSetting(
            auth.getName(),
            key,
            request
        );
    }
}
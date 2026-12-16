
package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.VariantResponse;
import com.handmadeheavens.stylemate.service.InventoryService;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class InventoryController {

    private final InventoryService inventoryService;

    public InventoryController(
            InventoryService inventoryService
    ) {
        this.inventoryService = inventoryService;
    }

    // =========================================
    // PUBLIC PRODUCT INVENTORY APIs
    // =========================================

    // Get product sizes, variants and stock

    @GetMapping("/products/{productCode}/variants")
    public ResponseEntity<List<VariantResponse>>
            getProductVariants(

            @PathVariable("productCode")
            String productCode

    ) {

        return ResponseEntity.ok(
                inventoryService.getProductVariants(
                    productCode
                )
        );
    }

    // Get available stock for a product

    @GetMapping("/products/{productCode}/stock")
    public ResponseEntity<Map<String, Object>>
            getProductStock(

            @PathVariable("productCode")
            String productCode

    ) {

        long availableStock =
                inventoryService.getProductAvailableStock(
                    productCode
                );

        return ResponseEntity.ok(
                Map.of(
                    "success", true,
                    "productCode", productCode,
                    "availableStock", availableStock,
                    "inStock", availableStock > 0
                )
        );
    }

    // Get individual variant details

    @GetMapping("/products/variants/{variantId}")
    public ResponseEntity<VariantResponse> getVariant(

            @PathVariable("variantId")
            Long variantId

    ) {

        return ResponseEntity.ok(
                inventoryService.getVariantById(variantId)
        );
    }

    // Check requested quantity availability

    @GetMapping("/products/variants/{variantId}/availability")
    public ResponseEntity<Map<String, Object>>
            checkAvailability(

            @PathVariable("variantId")
            Long variantId,

            @RequestParam(
                name = "quantity",
                defaultValue = "1"
            )
            int quantity

    ) {

        boolean available =
                inventoryService.isStockAvailable(
                    variantId,
                    quantity
                );

        return ResponseEntity.ok(
                Map.of(
                    "success", true,
                    "variantId", variantId,
                    "requestedQuantity", quantity,
                    "available", available
                )
        );
    }

    // =========================================
    // ADMIN INVENTORY APIs
    // =========================================

    // Get complete inventory summary

    @GetMapping("/admin/inventory/summary")
    public ResponseEntity<Map<String, Object>>
            getInventorySummary() {

        return ResponseEntity.ok(
                inventoryService.getInventorySummary()
        );
    }

    // Get low-stock variants

    @GetMapping("/admin/inventory/low-stock")
    public ResponseEntity<List<VariantResponse>>
            getLowStockVariants() {

        return ResponseEntity.ok(
                inventoryService.getLowStockVariants()
        );
    }

    // Get out-of-stock variants

    @GetMapping("/admin/inventory/out-of-stock")
    public ResponseEntity<List<VariantResponse>>
            getOutOfStockVariants() {

        return ResponseEntity.ok(
                inventoryService.getOutOfStockVariants()
        );
    }
}


package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.ProductResponse;
import com.handmadeheavens.stylemate.service.ProductService;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/products")
public class ProductController {

    private final ProductService productService;

    public ProductController(
            ProductService productService
    ) {
        this.productService = productService;
    }

    // Get all products with optional filters

    @GetMapping
    public ResponseEntity<List<ProductResponse>> getProducts(

            @RequestParam(name = "category", required = false)
            String category,

            @RequestParam(name = "keyword", required = false)
            String keyword,

            @RequestParam(name = "minPrice", required = false)
            BigDecimal minPrice,

            @RequestParam(name = "maxPrice", required = false)
            BigDecimal maxPrice,

            @RequestParam(name = "sort", required = false)
            String sort

    ) {

        return ResponseEntity.ok(
                productService.filterProducts(
                        category,
                        keyword,
                        minPrice,
                        maxPrice,
                        sort
                )
        );
    }

    // Get individual product details

    @GetMapping("/{productCode}")
    public ResponseEntity<ProductResponse> getProduct(

            @PathVariable("productCode")
            String productCode

    ) {

        return ResponseEntity.ok(
                productService.getProductByCode(productCode)
        );
    }

    // Get products by category

    @GetMapping("/category/{slug}")
    public ResponseEntity<List<ProductResponse>> getByCategory(

            @PathVariable("slug")
            String slug

    ) {

        return ResponseEntity.ok(
                productService.getProductsByCategory(slug)
        );
    }

    // Get featured products

    @GetMapping("/featured")
    public ResponseEntity<List<ProductResponse>>
            getFeaturedProducts() {

        return ResponseEntity.ok(
                productService.getFeaturedProducts()
        );
    }

    // Get customizable products

    @GetMapping("/customizable")
    public ResponseEntity<List<ProductResponse>>
            getCustomizableProducts() {

        return ResponseEntity.ok(
                productService.getCustomizableProducts()
        );
    }

    // Search products

    @GetMapping("/search")
    public ResponseEntity<List<ProductResponse>> searchProducts(

            @RequestParam(
                name = "keyword",
                defaultValue = ""
            )
            String keyword

    ) {

        return ResponseEntity.ok(
                productService.searchProducts(keyword)
        );
    }

    // Count all active products

    @GetMapping("/count")
    public ResponseEntity<Map<String, Object>>
            countProducts() {

        return ResponseEntity.ok(
                Map.of(
                    "success", true,
                    "totalProducts",
                    productService.countActiveProducts()
                )
        );
    }
}

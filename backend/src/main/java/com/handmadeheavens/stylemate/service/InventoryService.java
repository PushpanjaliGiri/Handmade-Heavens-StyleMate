
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.Product;
import com.handmadeheavens.stylemate.entity.ProductVariant;
import com.handmadeheavens.stylemate.entity.Inventory;

import com.handmadeheavens.stylemate.dto.VariantResponse;

import com.handmadeheavens.stylemate.repository.ProductRepository;
import com.handmadeheavens.stylemate.repository.ProductVariantRepository;
import com.handmadeheavens.stylemate.repository.InventoryRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class InventoryService {

    private final ProductRepository productRepository;
    private final ProductVariantRepository variantRepository;
    private final InventoryRepository inventoryRepository;

    public InventoryService(
            ProductRepository productRepository,
            ProductVariantRepository variantRepository,
            InventoryRepository inventoryRepository
    ) {

        this.productRepository = productRepository;
        this.variantRepository = variantRepository;
        this.inventoryRepository = inventoryRepository;
    }

    // Check whether a product is publicly available

    private Product getActiveProduct(String productCode) {

        return productRepository
                .findByProductCodeAndIsActiveTrue(productCode)
                .filter(product ->
                    Boolean.TRUE.equals(
                        product.getCategory().getIsActive()
                    )
                )
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Product not found"
                    )
                );
    }

    // Get all active variants with stock information

    public List<VariantResponse> getProductVariants(
            String productCode
    ) {

        Product product = getActiveProduct(productCode);

        List<ProductVariant> variants =
                variantRepository
                    .findByProduct_ProductCodeAndIsActiveTrueOrderByVariantIdAsc(
                        productCode
                    );

        Map<Long, Inventory> inventoryMap =
                inventoryRepository
                    .findByVariant_Product_ProductId(
                        product.getProductId()
                    )
                    .stream()
                    .collect(Collectors.toMap(
                        item -> item.getVariant().getVariantId(),
                        Function.identity()
                    ));

        return variants.stream()
                .map(variant ->
                    VariantResponse.fromEntity(
                        variant,
                        inventoryMap.get(variant.getVariantId())
                    )
                )
                .toList();
    }

    // Get a single active variant

    public VariantResponse getVariantById(Long variantId) {

        ProductVariant variant = variantRepository
                .findById(variantId)
                .filter(item ->
                    Boolean.TRUE.equals(item.getIsActive())
                    && Boolean.TRUE.equals(
                        item.getProduct().getIsActive()
                    )
                    && Boolean.TRUE.equals(
                        item.getProduct()
                            .getCategory().getIsActive()
                    )
                )
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Variant not found"
                    )
                );

        Inventory inventory = inventoryRepository
                .findByVariant_VariantId(variantId)
                .orElse(null);

        return VariantResponse.fromEntity(
                variant,
                inventory
        );
    }

    // Get total available stock for a product

    public long getProductAvailableStock(
            String productCode
    ) {

        Product product = getActiveProduct(productCode);

        return inventoryRepository
                .getAvailableStockByProductId(
                    product.getProductId()
                );
    }

    // Check whether requested quantity is available

    public boolean isStockAvailable(
            Long variantId,
            int quantity
    ) {

        if (quantity <= 0) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Quantity must be greater than zero"
            );
        }

        VariantResponse variant =
                getVariantById(variantId);

        return variant.inStock()
                && variant.availableQuantity() >= quantity;
    }

    // Get inventory summary for admin dashboard

    public Map<String, Object> getInventorySummary() {

        return Map.of(

            "totalVariants",
            variantRepository.count(),

            "activeVariants",
            variantRepository.countByIsActiveTrue(),

            "inventoryRecords",
            inventoryRepository.count(),

            "totalStock",
            inventoryRepository.getTotalStock(),

            "reservedStock",
            inventoryRepository.getTotalReservedStock(),

            "availableStock",
            inventoryRepository.getTotalAvailableStock(),

            "lowStockVariants",
            inventoryRepository.findLowStockItems().size(),

            "outOfStockVariants",
            inventoryRepository.findOutOfStockItems().size()
        );
    }

    // Get low-stock variants for admin dashboard

    public List<VariantResponse> getLowStockVariants() {

        return inventoryRepository
                .findLowStockItems()
                .stream()
                .map(inventory ->
                    VariantResponse.fromEntity(
                        inventory.getVariant(),
                        inventory
                    )
                )
                .toList();
    }

    // Get out-of-stock variants for admin dashboard

    public List<VariantResponse> getOutOfStockVariants() {

        return inventoryRepository
                .findOutOfStockItems()
                .stream()
                .map(inventory ->
                    VariantResponse.fromEntity(
                        inventory.getVariant(),
                        inventory
                    )
                )
                .toList();
    }
}


package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.Product;
import com.handmadeheavens.stylemate.dto.ProductResponse;
import com.handmadeheavens.stylemate.repository.ProductRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.stream.Stream;

@Service
@Transactional(readOnly = true)
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(
            ProductRepository productRepository
    ) {
        this.productRepository = productRepository;
    }

    // Check product visibility

    private boolean isVisible(Product product) {

        return Boolean.TRUE.equals(product.getIsActive())
                && Boolean.TRUE.equals(
                    product.getCategory().getIsActive()
                );
    }

    // Get all active products

    public List<ProductResponse> getAllProducts() {

        return productRepository
                .findByIsActiveTrueOrderByProductIdAsc()
                .stream()
                .filter(this::isVisible)
                .map(ProductResponse::fromEntity)
                .toList();
    }

    // Get product by product code

    public ProductResponse getProductByCode(
            String productCode
    ) {

        Product product = productRepository
                .findByProductCodeAndIsActiveTrue(productCode)
                .filter(this::isVisible)
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Product not found"
                    )
                );

        return ProductResponse.fromEntity(product);
    }

    // Get products by category

    public List<ProductResponse> getProductsByCategory(
            String category
    ) {

        return productRepository
                .findByCategory_SlugAndIsActiveTrue(category)
                .stream()
                .filter(this::isVisible)
                .map(ProductResponse::fromEntity)
                .toList();
    }

    // Get featured products

    public List<ProductResponse> getFeaturedProducts() {

        return productRepository
                .findByIsFeaturedTrueAndIsActiveTrue()
                .stream()
                .filter(this::isVisible)
                .map(ProductResponse::fromEntity)
                .toList();
    }

    // Get customizable products

    public List<ProductResponse> getCustomizableProducts() {

        return productRepository
                .findByIsCustomizableTrueAndIsActiveTrue()
                .stream()
                .filter(this::isVisible)
                .map(ProductResponse::fromEntity)
                .toList();
    }

    // Search products

    public List<ProductResponse> searchProducts(
            String keyword
    ) {

        return filterProducts(
                null,
                keyword,
                null,
                null,
                null
        );
    }

    // Combined product filtering

    public List<ProductResponse> filterProducts(

            String category,
            String keyword,
            BigDecimal minPrice,
            BigDecimal maxPrice,
            String sort

    ) {

        // Validate price range

        if ((minPrice != null && minPrice.signum() < 0)

                || (maxPrice != null
                    && maxPrice.signum() < 0)

                || (minPrice != null
                    && maxPrice != null
                    && minPrice.compareTo(maxPrice) > 0)) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Invalid price range"
            );
        }

        Stream<Product> products = productRepository
                .findByIsActiveTrueOrderByProductIdAsc()
                .stream()
                .filter(this::isVisible);

        // Category filter

        if (category != null
                && !category.isBlank()
                && !category.trim().equalsIgnoreCase("all")) {

            products = products.filter(product ->
                    product.getCategory()
                            .getSlug()
                            .equalsIgnoreCase(category.trim())
            );
        }

        // Search filter

        if (keyword != null && !keyword.isBlank()) {

            String search = keyword.trim()
                    .toLowerCase(Locale.ROOT);

            products = products.filter(product ->

                    product.getProductName()
                            .toLowerCase(Locale.ROOT)
                            .contains(search)

                    || (product.getDescription() != null

                        && product.getDescription()
                            .toLowerCase(Locale.ROOT)
                            .contains(search))
            );
        }

        // Minimum price

        if (minPrice != null) {

            products = products.filter(product ->
                    product.getPrice()
                            .compareTo(minPrice) >= 0
            );
        }

        // Maximum price

        if (maxPrice != null) {

            products = products.filter(product ->
                    product.getPrice()
                            .compareTo(maxPrice) <= 0
            );
        }

        // Sorting

        if (sort != null) {

            switch (sort.trim().toLowerCase(Locale.ROOT)) {

                case "price-low", "price-asc" ->

                    products = products.sorted(
                        Comparator.comparing(
                            Product::getPrice
                        )
                    );

                case "price-high", "price-desc" ->

                    products = products.sorted(
                        Comparator.comparing(
                            Product::getPrice
                        ).reversed()
                    );

                case "newest" ->

                    products = products.sorted(
                        Comparator.comparing(
                            Product::getCreatedAt,
                            Comparator.nullsLast(
                                Comparator.reverseOrder()
                            )
                        )
                    );

                case "name-asc" ->

                    products = products.sorted(
                        Comparator.comparing(
                            Product::getProductName,
                            String.CASE_INSENSITIVE_ORDER
                        )
                    );

                case "featured" ->

                    products = products.sorted(
                        Comparator.comparing(
                            (Product product) ->
                                Boolean.TRUE.equals(
                                    product.getIsFeatured()
                                )
                        ).reversed()
                    );

                default -> {
                    // Maintain default product order
                }
            }
        }

        return products
                .map(ProductResponse::fromEntity)
                .toList();
    }

    // Count active products

    public long countActiveProducts() {

        return productRepository
                .findByIsActiveTrueOrderByProductIdAsc()
                .stream()
                .filter(this::isVisible)
                .count();
    }
}

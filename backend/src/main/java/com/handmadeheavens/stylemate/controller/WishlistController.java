
package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.WishlistRequest;
import com.handmadeheavens.stylemate.dto.WishlistResponse;

import com.handmadeheavens.stylemate.service.WishlistService;

import jakarta.validation.Valid;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import org.springframework.security.core.Authentication;
import org.springframework.security.authentication.AnonymousAuthenticationToken;

import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/wishlist")
public class WishlistController {

    private final WishlistService wishlistService;

    public WishlistController(
            WishlistService wishlistService
    ) {
        this.wishlistService = wishlistService;
    }

    // =========================================
    // GET CUSTOMER WISHLIST
    // =========================================

    @GetMapping
    public ResponseEntity<List<WishlistResponse>>
            getWishlist(Authentication authentication) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                wishlistService.getWishlist(email)
        );
    }

    // =========================================
    // ADD PRODUCT TO WISHLIST
    // =========================================

    @PostMapping("/items")
    public ResponseEntity<List<WishlistResponse>>
            addToWishlist(

            @Valid @RequestBody WishlistRequest request,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                wishlistService.addToWishlist(
                    email,
                    request
                )
        );
    }

    // =========================================
    // REMOVE PRODUCT BY PRODUCT CODE
    // =========================================

    @DeleteMapping("/items/{productCode}")
    public ResponseEntity<List<WishlistResponse>>
            removeFromWishlist(

            @PathVariable("productCode")
            String productCode,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                wishlistService.removeFromWishlist(
                    email,
                    productCode
                )
        );
    }

    // =========================================
    // REMOVE BY WISHLIST ITEM ID
    // =========================================

    @DeleteMapping("/items/id/{wishlistItemId}")
    public ResponseEntity<List<WishlistResponse>>
            removeWishlistItem(

            @PathVariable("wishlistItemId")
            Long wishlistItemId,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                wishlistService.removeWishlistItem(
                    email,
                    wishlistItemId
                )
        );
    }

    // =========================================
    // CHECK WHETHER PRODUCT IS IN WISHLIST
    // =========================================

    @GetMapping("/check/{productCode}")
    public ResponseEntity<Map<String, Object>>
            checkWishlist(

            @PathVariable("productCode")
            String productCode,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        boolean saved = wishlistService.isInWishlist(
                email,
                productCode
        );

        return ResponseEntity.ok(
                Map.of(
                    "success", true,
                    "productCode", productCode,
                    "inWishlist", saved
                )
        );
    }

    // =========================================
    // GET WISHLIST COUNT
    // =========================================

    @GetMapping("/count")
    public ResponseEntity<Map<String, Object>>
            getWishlistCount(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                Map.of(
                    "success", true,
                    "totalItems",
                    wishlistService.getWishlistCount(
                        email
                    )
                )
        );
    }

    // =========================================
    // CLEAR CUSTOMER WISHLIST
    // =========================================

    @DeleteMapping
    public ResponseEntity<Map<String, Object>>
            clearWishlist(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                wishlistService.clearWishlist(email)
        );
    }

    // =========================================
    // GET AUTHENTICATED CUSTOMER EMAIL
    // =========================================

    private String getAuthenticatedEmail(
            Authentication authentication
    ) {

        if (authentication == null

                || !authentication.isAuthenticated()

                || authentication instanceof
                    AnonymousAuthenticationToken) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Please login to access your wishlist"
            );
        }

        return authentication.getName();
    }
}

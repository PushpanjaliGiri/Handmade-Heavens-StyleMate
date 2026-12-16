
package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.AddToCartRequest;
import com.handmadeheavens.stylemate.dto.UpdateCartRequest;
import com.handmadeheavens.stylemate.dto.CartResponse;

import com.handmadeheavens.stylemate.service.CartService;

import jakarta.validation.Valid;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import org.springframework.security.core.Authentication;
import org.springframework.security.authentication.AnonymousAuthenticationToken;

import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/cart")
public class CartController {

    private final CartService cartService;

    public CartController(CartService cartService) {

        this.cartService = cartService;
    }

    // =========================================
    // GET CUSTOMER SHOPPING CART
    // =========================================

    @GetMapping
    public ResponseEntity<CartResponse> getCart(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                cartService.getCart(email)
        );
    }

    // =========================================
    // ADD PRODUCT TO CART
    // =========================================

    @PostMapping("/items")
    public ResponseEntity<CartResponse> addToCart(

            @Valid @RequestBody AddToCartRequest request,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        CartResponse cart = cartService.addToCart(
                email,
                request
        );

        return ResponseEntity.ok(cart);
    }

    // =========================================
    // UPDATE CART ITEM QUANTITY
    // =========================================

    @PatchMapping("/items/{cartItemId}")
    public ResponseEntity<CartResponse> updateCartItem(

            @PathVariable("cartItemId")
            Long cartItemId,

            @Valid @RequestBody UpdateCartRequest request,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        CartResponse cart = cartService.updateCartItem(
                email,
                cartItemId,
                request
        );

        return ResponseEntity.ok(cart);
    }

    // =========================================
    // REMOVE INDIVIDUAL CART ITEM
    // =========================================

    @DeleteMapping("/items/{cartItemId}")
    public ResponseEntity<CartResponse> removeCartItem(

            @PathVariable("cartItemId")
            Long cartItemId,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        CartResponse cart = cartService.removeCartItem(
                email,
                cartItemId
        );

        return ResponseEntity.ok(cart);
    }

    // =========================================
    // CLEAR CUSTOMER CART
    // =========================================

    @DeleteMapping
    public ResponseEntity<CartResponse> clearCart(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                cartService.clearCart(email)
        );
    }

    // =========================================
    // AUTHENTICATED CUSTOMER EMAIL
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
                    "Please login to access your cart"
            );
        }

        return authentication.getName();
    }
}

package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.Map;

@Service
public class CheckoutService {

    private final CartService cartService;
    private final AddressService addressService;

    public CheckoutService(
        CartService cartService,
        AddressService addressService
    ) {
        this.cartService = cartService;
        this.addressService = addressService;
    }

    public BigDecimal calculateShipping(
        BigDecimal subtotal
    ) {
        if (subtotal.compareTo(
                new BigDecimal("999")
        ) >= 0) {
            return BigDecimal.ZERO;
        }

        return new BigDecimal("49.00");
    }

    @Transactional(readOnly = true)
    public Map<String, Object> getSummary(
        String email,
        CheckoutRequest request
    ) {

        CartResponse cart = cartService.getCart(email);

        if (cart.empty() || !cart.canCheckout()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Cart is empty or contains unavailable products"
            );
        }

        AddressResponse address =
            addressService.getAddress(
                email,
                request.addressId()
            );

        BigDecimal shipping =
            calculateShipping(cart.subtotal());

        BigDecimal total =
            cart.subtotal().add(shipping);

        Map<String, Object> response =
            new LinkedHashMap<>();

        response.put("success", true);
        response.put("address", address);
        response.put("items", cart.items());
        response.put("totalQuantity", cart.totalQuantity());
        response.put("subtotal", cart.originalPrice());
        response.put("discount", cart.discount());
        response.put("shippingCharge", shipping);
        response.put("totalAmount", total);
        response.put("currency", "INR");
        response.put("paymentMethods",
            java.util.List.of("COD")
        );

        return response;
    }
}
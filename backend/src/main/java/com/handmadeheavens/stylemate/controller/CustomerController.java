
package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.AddressRequest;
import com.handmadeheavens.stylemate.dto.AddressResponse;
import com.handmadeheavens.stylemate.dto.UpdateProfileRequest;
import com.handmadeheavens.stylemate.dto.UserResponse;

import com.handmadeheavens.stylemate.service.AddressService;
import com.handmadeheavens.stylemate.service.CustomerService;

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
@RequestMapping("/api/customers")
public class CustomerController {

    private final CustomerService customerService;
    private final AddressService addressService;

    public CustomerController(
            CustomerService customerService,
            AddressService addressService
    ) {

        this.customerService = customerService;
        this.addressService = addressService;
    }

    // =========================================
    // GET CUSTOMER PROFILE
    // =========================================

    @GetMapping("/profile")
    public ResponseEntity<UserResponse> getProfile(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                customerService.getProfile(email)
        );
    }

    // =========================================
    // UPDATE CUSTOMER PROFILE
    // =========================================

    @PatchMapping("/profile")
    public ResponseEntity<UserResponse> updateProfile(

            @Valid @RequestBody UpdateProfileRequest request,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                customerService.updateProfile(
                    email,
                    request
                )
        );
    }

    // =========================================
    // GET ALL SAVED ADDRESSES
    // =========================================

    @GetMapping("/addresses")
    public ResponseEntity<List<AddressResponse>>
            getAddresses(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                addressService.getAddresses(email)
        );
    }

    // =========================================
    // GET INDIVIDUAL ADDRESS
    // =========================================

    @GetMapping("/addresses/{addressId}")
    public ResponseEntity<AddressResponse> getAddress(

            @PathVariable("addressId")
            Long addressId,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                addressService.getAddress(
                    email,
                    addressId
                )
        );
    }

    // =========================================
    // ADD NEW DELIVERY ADDRESS
    // =========================================

    @PostMapping("/addresses")
    public ResponseEntity<AddressResponse> addAddress(

            @Valid @RequestBody AddressRequest request,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        AddressResponse address =
                addressService.addAddress(
                    email,
                    request
                );

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(address);
    }

    // =========================================
    // UPDATE EXISTING ADDRESS
    // =========================================

    @PatchMapping("/addresses/{addressId}")
    public ResponseEntity<AddressResponse> updateAddress(

            @PathVariable("addressId")
            Long addressId,

            @Valid @RequestBody AddressRequest request,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                addressService.updateAddress(
                    email,
                    addressId,
                    request
                )
        );
    }

    // =========================================
    // GET DEFAULT DELIVERY ADDRESS
    // =========================================

    @GetMapping("/addresses/default")
    public ResponseEntity<AddressResponse>
            getDefaultAddress(

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                addressService.getDefaultAddress(email)
        );
    }

    // =========================================
    // SET DEFAULT DELIVERY ADDRESS
    // =========================================

    @PatchMapping("/addresses/{addressId}/default")
    public ResponseEntity<AddressResponse>
            setDefaultAddress(

            @PathVariable("addressId")
            Long addressId,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        return ResponseEntity.ok(
                addressService.setDefaultAddress(
                    email,
                    addressId
                )
        );
    }

    // =========================================
    // DELETE CUSTOMER ADDRESS
    // =========================================

    @DeleteMapping("/addresses/{addressId}")
    public ResponseEntity<Map<String, Object>>
            deleteAddress(

            @PathVariable("addressId")
            Long addressId,

            Authentication authentication

    ) {

        String email = getAuthenticatedEmail(
                authentication
        );

        addressService.deleteAddress(
                email,
                addressId
        );

        return ResponseEntity.ok(
                Map.of(
                    "success", true,
                    "message", "Address deleted successfully"
                )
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
                    "Please login to continue"
            );
        }

        return authentication.getName();
    }
}

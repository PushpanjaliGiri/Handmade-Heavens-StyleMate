package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.*;
import com.handmadeheavens.stylemate.service.CustomizationService;

import jakarta.validation.Valid;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class CustomizationController {

    private final CustomizationService service;

    public CustomizationController(
        CustomizationService service
    ) {
        this.service = service;
    }

    @PostMapping("/customizations")
    public ResponseEntity<Map<String, Object>> create(
        @Valid @RequestBody CustomizationRequest request,
        Authentication authentication
    ) {

        return ResponseEntity.status(HttpStatus.CREATED)
            .body(
                service.create(
                    authentication.getName(),
                    request
                )
            );
    }

    @GetMapping("/customizations")
    public List<Map<String, Object>> getMine(
        Authentication authentication
    ) {
        return service.getMine(
            authentication.getName()
        );
    }

    @GetMapping("/customizations/{requestNumber}")
    public Map<String, Object> getOne(
        @PathVariable("requestNumber") String requestNumber,
        Authentication authentication
    ) {
        return service.getOne(
            authentication.getName(),
            requestNumber
        );
    }

    @GetMapping("/admin/customizations")
    public List<Map<String, Object>> getAll(
        Authentication authentication
    ) {
        return service.getAll(
            authentication.getName()
        );
    }

    @PatchMapping("/admin/customizations/{requestNumber}")
    public Map<String, Object> update(
        @PathVariable("requestNumber") String requestNumber,
        @Valid @RequestBody CustomizationUpdateRequest request,
        Authentication authentication
    ) {
        return service.update(
            authentication.getName(),
            requestNumber,
            request
        );
    }
}
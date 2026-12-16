package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.*;
import com.handmadeheavens.stylemate.repository.*;
import com.handmadeheavens.stylemate.dto.*;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
public class CustomizationService {

    private final CustomizationRepository requests;
    private final UserRepository users;
    private final CategoryRepository categories;
    private final ProductRepository products;
    private final EntityManager entityManager;

    public CustomizationService(
        CustomizationRepository requests,
        UserRepository users,
        CategoryRepository categories,
        ProductRepository products,
        EntityManager entityManager
    ) {
        this.requests = requests;
        this.users = users;
        this.categories = categories;
        this.products = products;
        this.entityManager = entityManager;
    }

    // CREATE CUSTOM DESIGN REQUEST

    @Transactional
    public Map<String, Object> create(
        String email,
        CustomizationRequest request
    ) {

        User user = activeUser(email);

        entityManager.refresh(
            user,
            LockModeType.PESSIMISTIC_WRITE
        );

        if (!user.isAccountActive()) {
            throw new ResponseStatusException(
                HttpStatus.UNAUTHORIZED
            );
        }

        if (user.getPhone() == null
            || user.getPhone().isBlank()) {
            throw badRequest(
                "Please add your mobile number to your profile"
            );
        }

        Category category = categories
            .findBySlug(
                request.category().trim()
                    .toLowerCase(Locale.ROOT)
            )
            .filter(c -> Boolean.TRUE.equals(c.getIsActive()))
            .orElseThrow(() ->
                badRequest("Invalid category")
            );

        Product product = null;

        if (request.productCode() != null
            && !request.productCode().isBlank()) {

            product = products
                .findByProductCodeAndIsActiveTrue(
                    request.productCode().trim()
                )
                .orElseThrow(() ->
                    badRequest("Product not found")
                );

            if (!Boolean.TRUE.equals(
                    product.getIsCustomizable())) {

                throw badRequest(
                    "Product cannot be customized"
                );
            }

            if (!Objects.equals(
                product.getCategory().getCategoryId(),
                category.getCategoryId()
            )) {
                throw badRequest(
                    "Product and category do not match"
                );
            }
        }

        if (request.designDescription().trim().length() < 10) {
            throw badRequest(
                "Provide at least 10 characters of design details"
            );
        }

        Customization c = new Customization();

        c.requestNumber = "HH-CUS-"
            + LocalDate.now().format(
                DateTimeFormatter.BASIC_ISO_DATE
            )
            + "-"
            + UUID.randomUUID().toString()
                .replace("-", "")
                .toUpperCase(Locale.ROOT);

        c.user = user;
        c.category = category;
        c.product = product;

        c.customerName = user.getFullName();
        c.customerEmail = user.getEmail();
        c.customerPhone = user.getPhone();

        c.preferredColor = clean(request.preferredColor());
        c.preferredSize = clean(request.preferredSize());
        c.measurements = clean(request.measurements());
        c.quantity = request.quantity();
        c.occasion = clean(request.occasion());
        c.customerBudget = request.customerBudget();
        c.preferredDate = request.preferredDate();
        c.designDescription =
            request.designDescription().trim();

        c.requestStatus =
            Customization.RequestStatus.PENDING;

        requests.saveAndFlush(c);
        entityManager.refresh(c);

        return response(c, false);
    }

    // CUSTOMER REQUEST LIST

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getMine(
        String email
    ) {

        User user = activeUser(email);

        return requests
            .findByUser_UserIdOrderByCreatedAtDesc(
                user.getUserId()
            )
            .stream()
            .map(c -> response(c, false))
            .toList();
    }

    // CUSTOMER REQUEST DETAILS

    @Transactional(readOnly = true)
    public Map<String, Object> getOne(
        String email,
        String number
    ) {

        User user = activeUser(email);

        Customization c = requests
            .findByRequestNumberAndUser_UserId(
                number,
                user.getUserId()
            )
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Request not found"
                )
            );

        return response(c, false);
    }

    // ADMIN REQUEST LIST

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getAll(
        String email
    ) {

        requireAdmin(email);

        return requests
            .findAllByOrderByCreatedAtDesc()
            .stream()
            .map(c -> response(c, true))
            .toList();
    }

    // ADMIN UPDATE AND QUOTATION

    @Transactional
    public Map<String, Object> update(
        String email,
        String number,
        CustomizationUpdateRequest request
    ) {

        requireAdmin(email);

        Customization c = requests
            .findForUpdate(number)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Request not found"
                )
            );

        entityManager.refresh(
            c,
            LockModeType.PESSIMISTIC_WRITE
        );

        Customization.RequestStatus current =
            c.requestStatus;

        Customization.RequestStatus next =
            request.requestStatus();

        boolean allowed = current == next || switch (current) {

            case PENDING ->
                next == Customization.RequestStatus.REVIEWING
                || next == Customization.RequestStatus.REJECTED;

            case REVIEWING ->
                next == Customization.RequestStatus.APPROVED
                || next == Customization.RequestStatus.REJECTED;

            case APPROVED ->
                next == Customization.RequestStatus.IN_PROGRESS
                || next == Customization.RequestStatus.REJECTED;

            case IN_PROGRESS ->
                next == Customization.RequestStatus.COMPLETED;

            default -> false;
        };

        if (!allowed) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Invalid customization status transition"
            );
        }

        if (current == Customization.RequestStatus.COMPLETED
            || current == Customization.RequestStatus.REJECTED) {

            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Closed request cannot be modified"
            );
        }

        if (request.quotationAmount() != null) {
            c.quotationAmount = request.quotationAmount();
        }

        if (request.estimatedCompletion() != null) {
            c.estimatedCompletion =
                request.estimatedCompletion();
        }

        if (request.adminNotes() != null) {
            c.adminNotes = clean(request.adminNotes());
        }

        if (next == Customization.RequestStatus.APPROVED
            && (c.quotationAmount == null
                || c.estimatedCompletion == null)) {

            throw badRequest(
                "Quotation and completion date are required"
            );
        }

        c.requestStatus = next;

        requests.saveAndFlush(c);
        entityManager.refresh(c);

        return response(c, true);
    }

    // SECURITY

    private User activeUser(String email) {

        return users.findByEmailIgnoreCase(email)
            .filter(User::isAccountActive)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED
                )
            );
    }

    private void requireAdmin(String email) {

        User user = activeUser(email);

        if (user.getRoles().stream().noneMatch(
            role -> "ADMIN".equals(role.getRoleName())
        )) {

            throw new ResponseStatusException(
                HttpStatus.FORBIDDEN
            );
        }
    }

    private String clean(String value) {
        return value == null || value.isBlank()
            ? null
            : value.trim();
    }

    private ResponseStatusException badRequest(
        String message
    ) {
        return new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            message
        );
    }

    // SAFE RESPONSE WITHOUT USER ENTITY

    private Map<String, Object> response(
        Customization c,
        boolean admin
    ) {

        Map<String, Object> data =
            new LinkedHashMap<>();

        data.put("customizationId", c.customizationId);
        data.put("requestNumber", c.requestNumber);
        data.put("customerName", c.customerName);
        data.put("customerEmail", c.customerEmail);
        data.put("customerPhone", c.customerPhone);

        data.put("category", c.category.getSlug());
        data.put("categoryName", c.category.getCategoryName());

        data.put("productCode",
            c.product == null
                ? null
                : c.product.getProductCode()
        );

        data.put("preferredColor", c.preferredColor);
        data.put("preferredSize", c.preferredSize);
        data.put("measurements", c.measurements);
        data.put("quantity", c.quantity);
        data.put("occasion", c.occasion);
        data.put("customerBudget", c.customerBudget);
        data.put("preferredDate", c.preferredDate);
        data.put("designDescription", c.designDescription);
        data.put("quotationAmount", c.quotationAmount);
        data.put("estimatedCompletion", c.estimatedCompletion);
        data.put("requestStatus", c.requestStatus.name());
        data.put("createdAt", c.createdAt);
        data.put("updatedAt", c.updatedAt);

        if (admin) {
            data.put("adminNotes", c.adminNotes);
        }

        return data;
    }
}
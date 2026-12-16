package com.handmadeheavens.stylemate.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "customizations")
public class Customization {

    public enum RequestStatus {
        PENDING,
        REVIEWING,
        APPROVED,
        IN_PROGRESS,
        COMPLETED,
        REJECTED
    }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "customization_id")
    public Long customizationId;

    @Column(name = "request_number", unique = true)
    public String requestNumber;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    public User user;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    public Category category;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id")
    public Product product;

    @Column(name = "customer_name")
    public String customerName;

    @Column(name = "customer_email")
    public String customerEmail;

    @Column(name = "customer_phone")
    public String customerPhone;

    @Column(name = "preferred_color")
    public String preferredColor;

    @Column(name = "preferred_size")
    public String preferredSize;

    @Column(name = "measurements", columnDefinition = "TEXT")
    public String measurements;

    @Column(name = "quantity")
    public Integer quantity = 1;

    @Column(name = "occasion")
    public String occasion;

    @Column(name = "customer_budget", precision = 12, scale = 2)
    public BigDecimal customerBudget;

    @Column(name = "preferred_date")
    public LocalDate preferredDate;

    @Column(name = "design_description", columnDefinition = "TEXT")
    public String designDescription;

    @Column(name = "quotation_amount", precision = 12, scale = 2)
    public BigDecimal quotationAmount;

    @Column(name = "estimated_completion")
    public LocalDate estimatedCompletion;

    @Enumerated(EnumType.STRING)
    @Column(name = "request_status")
    public RequestStatus requestStatus = RequestStatus.PENDING;

    @Column(name = "admin_notes", columnDefinition = "TEXT")
    public String adminNotes;

    @Column(name = "created_at", insertable = false, updatable = false)
    public LocalDateTime createdAt;

    @Column(name = "updated_at", insertable = false, updatable = false)
    public LocalDateTime updatedAt;

    public Customization() {}
}
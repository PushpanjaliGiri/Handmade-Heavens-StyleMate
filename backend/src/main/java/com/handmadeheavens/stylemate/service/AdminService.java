package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.*;
import com.handmadeheavens.stylemate.repository.*;
import com.handmadeheavens.stylemate.dto.*;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import java.math.BigDecimal;
import java.util.*;

@Service
public class AdminService {

    private final UserRepository users;
    private final ProductRepository products;
    private final CategoryRepository categories;
    private final InventoryRepository inventory;
    private final ProductVariantRepository variants;
    private final OrderRepository orders;
    private final OrderItemRepository orderItems;
    private final PaymentRepository payments;
    private final ShipmentRepository shipments;
    private final CustomizationRepository customizations;
    private final OrderStatusHistoryRepository history;
    private final EntityManager entityManager;

    public AdminService(
        UserRepository users,
        ProductRepository products,
        CategoryRepository categories,
        InventoryRepository inventory,
        ProductVariantRepository variants,
        OrderRepository orders,
        OrderItemRepository orderItems,
        PaymentRepository payments,
        ShipmentRepository shipments,
        CustomizationRepository customizations,
        OrderStatusHistoryRepository history,
        EntityManager entityManager
    ) {

        this.users = users;
        this.products = products;
        this.categories = categories;
        this.inventory = inventory;
        this.variants = variants;
        this.orders = orders;
        this.orderItems = orderItems;
        this.payments = payments;
        this.shipments = shipments;
        this.customizations = customizations;
        this.history = history;
        this.entityManager = entityManager;
    }

    // =====================================
    // DASHBOARD STATISTICS
    // =====================================

    @Transactional(readOnly = true)
    public Map<String, Object> dashboard(String email) {

        requireAdmin(email);

        Map<String, Object> data = new LinkedHashMap<>();

        data.put("totalProducts", products.count());
        data.put("totalCategories", categories.count());
        data.put("totalVariants", variants.count());
        data.put("inventoryRecords", inventory.count());

        data.put(
            "totalCustomers",
            users.countDistinctByRoles_RoleName("CUSTOMER")
        );

        data.put("totalOrders", orders.count());

        data.put(
            "pendingOrders",
            orders.countByOrderStatus(
                Order.OrderStatus.PENDING
            )
        );

        data.put(
            "confirmedOrders",
            orders.countByOrderStatus(
                Order.OrderStatus.CONFIRMED
            )
        );

        data.put(
            "processingOrders",
            orders.countByOrderStatus(
                Order.OrderStatus.PROCESSING
            )
        );

        data.put(
            "shippedOrders",
            orders.countByOrderStatus(
                Order.OrderStatus.SHIPPED
            )
        );

        data.put(
            "deliveredOrders",
            orders.countByOrderStatus(
                Order.OrderStatus.DELIVERED
            )
        );

        data.put(
            "cancelledOrders",
            orders.countByOrderStatus(
                Order.OrderStatus.CANCELLED
            )
        );

        data.put(
            "totalCustomizations",
            customizations.count()
        );

        data.put(
            "pendingCustomizations",
            customizations.countByRequestStatus(
                Customization.RequestStatus.PENDING
            )
        );

        // Revenue from successful payment records.
        // Exclude test accounts from revenue calculation.

        BigDecimal revenue = entityManager.createQuery(
            """
            SELECT COALESCE(SUM(p.amount), 0)
            FROM Payment p
            WHERE p.paymentStatus = :status
            AND LOWER(p.order.customerEmail)
                NOT LIKE :testDomain
            """,
            BigDecimal.class
        )
        .setParameter(
            "status",
            Payment.PaymentStatus.SUCCESS
        )
        .setParameter(
            "testDomain",
            "%@handmadeheavens.test"
        )
        .getSingleResult();

        data.put("totalRevenue", revenue);

        data.put(
            "pendingPayments",
            payments.countByPaymentStatus(
                Payment.PaymentStatus.PENDING
            )
        );

        data.put(
            "successfulPayments",
            payments.countByPaymentStatus(
                Payment.PaymentStatus.SUCCESS
            )
        );

        Map<String, Long> statusCounts =
            new LinkedHashMap<>();

        for (Order.OrderStatus status
                : Order.OrderStatus.values()) {

            statusCounts.put(
                status.name(),
                orders.countByOrderStatus(status)
            );
        }

        data.put("orderStatusCounts", statusCounts);

        data.put(
            "recentOrders",
            orders.findAllByOrderByCreatedAtDesc()
                .stream()
                .limit(10)
                .map(this::orderSummary)
                .toList()
        );

        return data;
    }

    // =====================================
    // CUSTOMER MANAGEMENT
    // =====================================

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getCustomers(
        String email
    ) {

        requireAdmin(email);

        return users.findAll()
            .stream()
            .filter(user -> user.getRoles()
                .stream()
                .anyMatch(role ->
                    "CUSTOMER".equals(role.getRoleName())
                )
            )
            .map(this::customerSummary)
            .toList();
    }

    @Transactional(readOnly = true)
    public Map<String, Object> getCustomer(
        String email,
        Long customerId
    ) {

        requireAdmin(email);

        User user = users.findById(customerId)
            .orElseThrow(() ->
                notFound("Customer not found")
            );

        return customerSummary(user);
    }

    private Map<String, Object> customerSummary(
        User user
    ) {

        Map<String, Object> data =
            new LinkedHashMap<>();

        data.put("profile", UserResponse.fromEntity(user));

        data.put(
            "totalOrders",
            orders.countByUser_UserId(
                user.getUserId()
            )
        );

        return data;
    }

    // =====================================
    // ORDER MANAGEMENT
    // =====================================

    @Transactional(readOnly = true)
    public List<Map<String, Object>> getOrders(
        String email,
        Order.OrderStatus status
    ) {

        requireAdmin(email);

        List<Order> records = status == null
            ? orders.findAllByOrderByCreatedAtDesc()
            : orders.findByOrderStatusOrderByCreatedAtDesc(
                status
            );

        return records.stream()
            .map(this::orderSummary)
            .toList();
    }

    @Transactional(readOnly = true)
    public Map<String, Object> getOrder(
        String email,
        String number
    ) {

        requireAdmin(email);

        Order order = orders.findByOrderNumber(number)
            .orElseThrow(() ->
                notFound("Order not found")
            );

        Map<String, Object> data = orderSummary(order);

        data.put(
            "items",
            orderItems
                .findByOrder_OrderIdOrderByOrderItemIdAsc(
                    order.getOrderId()
                )
                .stream()
                .map(OrderItemResponse::fromEntity)
                .toList()
        );

        data.put(
            "payments",
            payments
                .findByOrder_OrderIdOrderByPaymentIdDesc(
                    order.getOrderId()
                )
                .stream()
                .map(PaymentResponse::fromEntity)
                .toList()
        );

        data.put(
            "shipments",
            shipments
                .findByOrder_OrderIdOrderByShipmentIdDesc(
                    order.getOrderId()
                )
                .stream()
                .map(ShipmentResponse::fromEntity)
                .toList()
        );

        data.put(
            "history",
            history
                .findByOrder_OrderIdOrderByCreatedAtAscHistoryIdAsc(
                    order.getOrderId()
                )
                .stream()
                .map(OrderStatusHistoryResponse::fromEntity)
                .toList()
        );

        return data;
    }

    // =====================================
    // CONFIRM PENDING ORDER
    // =====================================

    @Transactional
    public Map<String, Object> confirmOrder(
        String email,
        String number
    ) {

        User admin = requireAdmin(email);

        Order existing = orders.findByOrderNumber(number)
            .orElseThrow(() ->
                notFound("Order not found")
            );

        Order order = orders
            .findByIdForUpdate(existing.getOrderId())
            .orElseThrow();

        entityManager.refresh(
            order,
            LockModeType.PESSIMISTIC_WRITE
        );

        if (order.getOrderStatus()
                == Order.OrderStatus.CONFIRMED) {

            return orderSummary(order);
        }

        if (order.getOrderStatus()
                != Order.OrderStatus.PENDING) {

            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Only pending orders can be confirmed"
            );
        }

        order.setOrderStatus(
            Order.OrderStatus.CONFIRMED
        );

        OrderStatusHistory event =
            new OrderStatusHistory();

        event.setOrder(order);
        event.setChangedBy(admin);
        event.setPreviousStatus(
            Order.OrderStatus.PENDING
        );
        event.setNewStatus(
            Order.OrderStatus.CONFIRMED
        );
        event.setNotes("Confirmed by administrator");

        history.save(event);
        orders.saveAndFlush(order);

        return orderSummary(order);
    }

    // =====================================
    // ORDER SUMMARY
    // =====================================

    private Map<String, Object> orderSummary(
        Order order
    ) {

        Map<String, Object> data =
            new LinkedHashMap<>();

        data.put("orderId", order.getOrderId());
        data.put("orderNumber", order.getOrderNumber());
        data.put("customerName", order.getCustomerName());
        data.put("customerEmail", order.getCustomerEmail());
        data.put("customerPhone", order.getCustomerPhone());

        data.put(
            "deliveryAddress",
            order.getDeliveryAddress()
        );

        data.put("subtotal", order.getSubtotal());
        data.put("discount", order.getDiscount());
        data.put("shippingCharge", order.getShippingCharge());
        data.put("totalAmount", order.getTotalAmount());

        data.put(
            "orderStatus",
            order.getOrderStatus().name()
        );

        data.put(
            "paymentMethod",
            order.getPaymentMethod().name()
        );

        data.put("createdAt", order.getCreatedAt());
        data.put("updatedAt", order.getUpdatedAt());

        return data;
    }

    // =====================================
    // ADMIN SECURITY
    // =====================================

    private User requireAdmin(String email) {

        User user = users.findByEmailIgnoreCase(email)
            .filter(User::isAccountActive)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED
                )
            );

        boolean isAdmin = user.getRoles()
            .stream()
            .anyMatch(role ->
                "ADMIN".equals(role.getRoleName())
            );

        if (!isAdmin) {

            throw new ResponseStatusException(
                HttpStatus.FORBIDDEN,
                "Administrator access required"
            );
        }

        return user;
    }

    private ResponseStatusException notFound(
        String message
    ) {

        return new ResponseStatusException(
            HttpStatus.NOT_FOUND,
            message
        );
    }
}
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.*;
import com.handmadeheavens.stylemate.dto.*;
import com.handmadeheavens.stylemate.repository.*;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class FulfillmentService {

    private final PaymentRepository payments;
    private final ShipmentRepository shipments;
    private final OrderRepository orders;
    private final UserRepository users;
    private final OrderStatusHistoryRepository history;
    private final EntityManager entityManager;

    public FulfillmentService(
        PaymentRepository payments,
        ShipmentRepository shipments,
        OrderRepository orders,
        UserRepository users,
        OrderStatusHistoryRepository history,
        EntityManager entityManager
    ) {
        this.payments = payments;
        this.shipments = shipments;
        this.orders = orders;
        this.users = users;
        this.history = history;
        this.entityManager = entityManager;
    }

    // INITIALIZE COD PAYMENT AND SHIPMENT

    @Transactional(propagation = Propagation.MANDATORY)
    public void initializeOrder(Order order) {

        if (order.getPaymentMethod()
                != Order.PaymentMethod.COD) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Only COD is enabled"
            );
        }

        if (!payments.existsByOrder_OrderId(
                order.getOrderId())) {

            Payment payment = new Payment();

            payment.setOrder(order);
            payment.setAmount(order.getTotalAmount());
            payment.setPaymentMethod(
                Payment.PaymentMethod.COD
            );
            payment.setPaymentProvider("COD");
            payment.setPaymentStatus(
                Payment.PaymentStatus.PENDING
            );

            payments.save(payment);
        }

        if (!shipments.existsByOrder_OrderId(
                order.getOrderId())) {

            Shipment shipment = new Shipment();

            shipment.setOrder(order);
            shipment.setShipmentStatus(
                Shipment.ShipmentStatus.PENDING
            );

            shipments.save(shipment);
        }
    }

    // CANCEL PENDING PAYMENT

    @Transactional(propagation = Propagation.MANDATORY)
    public void cancelPendingPayment(Order order) {

        List<Payment> records =
            payments.findByOrder_OrderIdOrderByPaymentIdDesc(
                order.getOrderId()
            );

        for (Payment payment : records) {

            if (payment.getPaymentStatus()
                    == Payment.PaymentStatus.SUCCESS) {

                throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Paid order requires administrator review"
                );
            }

            if (payment.getPaymentStatus()
                    == Payment.PaymentStatus.PENDING) {

                payment.setPaymentStatus(
                    Payment.PaymentStatus.FAILED
                );

                payments.save(payment);
            }
        }
    }

    // CUSTOMER PAYMENT HISTORY

    @Transactional(readOnly = true)
    public List<PaymentResponse> getPayments(
        String email,
        String orderNumber
    ) {
        Order order = findOwnedOrder(email, orderNumber);

        return payments
            .findByOrder_OrderIdOrderByPaymentIdDesc(
                order.getOrderId()
            )
            .stream()
            .map(PaymentResponse::fromEntity)
            .toList();
    }

    // CUSTOMER SHIPMENT TRACKING

    @Transactional(readOnly = true)
    public List<ShipmentResponse> getShipments(
        String email,
        String orderNumber
    ) {
        Order order = findOwnedOrder(email, orderNumber);

        return shipments
            .findByOrder_OrderIdOrderByShipmentIdDesc(
                order.getOrderId()
            )
            .stream()
            .map(ShipmentResponse::fromEntity)
            .toList();
    }

    // ADMIN SHIPMENT UPDATE

    @Transactional
    public ShipmentResponse updateShipment(
        String email,
        String orderNumber,
        ShipmentUpdateRequest request
    ) {

        User admin = requireAdmin(email);
        Order order = lockOrder(orderNumber);

        if (order.getOrderStatus()
                == Order.OrderStatus.CANCELLED) {
            throw conflict("Order is cancelled");
        }

        initializeOrder(order);

        Shipment shipment = shipments
            .findFirstByOrder_OrderIdOrderByShipmentIdDesc(
                order.getOrderId()
            )
            .orElseThrow();

        Shipment.ShipmentStatus current =
            shipment.getShipmentStatus();

        Shipment.ShipmentStatus next =
            request.shipmentStatus();

        boolean allowed = current == next || switch (current) {
            case PENDING ->
                next == Shipment.ShipmentStatus.PACKED;

            case PACKED ->
                next == Shipment.ShipmentStatus.SHIPPED;

            case SHIPPED ->
                next == Shipment.ShipmentStatus.IN_TRANSIT
                || next == Shipment.ShipmentStatus.DELIVERED;

            case IN_TRANSIT ->
                next == Shipment.ShipmentStatus.DELIVERED;

            default -> false;
        };

        if (!allowed
            || next == Shipment.ShipmentStatus.RETURNED) {

            throw conflict("Invalid shipment transition");
        }

        if (request.courierName() != null) {
            shipment.setCourierName(
                request.courierName().trim()
            );
        }

        if (request.trackingNumber() != null) {
            shipment.setTrackingNumber(
                request.trackingNumber().trim()
            );
        }

        if (request.expectedDelivery() != null) {
            shipment.setExpectedDelivery(
                request.expectedDelivery()
            );
        }

        Order.OrderStatus previous =
            order.getOrderStatus();

        if (next == Shipment.ShipmentStatus.PACKED) {

            if (previous != Order.OrderStatus.PENDING
                && previous != Order.OrderStatus.CONFIRMED
                && previous != Order.OrderStatus.PROCESSING) {
                throw conflict("Order cannot be packed");
            }

            order.setOrderStatus(
                Order.OrderStatus.PROCESSING
            );
        }

        if (next == Shipment.ShipmentStatus.SHIPPED
            || next == Shipment.ShipmentStatus.IN_TRANSIT) {

            if (shipment.getCourierName() == null
                || shipment.getCourierName().isBlank()
                || shipment.getTrackingNumber() == null
                || shipment.getTrackingNumber().isBlank()) {

                throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Courier and tracking number are required"
                );
            }

            if (previous != Order.OrderStatus.PROCESSING
                && previous != Order.OrderStatus.SHIPPED) {
                throw conflict("Order cannot be shipped");
            }

            if (shipment.getShippedAt() == null) {
                shipment.setShippedAt(LocalDateTime.now());
            }

            order.setOrderStatus(
                Order.OrderStatus.SHIPPED
            );
        }

        if (next == Shipment.ShipmentStatus.DELIVERED) {

            if (previous != Order.OrderStatus.SHIPPED
                && previous != Order.OrderStatus.DELIVERED) {
                throw conflict("Order must be shipped first");
            }

            if (shipment.getDeliveredAt() == null) {
                shipment.setDeliveredAt(LocalDateTime.now());
            }

            order.setOrderStatus(
                Order.OrderStatus.DELIVERED
            );
        }

        shipment.setShipmentStatus(next);

        if (previous != order.getOrderStatus()) {

            OrderStatusHistory event =
                new OrderStatusHistory();

            event.setOrder(order);
            event.setChangedBy(admin);
            event.setPreviousStatus(previous);
            event.setNewStatus(order.getOrderStatus());
            event.setNotes("Shipment status: " + next.name());

            history.save(event);
        }

        shipments.saveAndFlush(shipment);
        entityManager.refresh(shipment);

        return ShipmentResponse.fromEntity(shipment);
    }

    // ADMIN CONFIRMS COD COLLECTION

    @Transactional
    public PaymentResponse confirmCodPayment(
        String email,
        String orderNumber
    ) {

        requireAdmin(email);

        Order order = lockOrder(orderNumber);

        if (order.getPaymentMethod()
                != Order.PaymentMethod.COD
            || order.getOrderStatus()
                != Order.OrderStatus.DELIVERED) {

            throw conflict(
                "COD collection requires a delivered order"
            );
        }

        initializeOrder(order);

        Payment payment = payments
            .findFirstByOrder_OrderIdOrderByPaymentIdDesc(
                order.getOrderId()
            )
            .orElseThrow();

        if (payment.getPaymentStatus()
                == Payment.PaymentStatus.SUCCESS) {
            return PaymentResponse.fromEntity(payment);
        }

        if (payment.getPaymentStatus()
                != Payment.PaymentStatus.PENDING) {
            throw conflict("Payment cannot be confirmed");
        }

        payment.setPaymentStatus(
            Payment.PaymentStatus.SUCCESS
        );

        payment.setPaidAt(LocalDateTime.now());
        payment.setVerifiedAt(LocalDateTime.now());

        payment.setTransactionId(
            "COD-" + order.getOrderNumber()
        );

        payments.saveAndFlush(payment);
        entityManager.refresh(payment);

        return PaymentResponse.fromEntity(payment);
    }

    // SECURITY HELPERS

    private User activeUser(String email) {

        return users.findByEmailIgnoreCase(email)
            .filter(User::isAccountActive)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Account unavailable"
                )
            );
    }

    private User requireAdmin(String email) {

        User user = activeUser(email);

        boolean admin = user.getRoles()
            .stream()
            .anyMatch(role ->
                "ADMIN".equals(role.getRoleName())
            );

        if (!admin) {
            throw new ResponseStatusException(
                HttpStatus.FORBIDDEN,
                "Administrator access required"
            );
        }

        return user;
    }

    private Order findOwnedOrder(
        String email,
        String orderNumber
    ) {

        User user = activeUser(email);

        return orders
            .findByOrderNumberAndUser_UserId(
                orderNumber,
                user.getUserId()
            )
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Order not found"
                )
            );
    }

    private Order lockOrder(String orderNumber) {

        Order order = orders.findByOrderNumber(orderNumber)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Order not found"
                )
            );

        Order locked = orders
            .findByIdForUpdate(order.getOrderId())
            .orElseThrow();

        entityManager.refresh(
            locked,
            LockModeType.PESSIMISTIC_WRITE
        );

        return locked;
    }

    private ResponseStatusException conflict(String message) {

        return new ResponseStatusException(
            HttpStatus.CONFLICT,
            message
        );
    }
}
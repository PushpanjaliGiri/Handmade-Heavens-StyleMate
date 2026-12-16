package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.*;
import com.handmadeheavens.stylemate.dto.*;
import com.handmadeheavens.stylemate.repository.*;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
public class OrderService {

    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final OrderStatusHistoryRepository historyRepository;

    private final UserRepository userRepository;
    private final AddressRepository addressRepository;
    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final InventoryRepository inventoryRepository;

    private final CheckoutService checkoutService;
    private final FulfillmentService fulfillmentService;
    private final EntityManager entityManager;

    public OrderService(
        OrderRepository orderRepository,
        OrderItemRepository orderItemRepository,
        OrderStatusHistoryRepository historyRepository,
        UserRepository userRepository,
        AddressRepository addressRepository,
        CartRepository cartRepository,
        CartItemRepository cartItemRepository,
        InventoryRepository inventoryRepository,
        CheckoutService checkoutService,
        FulfillmentService fulfillmentService,
        EntityManager entityManager
    ) {
        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
        this.historyRepository = historyRepository;
        this.userRepository = userRepository;
        this.addressRepository = addressRepository;
        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.inventoryRepository = inventoryRepository;
        this.checkoutService = checkoutService;
        this.fulfillmentService = fulfillmentService;
        this.entityManager = entityManager;
    }

    private User getActiveUser(String email) {

        return userRepository.findByEmailIgnoreCase(email)
            .filter(User::isAccountActive)
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Account unavailable"
                )
            );
    }

    private User getLockedUser(String email) {

        User user = getActiveUser(email);

        entityManager.refresh(
            user,
            LockModeType.PESSIMISTIC_WRITE
        );

        if (!user.isAccountActive()) {
            throw new ResponseStatusException(
                HttpStatus.UNAUTHORIZED,
                "Account unavailable"
            );
        }

        return user;
    }

    // =====================================
    // PLACE ORDER
    // =====================================

    @Transactional
    public OrderResponse placeOrder(
        String email,
        PlaceOrderRequest request
    ) {

        if (request.paymentMethod()
                != Order.PaymentMethod.COD) {

            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Only COD is currently enabled"
            );
        }

        User user = getLockedUser(email);

        Address address = addressRepository
            .findByAddressIdAndUser_UserId(
                request.addressId(),
                user.getUserId()
            )
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Delivery address not found"
                )
            );

        Cart cart = cartRepository
            .findByUserIdForUpdate(user.getUserId())
            .orElseThrow(() ->
                new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Cart is empty"
                )
            );

        List<CartItem> cartItems = new ArrayList<>(
            cartItemRepository
                .findByCart_CartIdOrderByCartItemIdAsc(
                    cart.getCartId()
                )
        );

        if (cartItems.isEmpty()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST,
                "Cart is empty"
            );
        }

        // Consistent inventory locking order

        cartItems.sort(
            Comparator.comparing(
                item -> item.getVariant().getVariantId()
            )
        );

        BigDecimal originalSubtotal = BigDecimal.ZERO;
        BigDecimal sellingSubtotal = BigDecimal.ZERO;

        List<OrderItem> orderItems = new ArrayList<>();

        for (CartItem item : cartItems) {

            ProductVariant variant = item.getVariant();
            Product product = variant.getProduct();

            if (!Boolean.TRUE.equals(variant.getIsActive())
                || !Boolean.TRUE.equals(product.getIsActive())
                || !Boolean.TRUE.equals(
                    product.getCategory().getIsActive()
                )) {

                throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Product is unavailable"
                );
            }

            Inventory inventory = inventoryRepository
                .findByVariantIdForUpdate(
                    variant.getVariantId()
                )
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.CONFLICT,
                        "Inventory unavailable"
                    )
                );

            entityManager.refresh(
                inventory,
                LockModeType.PESSIMISTIC_WRITE
            );

            int quantity = item.getQuantity();

            if (quantity < 1
                || inventory.getAvailableQuantity() < quantity) {

                throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Insufficient product stock"
                );
            }

            BigDecimal additional =
                variant.getAdditionalPrice() == null
                    ? BigDecimal.ZERO
                    : variant.getAdditionalPrice();

            BigDecimal price =
                product.getPrice().add(additional);

            BigDecimal oldPrice =
                product.getOriginalPrice() == null
                    ? price
                    : product.getOriginalPrice().add(additional);

            oldPrice = oldPrice.max(price);

            BigDecimal qty = BigDecimal.valueOf(quantity);

            originalSubtotal = originalSubtotal.add(
                oldPrice.multiply(qty)
            );

            sellingSubtotal = sellingSubtotal.add(
                price.multiply(qty)
            );

            // Deduct stock immediately for COD order

            inventory.setStockQuantity(
                inventory.getStockQuantity() - quantity
            );

            inventoryRepository.save(inventory);

            OrderItem orderItem = new OrderItem();

            orderItem.setVariant(variant);
            orderItem.setProductCode(product.getProductCode());
            orderItem.setProductName(product.getProductName());
            orderItem.setSize(variant.getSize());
            orderItem.setColor(variant.getColor());
            orderItem.setUnitPrice(price);
            orderItem.setQuantity(quantity);

            orderItems.add(orderItem);
        }

        BigDecimal discount =
            originalSubtotal.subtract(sellingSubtotal);

        BigDecimal shipping =
            checkoutService.calculateShipping(
                sellingSubtotal
            );

        Order order = new Order();

        order.setOrderNumber(generateOrderNumber());
        order.setUser(user);
        order.setCustomerName(address.getRecipientName());
        order.setCustomerEmail(user.getEmail());
        order.setCustomerPhone(address.getPhone());
        order.setAlternatePhone(address.getAlternatePhone());
        order.setDeliveryAddress(createAddressSnapshot(address));

        order.setSubtotal(originalSubtotal);
        order.setDiscount(discount);
        order.setShippingCharge(shipping);
        order.setTotalAmount(sellingSubtotal.add(shipping));

        order.setPaymentMethod(request.paymentMethod());
        order.setOrderStatus(Order.OrderStatus.PENDING);
        order.setCustomerNotes(request.customerNotes());

        orderRepository.saveAndFlush(order);
        fulfillmentService.initializeOrder(order);

        for (OrderItem item : orderItems) {
            item.setOrder(order);
        }

        orderItemRepository.saveAllAndFlush(orderItems);

        addHistory(
            order,
            user,
            null,
            Order.OrderStatus.PENDING,
            "Order placed successfully"
        );

        cartItemRepository.deleteByCart_CartId(
            cart.getCartId()
        );

        entityManager.flush();
        entityManager.refresh(order);

        return buildResponse(order);
    }

    // =====================================
    // CUSTOMER ORDER HISTORY
    // =====================================

    @Transactional(readOnly = true)
    public List<OrderResponse> getOrders(String email) {

        User user = getActiveUser(email);

        return orderRepository
            .findByUser_UserIdOrderByCreatedAtDesc(
                user.getUserId()
            )
            .stream()
            .map(this::buildResponse)
            .toList();
    }

    @Transactional(readOnly = true)
    public OrderResponse getOrder(
        String email,
        String orderNumber
    ) {

        User user = getActiveUser(email);

        return buildResponse(
            findOwnedOrder(user, orderNumber)
        );
    }

    // =====================================
    // CANCEL ORDER AND RESTORE STOCK
    // =====================================

    @Transactional
    public OrderResponse cancelOrder(
        String email,
        String orderNumber
    ) {

        User user = getLockedUser(email);

        Order ownedOrder =
            findOwnedOrder(user, orderNumber);

        Order order = orderRepository
            .findByIdForUpdate(ownedOrder.getOrderId())
            .orElseThrow();

        entityManager.refresh(
            order,
            LockModeType.PESSIMISTIC_WRITE
        );

        Order.OrderStatus previousStatus =
            order.getOrderStatus();

        if (previousStatus == Order.OrderStatus.CANCELLED) {
            return buildResponse(order);
        }

        if (order.getPaymentMethod() != Order.PaymentMethod.COD
            || (previousStatus != Order.OrderStatus.PENDING
            && previousStatus != Order.OrderStatus.CONFIRMED)) {

            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "This order cannot be cancelled automatically"
            );
        }

        List<OrderItem> items = new ArrayList<>(
            orderItemRepository
                .findByOrder_OrderIdOrderByOrderItemIdAsc(
                    order.getOrderId()
                )
        );

        if (items.stream().anyMatch(
                item -> item.getVariant() == null
        )) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT,
                "Inventory restoration requires administrator review"
            );
        }

        items.sort(
            Comparator.comparing(
                item -> item.getVariant().getVariantId()
            )
        );

        for (OrderItem item : items) {

            Inventory inventory = inventoryRepository
                .findByVariantIdForUpdate(
                    item.getVariant().getVariantId()
                )
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.CONFLICT,
                        "Inventory restoration failed"
                    )
                );

            entityManager.refresh(
                inventory,
                LockModeType.PESSIMISTIC_WRITE
            );

            inventory.setStockQuantity(
                inventory.getStockQuantity()
                + item.getQuantity()
            );

            inventoryRepository.save(inventory);
        }

        fulfillmentService.cancelPendingPayment(order);
        order.setOrderStatus(Order.OrderStatus.CANCELLED);

        orderRepository.saveAndFlush(order);

        addHistory(
            order,
            user,
            previousStatus,
            Order.OrderStatus.CANCELLED,
            "Cancelled by customer"
        );

        entityManager.flush();
        entityManager.refresh(order);

        return buildResponse(order);
    }

    // =====================================
    // ORDER TRACKING HISTORY
    // =====================================

    @Transactional(readOnly = true)
    public List<OrderStatusHistoryResponse> getHistory(
        String email,
        String orderNumber
    ) {

        User user = getActiveUser(email);

        Order order = findOwnedOrder(
            user,
            orderNumber
        );

        return historyRepository
            .findByOrder_OrderIdOrderByCreatedAtAscHistoryIdAsc(
                order.getOrderId()
            )
            .stream()
            .map(OrderStatusHistoryResponse::fromEntity)
            .toList();
    }

    private Order findOwnedOrder(
        User user,
        String orderNumber
    ) {

        return orderRepository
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

    private OrderResponse buildResponse(Order order) {

        List<OrderItemResponse> items =
            orderItemRepository
                .findByOrder_OrderIdOrderByOrderItemIdAsc(
                    order.getOrderId()
                )
                .stream()
                .map(OrderItemResponse::fromEntity)
                .toList();

        return OrderResponse.fromEntity(order, items);
    }

    private void addHistory(
        Order order,
        User user,
        Order.OrderStatus previousStatus,
        Order.OrderStatus newStatus,
        String notes
    ) {

        OrderStatusHistory history =
            new OrderStatusHistory();

        history.setOrder(order);
        history.setChangedBy(user);
        history.setPreviousStatus(previousStatus);
        history.setNewStatus(newStatus);
        history.setNotes(notes);

        historyRepository.save(history);
    }

    private String generateOrderNumber() {

        return "HH-ORD-"
            + LocalDate.now().format(
                DateTimeFormatter.BASIC_ISO_DATE
            )
            + "-"
            + UUID.randomUUID()
                .toString()
                .replace("-", "")
                .toUpperCase(Locale.ROOT);
    }

    private Map<String, Object> createAddressSnapshot(
        Address address
    ) {

        Map<String, Object> data =
            new LinkedHashMap<>();

        data.put("recipientName", address.getRecipientName());
        data.put("phone", address.getPhone());
        data.put("alternatePhone", address.getAlternatePhone());
        data.put("houseNumber", address.getHouseNumber());
        data.put("streetAddress", address.getStreetAddress());
        data.put("landmark", address.getLandmark());
        data.put("city", address.getCity());
        data.put("district", address.getDistrict());
        data.put("state", address.getState());
        data.put("pincode", address.getPincode());
        data.put("country", address.getCountry());

        return data;
    }
}
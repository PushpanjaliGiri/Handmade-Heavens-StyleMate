package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Order;

import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.persistence.LockModeType;

import java.util.List;
import java.util.Optional;
import java.math.BigDecimal;

@Repository
public interface OrderRepository
        extends JpaRepository<Order, Long> {

    List<Order> findByUser_UserIdOrderByCreatedAtDesc(
        Long userId
    );

    Optional<Order> findByOrderNumber(
        String orderNumber
    );

    Optional<Order> findByOrderNumberAndUser_UserId(
        String orderNumber,
        Long userId
    );

    Optional<Order> findByOrderIdAndUser_UserId(
        Long orderId,
        Long userId
    );

    List<Order> findAllByOrderByCreatedAtDesc();

    List<Order> findByOrderStatusOrderByCreatedAtDesc(
        Order.OrderStatus orderStatus
    );

    long countByOrderStatus(
        Order.OrderStatus orderStatus
    );

    long countByUser_UserId(Long userId);

    boolean existsByOrderNumber(String orderNumber);

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT o FROM CustomerOrder o
        WHERE o.orderId = :orderId
        """)
    Optional<Order> findByIdForUpdate(
        @Param("orderId") Long orderId
    );

    @Query("""
        SELECT COALESCE(SUM(o.totalAmount), 0)
        FROM CustomerOrder o
        WHERE o.orderStatus = :status
        """)
    BigDecimal getTotalAmountByStatus(
        @Param("status") Order.OrderStatus status
    );
}
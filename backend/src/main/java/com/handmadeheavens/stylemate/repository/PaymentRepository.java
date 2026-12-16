package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Payment;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.persistence.LockModeType;

import java.util.List;
import java.util.Optional;
import java.math.BigDecimal;

@Repository
public interface PaymentRepository
        extends JpaRepository<Payment, Long> {

    List<Payment> findByOrder_OrderIdOrderByPaymentIdDesc(
        Long orderId
    );

    Optional<Payment> findByTransactionId(
        String transactionId
    );

    Optional<Payment>
        findFirstByOrder_OrderIdOrderByPaymentIdDesc(
            Long orderId
        );

    List<Payment> findByPaymentStatus(
        Payment.PaymentStatus status
    );

    boolean existsByOrder_OrderId(Long orderId);

    long countByPaymentStatus(
        Payment.PaymentStatus status
    );

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT p FROM Payment p
        WHERE p.paymentId = :paymentId
        """)
    Optional<Payment> findByIdForUpdate(
        @Param("paymentId") Long paymentId
    );

    @Query("""
        SELECT COALESCE(SUM(p.amount), 0)
        FROM Payment p
        WHERE p.paymentStatus = :status
        """)
    BigDecimal getTotalByPaymentStatus(
        @Param("status") Payment.PaymentStatus status
    );
}
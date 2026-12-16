package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Payment;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record PaymentResponse(

    Long paymentId,
    String orderNumber,
    String transactionId,
    String paymentProvider,
    BigDecimal amount,
    String paymentMethod,
    String paymentStatus,
    LocalDateTime verifiedAt,
    LocalDateTime paidAt,
    LocalDateTime createdAt

) {

    public static PaymentResponse fromEntity(
        Payment payment
    ) {

        return new PaymentResponse(
            payment.getPaymentId(),
            payment.getOrder().getOrderNumber(),
            payment.getTransactionId(),
            payment.getPaymentProvider(),
            payment.getAmount(),
            payment.getPaymentMethod().name(),
            payment.getPaymentStatus().name(),
            payment.getVerifiedAt(),
            payment.getPaidAt(),
            payment.getCreatedAt()
        );
    }
}
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.OrderStatusHistory;

import java.time.LocalDateTime;

public record OrderStatusHistoryResponse(

    Long historyId,
    String previousStatus,
    String newStatus,
    String notes,
    LocalDateTime createdAt

) {

    public static OrderStatusHistoryResponse fromEntity(
        OrderStatusHistory history
    ) {

        return new OrderStatusHistoryResponse(

            history.getHistoryId(),

            history.getPreviousStatus() == null
                ? null
                : history.getPreviousStatus().name(),

            history.getNewStatus().name(),
            history.getNotes(),
            history.getCreatedAt()
        );
    }
}
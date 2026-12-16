package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.OrderItem;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface OrderItemRepository
        extends JpaRepository<OrderItem, Long> {

    List<OrderItem> findByOrder_OrderIdOrderByOrderItemIdAsc(
        Long orderId
    );

    long countByOrder_OrderId(Long orderId);

    List<OrderItem> findByProductCode(
        String productCode
    );
}
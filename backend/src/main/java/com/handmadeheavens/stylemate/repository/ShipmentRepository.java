package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Shipment;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.persistence.LockModeType;

import java.util.List;
import java.util.Optional;

@Repository
public interface ShipmentRepository
        extends JpaRepository<Shipment, Long> {

    List<Shipment> findByOrder_OrderIdOrderByShipmentIdDesc(
        Long orderId
    );

    Optional<Shipment>
        findFirstByOrder_OrderIdOrderByShipmentIdDesc(
            Long orderId
        );

    List<Shipment> findByTrackingNumber(
        String trackingNumber
    );

    List<Shipment> findByShipmentStatus(
        Shipment.ShipmentStatus status
    );

    long countByShipmentStatus(
        Shipment.ShipmentStatus status
    );

    boolean existsByOrder_OrderId(Long orderId);

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT s FROM Shipment s
        WHERE s.shipmentId = :shipmentId
        """)
    Optional<Shipment> findByIdForUpdate(
        @Param("shipmentId") Long shipmentId
    );
}
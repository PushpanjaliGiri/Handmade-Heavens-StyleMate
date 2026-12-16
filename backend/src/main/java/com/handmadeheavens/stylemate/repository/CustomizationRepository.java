package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Customization;

import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.persistence.LockModeType;

import java.util.List;
import java.util.Optional;

@Repository
public interface CustomizationRepository
        extends JpaRepository<Customization, Long> {

    List<Customization>
        findByUser_UserIdOrderByCreatedAtDesc(Long userId);

    Optional<Customization>
        findByRequestNumberAndUser_UserId(
            String requestNumber,
            Long userId
        );

    List<Customization> findAllByOrderByCreatedAtDesc();

    List<Customization>
        findByRequestStatusOrderByCreatedAtDesc(
            Customization.RequestStatus status
        );

    long countByRequestStatus(
        Customization.RequestStatus status
    );

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT c FROM Customization c
        WHERE c.requestNumber = :number
        """)
    Optional<Customization> findForUpdate(
        @Param("number") String number
    );
}
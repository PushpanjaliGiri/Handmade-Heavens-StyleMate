
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Cart;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.persistence.LockModeType;

import java.util.Optional;

@Repository
public interface CartRepository
        extends JpaRepository<Cart, Long> {

    // Find shopping cart by customer ID

    Optional<Cart> findByUser_UserId(
            Long userId
    );

    // Find shopping cart by customer email

    Optional<Cart> findByUser_EmailIgnoreCase(
            String email
    );

    // Check whether customer already has a cart

    boolean existsByUser_UserId(
            Long userId
    );

    // Find cart belonging to a specific customer

    Optional<Cart> findByCartIdAndUser_UserId(
            Long cartId,
            Long userId
    );

    // Lock existing cart during modification

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("""
        SELECT c FROM Cart c
        WHERE c.user.userId = :userId
        """)
    Optional<Cart> findByUserIdForUpdate(
            @Param("userId") Long userId
    );
}

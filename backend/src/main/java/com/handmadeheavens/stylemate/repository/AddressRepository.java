
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Address;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface AddressRepository
        extends JpaRepository<Address, Long> {

    // Retrieve all customer addresses
    // Display default address first

    List<Address>
        findByUser_UserIdOrderByIsDefaultDescCreatedAtDesc(
            Long userId
    );

    // Find address with customer ownership

    Optional<Address> findByAddressIdAndUser_UserId(
            Long addressId,
            Long userId
    );

    // Retrieve customer's default address

    Optional<Address>
        findFirstByUser_UserIdAndIsDefaultTrueOrderByAddressIdAsc(
            Long userId
    );

    // Count saved customer addresses

    long countByUser_UserId(
            Long userId
    );

    // Check whether customer owns an address

    boolean existsByAddressIdAndUser_UserId(
            Long addressId,
            Long userId
    );

    // Retrieve addresses by address type

    List<Address> findByUser_UserIdAndAddressType(
            Long userId,
            Address.AddressType addressType
    );

    // Remove default status from existing addresses

    @Modifying(
        clearAutomatically = true,
        flushAutomatically = true
    )
    @Query("""
        UPDATE Address a
        SET a.isDefault = false
        WHERE a.user.userId = :userId
        AND a.isDefault = true
        """)
    int resetDefaultAddresses(
            @Param("userId") Long userId
    );

    // Remove a customer's saved address

    long deleteByAddressIdAndUser_UserId(
            Long addressId,
            Long userId
    );
}


package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.User;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository
        extends JpaRepository<User, Long> {

    // Find user by email along with assigned roles

    @EntityGraph(attributePaths = "roles")
    Optional<User> findByEmailIgnoreCase(String email);

    // Check whether email is already registered

    boolean existsByEmailIgnoreCase(String email);

    // Find user by phone number

    List<User> findByPhone(String phone);

    // Check whether phone number is registered

    boolean existsByPhone(String phone);

    // Find users by account status

    List<User> findByAccountStatus(
            User.AccountStatus accountStatus
    );

    // Count users by account status

    long countByAccountStatus(
            User.AccountStatus accountStatus
    );

    // Retrieve users with a particular role

    List<User> findDistinctByRoles_RoleName(
            String roleName
    );

    // Count users with a particular role

    long countDistinctByRoles_RoleName(
            String roleName
    );

    // Search users by name

    List<User> findByFullNameContainingIgnoreCase(
            String fullName
    );

    // Retrieve recently registered users first

    List<User> findAllByOrderByCreatedAtDesc();

}

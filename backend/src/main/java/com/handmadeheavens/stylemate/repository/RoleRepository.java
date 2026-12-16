
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Role;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface RoleRepository
        extends JpaRepository<Role, Integer> {

    // Find role by name

    Optional<Role> findByRoleName(String roleName);

    // Find role by name ignoring case

    Optional<Role> findByRoleNameIgnoreCase(
            String roleName
    );

    // Check whether a role exists

    boolean existsByRoleName(String roleName);

    // Retrieve all roles in alphabetical order

    List<Role> findAllByOrderByRoleNameAsc();

}

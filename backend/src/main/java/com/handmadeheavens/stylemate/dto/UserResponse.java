
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.entity.Role;

import java.time.LocalDateTime;
import java.util.List;

public record UserResponse(

        Long userId,
        String name,
        String email,
        String phone,
        String accountStatus,
        boolean emailVerified,
        boolean phoneVerified,
        boolean marketingConsent,
        List<String> roles,
        LocalDateTime createdAt,
        LocalDateTime lastLogin

) {

    // Convert User entity into a safe API response

    public static UserResponse fromEntity(User user) {

        List<String> roleNames = user.getRoles()
                .stream()
                .map(Role::getRoleName)
                .sorted()
                .toList();

        return new UserResponse(

                user.getUserId(),

                user.getFullName(),

                user.getEmail(),

                user.getPhone(),

                user.getAccountStatus().name(),

                Boolean.TRUE.equals(
                    user.getEmailVerified()
                ),

                Boolean.TRUE.equals(
                    user.getPhoneVerified()
                ),

                Boolean.TRUE.equals(
                    user.getMarketingConsent()
                ),

                roleNames,

                user.getCreatedAt(),

                user.getLastLogin()

        );
    }
}


package com.handmadeheavens.stylemate.security;

import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.repository.UserRepository;

import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Locale;

@Service
@Transactional(readOnly = true)
public class CustomUserDetailsService
        implements UserDetailsService {

    private final UserRepository userRepository;

    public CustomUserDetailsService(
            UserRepository userRepository
    ) {
        this.userRepository = userRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String email)
            throws UsernameNotFoundException {

        // Normalize email address

        String normalizedEmail =
                email.trim().toLowerCase(Locale.ROOT);

        // Retrieve user from MySQL

        User user = userRepository
                .findByEmailIgnoreCase(normalizedEmail)
                .orElseThrow(() ->
                    new UsernameNotFoundException(
                        "Invalid email or password"
                    )
                );

        // Convert database roles into Spring Security roles

        var authorities = user.getRoles()
                .stream()
                .map(role ->
                    new SimpleGrantedAuthority(
                        "ROLE_" + role.getRoleName()
                    )
                )
                .toList();

        // Check account status

        boolean enabled =
                user.getAccountStatus()
                    == User.AccountStatus.ACTIVE;

        boolean accountNonLocked =
                user.getAccountStatus()
                    != User.AccountStatus.BLOCKED;

        // Return authenticated user details

        return org.springframework.security.core.userdetails.User
                .withUsername(user.getEmail())
                .password(user.getPasswordHash())
                .authorities(authorities)
                .disabled(!enabled)
                .accountLocked(!accountNonLocked)
                .accountExpired(false)
                .credentialsExpired(false)
                .build();
    }
}

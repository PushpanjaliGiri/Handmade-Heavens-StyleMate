
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.RegisterRequest;
import com.handmadeheavens.stylemate.dto.LoginRequest;
import com.handmadeheavens.stylemate.dto.UserResponse;

import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.entity.Role;

import com.handmadeheavens.stylemate.repository.UserRepository;
import com.handmadeheavens.stylemate.repository.RoleRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;

import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import org.springframework.dao.DataIntegrityViolationException;

import java.time.LocalDateTime;
import java.util.Locale;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;

    public AuthService(
            UserRepository userRepository,
            RoleRepository roleRepository,
            PasswordEncoder passwordEncoder,
            AuthenticationManager authenticationManager
    ) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
        this.authenticationManager = authenticationManager;
    }

    // =========================================
    // CUSTOMER REGISTRATION
    // =========================================

    @Transactional
    public UserResponse register(RegisterRequest request) {

        String email = normalizeEmail(request.email());

        String fullName = request.name().trim();

        String phone = normalizePhone(request.phone());

        // Validate customer name

        if (fullName.length() < 2) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Enter a valid full name"
            );
        }

        // Check duplicate email

        if (userRepository.existsByEmailIgnoreCase(email)) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "An account with this email already exists"
            );
        }

        // Check privacy consent

        if (!Boolean.TRUE.equals(request.privacyConsent())) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Privacy policy consent is required"
            );
        }

        // Retrieve default customer role

        Role customerRole = roleRepository
                .findByRoleName("CUSTOMER")
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.INTERNAL_SERVER_ERROR,
                                "Registration is temporarily unavailable"
                        )
                );

        // Create customer account

        User user = new User();

        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);

        // Store hashed password, never plain text

        user.setPasswordHash(
                passwordEncoder.encode(request.password())
        );

        user.setAccountStatus(
                User.AccountStatus.ACTIVE
        );

        user.setEmailVerified(false);
        user.setPhoneVerified(false);

        user.setPrivacyConsentAt(
                LocalDateTime.now()
        );

        user.setMarketingConsent(
                Boolean.TRUE.equals(
                        request.marketingConsent()
                )
        );

        // Assign CUSTOMER role automatically

        user.addRole(customerRole);

        // Save customer into MySQL

        User savedUser;

        try {

            savedUser = userRepository.saveAndFlush(user);

        } catch (DataIntegrityViolationException exception) {

            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Unable to register with these details"
            );
        }

        return UserResponse.fromEntity(savedUser);
    }

    // =========================================
    // CUSTOMER AND ADMIN LOGIN
    // =========================================

    public Authentication login(LoginRequest request) {

        String email = normalizeEmail(request.email());

        try {

            return authenticationManager.authenticate(

                    new UsernamePasswordAuthenticationToken(
                            email,
                            request.password()
                    )
            );

        } catch (AuthenticationException exception) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Invalid email or password"
            );
        }
    }

    // =========================================
    // UPDATE LAST LOGIN
    // =========================================

    @Transactional
    public UserResponse updateLastLogin(String email) {

        User user = findActiveUser(email);

        user.setLastLogin(
                LocalDateTime.now()
        );

        userRepository.save(user);

        return UserResponse.fromEntity(user);
    }

    // =========================================
    // CURRENT AUTHENTICATED USER
    // =========================================

    @Transactional(readOnly = true)
    public UserResponse getCurrentUser(String email) {

        User user = findActiveUser(email);

        return UserResponse.fromEntity(user);
    }

    // =========================================
    // FIND ACTIVE ACCOUNT
    // =========================================

    private User findActiveUser(String email) {

        return userRepository

                .findByEmailIgnoreCase(
                        normalizeEmail(email)
                )

                .filter(user ->
                        user.getAccountStatus()
                                == User.AccountStatus.ACTIVE
                )

                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.UNAUTHORIZED,
                                "Account is unavailable"
                        )
                );
    }

    // =========================================
    // EMAIL NORMALIZATION
    // =========================================

    private String normalizeEmail(String email) {

        return email.trim()
                .toLowerCase(Locale.ROOT);
    }

    // =========================================
    // PHONE NORMALIZATION
    // =========================================

    private String normalizePhone(String phone) {

        String normalizedPhone = phone.trim();

        if (!normalizedPhone.startsWith("+91")) {

            normalizedPhone = "+91" + normalizedPhone;
        }

        return normalizedPhone;
    }
}

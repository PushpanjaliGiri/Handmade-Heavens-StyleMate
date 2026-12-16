
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.UpdateProfileRequest;
import com.handmadeheavens.stylemate.dto.UserResponse;

import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.repository.UserRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

@Service
public class CustomerService {

    private final UserRepository userRepository;
    private final EntityManager entityManager;

    public CustomerService(
            UserRepository userRepository,
            EntityManager entityManager
    ) {

        this.userRepository = userRepository;
        this.entityManager = entityManager;
    }

    // =========================================
    // GET AUTHENTICATED CUSTOMER
    // =========================================

    private User getActiveUser(String email) {

        return userRepository
                .findByEmailIgnoreCase(email)
                .filter(User::isAccountActive)
                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.UNAUTHORIZED,
                        "Account is unavailable"
                    )
                );
    }

    // =========================================
    // GET CUSTOMER PROFILE
    // =========================================

    @Transactional(readOnly = true)
    public UserResponse getProfile(String email) {

        User user = getActiveUser(email);

        return UserResponse.fromEntity(user);
    }

    // =========================================
    // UPDATE CUSTOMER PROFILE
    // =========================================

    @Transactional
    public UserResponse updateProfile(

            String email,
            UpdateProfileRequest request

    ) {

        User user = getActiveUser(email);

        // Lock account during profile modification

        entityManager.refresh(
                user,
                LockModeType.PESSIMISTIC_WRITE
        );

        if (!user.isAccountActive()) {

            throw new ResponseStatusException(
                HttpStatus.UNAUTHORIZED,
                "Account is unavailable"
            );
        }

        // Update full name

        if (request.name() != null) {

            String name = request.name().trim();

            if (name.length() < 2
                    || name.length() > 100) {

                throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Enter a valid full name"
                );
            }

            user.setFullName(name);
        }

        // Update mobile number

        if (request.phone() != null) {

            String phone = normalizePhone(
                    request.phone()
            );

            // Reset verification if number changes

            if (!phone.equals(user.getPhone())) {

                user.setPhone(phone);

                user.setPhoneVerified(false);
            }
        }

        // Update marketing consent

        if (request.marketingConsent() != null) {

            user.setMarketingConsent(
                    request.marketingConsent()
            );
        }

        // Save updated profile

        User updatedUser =
                userRepository.saveAndFlush(user);

        return UserResponse.fromEntity(updatedUser);
    }

    // =========================================
    // NORMALIZE INDIAN MOBILE NUMBER
    // =========================================

    private String normalizePhone(String phone) {

        String normalizedPhone = phone.trim();

        if (!normalizedPhone.startsWith("+91")) {

            normalizedPhone =
                    "+91" + normalizedPhone;
        }

        if (!normalizedPhone.matches(
                "^\\+91[6-9][0-9]{9}$"
        )) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Enter a valid Indian mobile number"
            );
        }

        return normalizedPhone;
    }
}

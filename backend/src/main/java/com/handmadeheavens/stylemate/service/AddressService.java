
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.AddressRequest;
import com.handmadeheavens.stylemate.dto.AddressResponse;

import com.handmadeheavens.stylemate.entity.Address;
import com.handmadeheavens.stylemate.entity.User;

import com.handmadeheavens.stylemate.repository.AddressRepository;
import com.handmadeheavens.stylemate.repository.UserRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import java.util.List;

@Service
public class AddressService {

    private final AddressRepository addressRepository;
    private final UserRepository userRepository;
    private final EntityManager entityManager;

    private static final int MAX_ADDRESSES = 10;

    public AddressService(
            AddressRepository addressRepository,
            UserRepository userRepository,
            EntityManager entityManager
    ) {

        this.addressRepository = addressRepository;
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
    // LOCK CUSTOMER DURING ADDRESS MODIFICATION
    // =========================================

    private User getLockedUser(String email) {

        User user = getActiveUser(email);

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

        return user;
    }

    // =========================================
    // GET ALL CUSTOMER ADDRESSES
    // =========================================

    @Transactional(readOnly = true)
    public List<AddressResponse> getAddresses(
            String email
    ) {

        User user = getActiveUser(email);

        return addressRepository
                .findByUser_UserIdOrderByIsDefaultDescCreatedAtDesc(
                    user.getUserId()
                )
                .stream()
                .map(AddressResponse::fromEntity)
                .toList();
    }

    // =========================================
    // GET INDIVIDUAL ADDRESS
    // =========================================

    @Transactional(readOnly = true)
    public AddressResponse getAddress(
            String email,
            Long addressId
    ) {

        User user = getActiveUser(email);

        Address address = findOwnedAddress(
                user.getUserId(),
                addressId
        );

        return AddressResponse.fromEntity(address);
    }

    // =========================================
    // ADD NEW DELIVERY ADDRESS
    // =========================================

    @Transactional
    public AddressResponse addAddress(
            String email,
            AddressRequest request
    ) {

        User user = getLockedUser(email);

        long addressCount = addressRepository
                .countByUser_UserId(
                    user.getUserId()
                );

        if (addressCount >= MAX_ADDRESSES) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Maximum 10 addresses are allowed"
            );
        }

        boolean makeDefault =
                addressCount == 0
                || request.isDefaultAddress();

        if (makeDefault) {

            resetDefaultAddresses(
                    user.getUserId()
            );
        }

        Address address = new Address();

        address.setUser(user);

        applyAddressDetails(address, request);

        address.setIsDefault(makeDefault);

        Address savedAddress =
                addressRepository.saveAndFlush(address);

        entityManager.refresh(savedAddress);

        return AddressResponse.fromEntity(
                savedAddress
        );
    }

    // =========================================
    // UPDATE EXISTING ADDRESS
    // =========================================

    @Transactional
    public AddressResponse updateAddress(

            String email,
            Long addressId,
            AddressRequest request

    ) {

        User user = getLockedUser(email);

        Address address = findOwnedAddress(
                user.getUserId(),
                addressId
        );

        boolean makeDefault =
                Boolean.TRUE.equals(
                    address.getIsDefault()
                )
                || request.isDefaultAddress();

        if (makeDefault) {

            resetDefaultAddresses(
                    user.getUserId()
            );
        }

        applyAddressDetails(address, request);

        address.setIsDefault(makeDefault);

        Address updatedAddress =
                addressRepository.saveAndFlush(address);

        return AddressResponse.fromEntity(
                updatedAddress
        );
    }

    // =========================================
    // SET DEFAULT DELIVERY ADDRESS
    // =========================================

    @Transactional
    public AddressResponse setDefaultAddress(

            String email,
            Long addressId

    ) {

        User user = getLockedUser(email);

        Address address = findOwnedAddress(
                user.getUserId(),
                addressId
        );

        resetDefaultAddresses(
                user.getUserId()
        );

        address.setIsDefault(true);

        Address savedAddress =
                addressRepository.saveAndFlush(address);

        return AddressResponse.fromEntity(
                savedAddress
        );
    }

    // =========================================
    // GET DEFAULT DELIVERY ADDRESS
    // =========================================

    @Transactional(readOnly = true)
    public AddressResponse getDefaultAddress(
            String email
    ) {

        User user = getActiveUser(email);

        Address address = addressRepository

                .findFirstByUser_UserIdAndIsDefaultTrueOrderByAddressIdAsc(
                    user.getUserId()
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "No default address found"
                    )
                );

        return AddressResponse.fromEntity(address);
    }

    // =========================================
    // DELETE CUSTOMER ADDRESS
    // =========================================

    @Transactional
    public void deleteAddress(

            String email,
            Long addressId

    ) {

        User user = getLockedUser(email);

        Address address = findOwnedAddress(
                user.getUserId(),
                addressId
        );

        boolean wasDefault =
                Boolean.TRUE.equals(
                    address.getIsDefault()
                );

        addressRepository.delete(address);

        addressRepository.flush();

        // Assign another default address if necessary

        if (wasDefault) {

            List<Address> remainingAddresses =
                    addressRepository
                        .findByUser_UserIdOrderByIsDefaultDescCreatedAtDesc(
                            user.getUserId()
                        );

            if (!remainingAddresses.isEmpty()) {

                resetDefaultAddresses(
                        user.getUserId()
                );

                Address newDefault =
                        remainingAddresses.getFirst();

                newDefault.setIsDefault(true);

                addressRepository.saveAndFlush(
                        newDefault
                );
            }
        }
    }

    // =========================================
    // CUSTOMER OWNERSHIP VALIDATION
    // =========================================

    private Address findOwnedAddress(

            Long userId,
            Long addressId

    ) {

        return addressRepository

                .findByAddressIdAndUser_UserId(
                    addressId,
                    userId
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Address not found"
                    )
                );
    }

    // =========================================
    // RESET EXISTING DEFAULT ADDRESSES
    // =========================================

    private void resetDefaultAddresses(
            Long userId
    ) {

        List<Address> addresses =
                addressRepository
                    .findByUser_UserIdOrderByIsDefaultDescCreatedAtDesc(
                        userId
                    );

        for (Address address : addresses) {

            if (Boolean.TRUE.equals(
                    address.getIsDefault()
            )) {

                address.setIsDefault(false);
            }
        }

        addressRepository.flush();
    }

    // =========================================
    // APPLY ADDRESS DETAILS
    // =========================================

    private void applyAddressDetails(

            Address address,
            AddressRequest request

    ) {

        String recipientName =
                request.recipientName().trim();

        if (recipientName.length() < 2) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Enter a valid recipient name"
            );
        }

        address.setRecipientName(
                recipientName
        );

        address.setPhone(
                normalizePhone(request.phone())
        );

        address.setAlternatePhone(
                normalizePhone(request.alternatePhone())
        );

        address.setHouseNumber(
                cleanOptional(request.houseNumber())
        );

        address.setStreetAddress(
                request.streetAddress().trim()
        );

        address.setLandmark(
                cleanOptional(request.landmark())
        );

        address.setCity(
                request.city().trim()
        );

        address.setDistrict(
                cleanOptional(request.district())
        );

        address.setState(
                request.state().trim()
        );

        address.setPincode(
                request.pincode().trim()
        );

        address.setCountry("India");

        address.setAddressType(
                request.addressType()
        );
    }

    // =========================================
    // NORMALIZE MOBILE NUMBER
    // =========================================

    private String normalizePhone(String phone) {

        if (phone == null || phone.isBlank()) {

            return null;
        }

        String normalized = phone.trim();

        if (!normalized.startsWith("+91")) {

            normalized = "+91" + normalized;
        }

        return normalized;
    }

    // =========================================
    // CLEAN OPTIONAL FIELDS
    // =========================================

    private String cleanOptional(String value) {

        if (value == null || value.isBlank()) {

            return null;
        }

        return value.trim();
    }
}


package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Address;

import java.time.LocalDateTime;

public record AddressResponse(

        Long addressId,
        String recipientName,
        String phone,
        String alternatePhone,
        String houseNumber,
        String streetAddress,
        String landmark,
        String city,
        String district,
        String state,
        String pincode,
        String country,
        String addressType,
        boolean isDefault,
        LocalDateTime createdAt

) {

    // Convert Address entity into API response

    public static AddressResponse fromEntity(
            Address address
    ) {

        return new AddressResponse(

                address.getAddressId(),

                address.getRecipientName(),

                address.getPhone(),

                address.getAlternatePhone(),

                address.getHouseNumber(),

                address.getStreetAddress(),

                address.getLandmark(),

                address.getCity(),

                address.getDistrict(),

                address.getState(),

                address.getPincode(),

                address.getCountry(),

                address.getAddressType() == null
                    ? "OTHER"
                    : address.getAddressType().name(),

                Boolean.TRUE.equals(
                    address.getIsDefault()
                ),

                address.getCreatedAt()
        );
    }
}

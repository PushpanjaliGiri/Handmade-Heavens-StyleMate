
package com.handmadeheavens.stylemate.dto;

import com.handmadeheavens.stylemate.entity.Address;
import jakarta.validation.constraints.*;

public record AddressRequest(

        @NotBlank(message = "Recipient name is required")
        @Size(min = 2, max = 100)
        String recipientName,

        @NotBlank(message = "Phone number is required")
        @Pattern(
            regexp = "^(\\+91)?[6-9][0-9]{9}$",
            message = "Enter a valid Indian mobile number"
        )
        String phone,

        @Pattern(
            regexp = "^(?:(\\+91)?[6-9][0-9]{9})?$",
            message = "Enter a valid alternate mobile number"
        )
        String alternatePhone,

        @Size(max = 50)
        String houseNumber,

        @NotBlank(message = "Street address is required")
        @Size(max = 255)
        String streetAddress,

        @Size(max = 150)
        String landmark,

        @NotBlank(message = "City is required")
        @Size(max = 100)
        String city,

        @Size(max = 100)
        String district,

        @NotBlank(message = "State is required")
        @Size(max = 100)
        String state,

        @NotBlank(message = "PIN code is required")
        @Pattern(
            regexp = "^[1-9][0-9]{5}$",
            message = "Enter a valid six-digit PIN code"
        )
        String pincode,

        @Pattern(
            regexp = "(?i)^India$",
            message = "Currently, delivery is available only in India"
        )
        String country,

        @NotNull(message = "Address type is required")
        Address.AddressType addressType,

        Boolean isDefault

) {

    public boolean isDefaultAddress() {

        return Boolean.TRUE.equals(isDefault);
    }

    public String getDeliveryCountry() {

        return "India";
    }
}


package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

public record UpdateProfileRequest(

        @Size(
            min = 2,
            max = 100,
            message = "Name must contain 2 to 100 characters"
        )
        @Pattern(
            regexp = "(?s).*\\S.*",
            message = "Name cannot be blank"
        )
        String name,

        @Pattern(
            regexp = "^(\\+91)?[6-9][0-9]{9}$",
            message = "Enter a valid Indian mobile number"
        )
        String phone,

        Boolean marketingConsent

) {
}


package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.*;

public record RegisterRequest(

        @NotBlank(message = "Full name is required")
        @Size(
            min = 2,
            max = 100,
            message = "Name must contain 2 to 100 characters"
        )
        String name,

        @NotBlank(message = "Email is required")
        @Email(message = "Enter a valid email address")
        @Size(
            max = 150,
            message = "Email is too long"
        )
        String email,

        @NotBlank(message = "Phone number is required")
        @Pattern(
            regexp = "^(\\+91)?[6-9][0-9]{9}$",
            message = "Enter a valid Indian mobile number"
        )
        String phone,

        @NotBlank(message = "Password is required")
        @Size(
            min = 15,
            max = 128,
            message = "Password must contain 15 to 128 characters"
        )
        String password,

        @NotNull(message = "Privacy consent is required")
        @AssertTrue(
            message = "You must accept the privacy policy"
        )
        Boolean privacyConsent,

        Boolean marketingConsent

) {
}

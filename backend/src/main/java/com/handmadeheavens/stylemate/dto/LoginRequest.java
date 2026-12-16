
package com.handmadeheavens.stylemate.dto;

import jakarta.validation.constraints.*;

public record LoginRequest(

        @NotBlank(message = "Email is required")
        @Email(message = "Enter a valid email address")
        @Size(
            max = 150,
            message = "Email is too long"
        )
        String email,

        @NotBlank(message = "Password is required")
        @Size(
            max = 128,
            message = "Password is too long"
        )
        String password,

        Boolean rememberMe

) {

    // Check whether Remember Me is enabled

    public boolean isRememberMeEnabled() {

        return Boolean.TRUE.equals(rememberMe);
    }
}

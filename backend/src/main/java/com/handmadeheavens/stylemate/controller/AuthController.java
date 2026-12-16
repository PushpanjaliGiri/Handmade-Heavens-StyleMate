
package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.dto.RegisterRequest;
import com.handmadeheavens.stylemate.dto.LoginRequest;
import com.handmadeheavens.stylemate.dto.UserResponse;

import com.handmadeheavens.stylemate.service.AuthService;

import jakarta.validation.Valid;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import org.springframework.security.core.Authentication;
import org.springframework.security.authentication.AnonymousAuthenticationToken;

import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;

import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.security.web.context.SecurityContextRepository;

import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;
import org.springframework.security.web.csrf.CsrfToken;

import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    private final SecurityContextRepository
            securityContextRepository =
                new HttpSessionSecurityContextRepository();

    public AuthController(AuthService authService) {

        this.authService = authService;
    }

    // =========================================
    // CSRF TOKEN
    // =========================================

    @GetMapping("/csrf")
    public ResponseEntity<Map<String, Object>> getCsrfToken(
            CsrfToken csrfToken
    ) {

        return ResponseEntity.ok(
                Map.of(
                    "token", csrfToken.getToken(),
                    "headerName", csrfToken.getHeaderName(),
                    "parameterName", csrfToken.getParameterName()
                )
        );
    }

    // =========================================
    // CUSTOMER REGISTRATION
    // =========================================

    @PostMapping("/register")
    public ResponseEntity<Map<String, Object>> register(

            @Valid @RequestBody RegisterRequest request

    ) {

        UserResponse user = authService.register(request);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(
                    Map.of(
                        "success", true,
                        "message", "Registration successful",
                        "user", user
                    )
                );
    }

    // =========================================
    // CUSTOMER AND ADMIN LOGIN
    // =========================================

    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(

            @Valid @RequestBody LoginRequest request,

            HttpServletRequest servletRequest,

            HttpServletResponse servletResponse

    ) {

        // Verify email and password

        Authentication authentication =
                authService.login(request);

        // Update last login timestamp

        UserResponse user =
                authService.updateLastLogin(
                    authentication.getName()
                );

        // Invalidate previous session

        HttpSession previousSession =
                servletRequest.getSession(false);

        if (previousSession != null) {

            previousSession.invalidate();
        }

        // Create a new security context

        SecurityContext securityContext =
                SecurityContextHolder.createEmptyContext();

        securityContext.setAuthentication(
                authentication
        );

        // Store authenticated user

        SecurityContextHolder.setContext(
                securityContext
        );

        // Create secure server-side session

        HttpSession session =
                servletRequest.getSession(true);

        session.setMaxInactiveInterval(30 * 60);

        // Save authentication into session

        securityContextRepository.saveContext(
                securityContext,
                servletRequest,
                servletResponse
        );

        return ResponseEntity.ok(

                Map.of(
                    "success", true,
                    "message", "Login successful",
                    "user", user
                )
        );
    }

    // =========================================
    // CURRENT AUTHENTICATED USER
    // =========================================

    @GetMapping("/me")
    public ResponseEntity<Map<String, Object>> getCurrentUser(

            Authentication authentication

    ) {

        if (authentication == null

                || !authentication.isAuthenticated()

                || authentication instanceof
                    AnonymousAuthenticationToken) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Please login to continue"
            );
        }

        UserResponse user =
                authService.getCurrentUser(
                    authentication.getName()
                );

        return ResponseEntity.ok(

                Map.of(
                    "success", true,
                    "user", user
                )
        );
    }

    // =========================================
    // CUSTOMER AND ADMIN LOGOUT
    // =========================================

    @PostMapping("/logout")
    public ResponseEntity<Map<String, Object>> logout(

            HttpServletRequest request,

            HttpServletResponse response,

            Authentication authentication

    ) {

        SecurityContextLogoutHandler logoutHandler =
                new SecurityContextLogoutHandler();

        logoutHandler.setInvalidateHttpSession(true);

        logoutHandler.setClearAuthentication(true);

        logoutHandler.logout(
                request,
                response,
                authentication
        );

        return ResponseEntity.ok(

                Map.of(
                    "success", true,
                    "message", "Logout successful"
                )
        );
    }
}

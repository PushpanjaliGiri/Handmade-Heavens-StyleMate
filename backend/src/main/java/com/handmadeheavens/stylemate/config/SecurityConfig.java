
package com.handmadeheavens.stylemate.config;

import com.handmadeheavens.stylemate.security.CustomUserDetailsService;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;

import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.ProviderManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;

import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.crypto.password.Pbkdf2PasswordEncoder;

import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.HttpStatusEntryPoint;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.security.web.csrf.HttpSessionCsrfTokenRepository;

import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import java.util.List;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    // =========================================
    // PASSWORD HASHING
    // =========================================

    @Bean
    public PasswordEncoder passwordEncoder() {

        return Pbkdf2PasswordEncoder
                .defaultsForSpringSecurity_v5_8();
    }

    // =========================================
    // DATABASE AUTHENTICATION MANAGER
    // =========================================

    @Bean
    public AuthenticationManager authenticationManager(

            CustomUserDetailsService userDetailsService,

            PasswordEncoder passwordEncoder

    ) {

        DaoAuthenticationProvider provider =
                new DaoAuthenticationProvider(
                    userDetailsService
                );

        provider.setPasswordEncoder(passwordEncoder);

        return new ProviderManager(provider);
    }

    // =========================================
    // SECURITY FILTER CHAIN
    // =========================================

    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http
    ) throws Exception {

        http

            // Enable frontend communication

            .cors(Customizer.withDefaults())

            // Protect state-changing requests

            .csrf(csrf -> csrf
                .csrfTokenRepository(
                    new HttpSessionCsrfTokenRepository()
                )
            )

            // Server-side authentication sessions

            .securityContext(context -> context
                .securityContextRepository(
                    new HttpSessionSecurityContextRepository()
                )
                .requireExplicitSave(true)
            )

            .sessionManagement(session -> session

                .sessionCreationPolicy(
                    SessionCreationPolicy.IF_REQUIRED
                )

                .sessionFixation(fixation ->
                    fixation.changeSessionId()
                )
            )

            // Endpoint permissions

            .authorizeHttpRequests(auth -> auth

                // Public health check

                .requestMatchers(
                    HttpMethod.GET,
                    "/actuator/health"
                ).permitAll()

                // Public CSRF token endpoint

                .requestMatchers(
                    HttpMethod.GET,
                    "/api/auth/csrf"
                ).permitAll()

                // Customer registration and login

                .requestMatchers(
                    HttpMethod.POST,
                    "/api/auth/register",
                    "/api/auth/login"
                ).permitAll()

                // Public category APIs

                .requestMatchers(
                    HttpMethod.GET,
                    "/api/categories",
                    "/api/categories/**"
                ).permitAll()

                // Public product and variant APIs

                .requestMatchers(
                    HttpMethod.GET,
                    "/api/products",
                    "/api/products/**"
                ).permitAll()

                // Admin operations

                .requestMatchers(
                    "/api/admin/**"
                ).hasRole("ADMIN")

                // Authenticated account APIs

                .requestMatchers(
                    "/api/auth/me",
                    "/api/auth/logout"
                ).authenticated()

                // All other requests

                .anyRequest().authenticated()
            )

            // REST API error responses

            .exceptionHandling(exception -> exception

                .authenticationEntryPoint(
                    new HttpStatusEntryPoint(
                        HttpStatus.UNAUTHORIZED
                    )
                )

                .accessDeniedHandler(
                    (request, response, denied) -> {

                        response.setStatus(
                            HttpStatus.FORBIDDEN.value()
                        );

                        response.setContentType(
                            "application/json"
                        );

                        response.getWriter().write(
                            """
                            {
                                "success": false,
                                "message": "Access denied or invalid CSRF token"
                            }
                            """
                        );
                    }
                )
            )

            // Disable default authentication pages

            .formLogin(AbstractHttpConfigurer::disable)

            .httpBasic(AbstractHttpConfigurer::disable)

            // Logout handled by AuthController

            .logout(AbstractHttpConfigurer::disable)

            // Disable unnecessary request caching

            .requestCache(AbstractHttpConfigurer::disable);

        return http.build();
    }

    // =========================================
    // FRONTEND CORS CONFIGURATION
    // =========================================

    @Bean
    public CorsConfigurationSource corsConfigurationSource() {

        CorsConfiguration configuration =
                new CorsConfiguration();

        configuration.setAllowedOrigins(
                List.of(
                    "http://127.0.0.1:5500",
                    "http://localhost:5500"
                )
        );

        configuration.setAllowedMethods(
                List.of(
                    "GET",
                    "POST",
                    "PUT",
                    "PATCH",
                    "DELETE",
                    "OPTIONS"
                )
        );

        configuration.setAllowedHeaders(
                List.of(
                    "Content-Type",
                    "Accept",
                    "Authorization",
                    "X-CSRF-TOKEN",
                    "X-XSRF-TOKEN"
                )
        );

        configuration.setAllowCredentials(true);

        configuration.setMaxAge(3600L);

        UrlBasedCorsConfigurationSource source =
                new UrlBasedCorsConfigurationSource();

        source.registerCorsConfiguration(
                "/**",
                configuration
        );

        return source;
    }
}

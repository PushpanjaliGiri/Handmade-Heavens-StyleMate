
package com.handmadeheavens.stylemate.entity;

import jakarta.persistence.*;

import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "users")
public class User {

    // =========================================
    // ACCOUNT STATUS
    // =========================================

    public enum AccountStatus {
        ACTIVE,
        INACTIVE,
        BLOCKED
    }

    // =========================================
    // USER DETAILS
    // =========================================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_id")
    private Long userId;

    @Column(name = "full_name",
            nullable = false,
            length = 100)
    private String fullName;

    @Column(name = "email",
            nullable = false,
            unique = true,
            length = 150)
    private String email;

    @Column(name = "phone", length = 15)
    private String phone;

    @Column(name = "password_hash",
            nullable = false,
            length = 255)
    private String passwordHash;

    @Enumerated(EnumType.STRING)
    @Column(name = "account_status")
    private AccountStatus accountStatus =
            AccountStatus.ACTIVE;

    // =========================================
    // ACCOUNT VERIFICATION
    // =========================================

    @Column(name = "email_verified")
    private Boolean emailVerified = false;

    @Column(name = "phone_verified")
    private Boolean phoneVerified = false;

    // =========================================
    // PRIVACY AND CONSENT
    // =========================================

    @Column(name = "privacy_consent_at",
            nullable = false)
    private LocalDateTime privacyConsentAt;

    @Column(name = "marketing_consent")
    private Boolean marketingConsent = false;

    // =========================================
    // ACCOUNT TIMESTAMPS
    // =========================================

    @Column(name = "last_login")
    private LocalDateTime lastLogin;

    @Column(name = "created_at",
            insertable = false,
            updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at",
            insertable = false,
            updatable = false)
    private LocalDateTime updatedAt;

    // =========================================
    // USER-ROLE RELATIONSHIP
    // =========================================

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
            name = "user_roles",
            joinColumns = @JoinColumn(
                    name = "user_id"
            ),
            inverseJoinColumns = @JoinColumn(
                    name = "role_id"
            )
    )
    private Set<Role> roles = new HashSet<>();

    // =========================================
    // DEFAULT CONSTRUCTOR
    // =========================================

    public User() {
    }

    // =========================================
    // GETTERS AND SETTERS
    // =========================================

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public AccountStatus getAccountStatus() {
        return accountStatus;
    }

    public void setAccountStatus(
            AccountStatus accountStatus
    ) {
        this.accountStatus = accountStatus;
    }

    public Boolean getEmailVerified() {
        return emailVerified;
    }

    public void setEmailVerified(
            Boolean emailVerified
    ) {
        this.emailVerified = emailVerified;
    }

    public Boolean getPhoneVerified() {
        return phoneVerified;
    }

    public void setPhoneVerified(
            Boolean phoneVerified
    ) {
        this.phoneVerified = phoneVerified;
    }

    public LocalDateTime getPrivacyConsentAt() {
        return privacyConsentAt;
    }

    public void setPrivacyConsentAt(
            LocalDateTime privacyConsentAt
    ) {
        this.privacyConsentAt = privacyConsentAt;
    }

    public Boolean getMarketingConsent() {
        return marketingConsent;
    }

    public void setMarketingConsent(
            Boolean marketingConsent
    ) {
        this.marketingConsent = marketingConsent;
    }

    public LocalDateTime getLastLogin() {
        return lastLogin;
    }

    public void setLastLogin(
            LocalDateTime lastLogin
    ) {
        this.lastLogin = lastLogin;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    // =========================================
    // ROLE MANAGEMENT
    // =========================================

    public Set<Role> getRoles() {
        return roles;
    }

    public void setRoles(Set<Role> roles) {
        this.roles = roles == null
                ? new HashSet<>()
                : new HashSet<>(roles);
    }

    public void addRole(Role role) {

        if (role != null) {
            this.roles.add(role);
        }
    }

    public void removeRole(Role role) {
        this.roles.remove(role);
    }

    // Check whether a user has a specific role

    public boolean hasRole(String roleName) {

        return roles.stream()
                .anyMatch(role ->
                    roleName.equalsIgnoreCase(
                        role.getRoleName()
                    )
                );
    }

    // Check whether account is active

    public boolean isAccountActive() {

        return accountStatus == AccountStatus.ACTIVE;
    }
}

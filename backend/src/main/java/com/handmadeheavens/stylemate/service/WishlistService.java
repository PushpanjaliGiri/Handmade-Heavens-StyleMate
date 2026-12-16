
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.WishlistRequest;
import com.handmadeheavens.stylemate.dto.WishlistResponse;

import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.entity.Product;
import com.handmadeheavens.stylemate.entity.WishlistItem;

import com.handmadeheavens.stylemate.repository.UserRepository;
import com.handmadeheavens.stylemate.repository.ProductRepository;
import com.handmadeheavens.stylemate.repository.WishlistRepository;
import com.handmadeheavens.stylemate.repository.InventoryRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import java.util.List;
import java.util.Map;

@Service
public class WishlistService {

    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final WishlistRepository wishlistRepository;
    private final InventoryRepository inventoryRepository;
    private final EntityManager entityManager;

    public WishlistService(
            UserRepository userRepository,
            ProductRepository productRepository,
            WishlistRepository wishlistRepository,
            InventoryRepository inventoryRepository,
            EntityManager entityManager
    ) {

        this.userRepository = userRepository;
        this.productRepository = productRepository;
        this.wishlistRepository = wishlistRepository;
        this.inventoryRepository = inventoryRepository;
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
    // LOCK USER DURING WISHLIST MODIFICATION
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
    // GET CUSTOMER WISHLIST
    // =========================================

    @Transactional(readOnly = true)
    public List<WishlistResponse> getWishlist(
            String email
    ) {

        User user = getActiveUser(email);

        return buildWishlist(user.getUserId());
    }

    // =========================================
    // ADD PRODUCT TO WISHLIST
    // =========================================

    @Transactional
    public List<WishlistResponse> addToWishlist(

            String email,
            WishlistRequest request

    ) {

        User user = getLockedUser(email);

        Product product = productRepository

                .findByProductCodeAndIsActiveTrue(
                    request.productCode().trim()
                )

                .filter(item ->
                    Boolean.TRUE.equals(
                        item.getCategory().getIsActive()
                    )
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Product is unavailable"
                    )
                );

        // Prevent duplicate wishlist entries

        boolean alreadyExists = wishlistRepository

                .existsByUser_UserIdAndProduct_ProductId(
                    user.getUserId(),
                    product.getProductId()
                );

        if (!alreadyExists) {

            WishlistItem item = new WishlistItem();

            item.setUser(user);

            item.setProduct(product);

            wishlistRepository.saveAndFlush(item);

            entityManager.refresh(item);
        }

        return buildWishlist(user.getUserId());
    }

    // =========================================
    // REMOVE PRODUCT BY PRODUCT CODE
    // =========================================

    @Transactional
    public List<WishlistResponse> removeFromWishlist(

            String email,
            String productCode

    ) {

        User user = getLockedUser(email);

        wishlistRepository

                .findByUser_UserIdAndProduct_ProductCode(
                    user.getUserId(),
                    productCode
                )

                .ifPresent(wishlistRepository::delete);

        wishlistRepository.flush();

        return buildWishlist(user.getUserId());
    }

    // =========================================
    // REMOVE BY WISHLIST ITEM ID
    // =========================================

    @Transactional
    public List<WishlistResponse> removeWishlistItem(

            String email,
            Long wishlistItemId

    ) {

        User user = getLockedUser(email);

        WishlistItem item = wishlistRepository

                .findByWishlistItemIdAndUser_UserId(
                    wishlistItemId,
                    user.getUserId()
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Wishlist item not found"
                    )
                );

        wishlistRepository.delete(item);

        wishlistRepository.flush();

        return buildWishlist(user.getUserId());
    }

    // =========================================
    // CHECK WHETHER PRODUCT IS SAVED
    // =========================================

    @Transactional(readOnly = true)
    public boolean isInWishlist(

            String email,
            String productCode

    ) {

        User user = getActiveUser(email);

        return wishlistRepository

                .findByUser_UserIdAndProduct_ProductCode(
                    user.getUserId(),
                    productCode
                )

                .isPresent();
    }

    // =========================================
    // GET WISHLIST COUNT
    // =========================================

    @Transactional(readOnly = true)
    public long getWishlistCount(String email) {

        User user = getActiveUser(email);

        return wishlistRepository
                .countByUser_UserId(
                    user.getUserId()
                );
    }

    // =========================================
    // CLEAR CUSTOMER WISHLIST
    // =========================================

    @Transactional
    public Map<String, Object> clearWishlist(
            String email
    ) {

        User user = getLockedUser(email);

        long deletedItems = wishlistRepository

                .deleteByUser_UserId(
                    user.getUserId()
                );

        wishlistRepository.flush();

        return Map.of(

                "success", true,

                "message", "Wishlist cleared successfully",

                "deletedItems", deletedItems,

                "totalItems", 0
        );
    }

    // =========================================
    // BUILD WISHLIST RESPONSE
    // =========================================

    private List<WishlistResponse> buildWishlist(
            Long userId
    ) {

        return wishlistRepository

                .findByUser_UserIdOrderByCreatedAtDesc(
                    userId
                )

                .stream()

                .map(item -> {

                    Long stock = inventoryRepository

                            .getAvailableStockByProductId(
                                item.getProduct()
                                    .getProductId()
                            );

                    return WishlistResponse.fromEntity(

                            item,

                            stock == null ? 0L : stock
                    );
                })

                .toList();
    }
}


package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.dto.AddToCartRequest;
import com.handmadeheavens.stylemate.dto.UpdateCartRequest;
import com.handmadeheavens.stylemate.dto.CartItemResponse;
import com.handmadeheavens.stylemate.dto.CartResponse;

import com.handmadeheavens.stylemate.entity.Cart;
import com.handmadeheavens.stylemate.entity.CartItem;
import com.handmadeheavens.stylemate.entity.User;
import com.handmadeheavens.stylemate.entity.ProductVariant;
import com.handmadeheavens.stylemate.entity.Inventory;

import com.handmadeheavens.stylemate.repository.CartRepository;
import com.handmadeheavens.stylemate.repository.CartItemRepository;
import com.handmadeheavens.stylemate.repository.UserRepository;
import com.handmadeheavens.stylemate.repository.ProductVariantRepository;
import com.handmadeheavens.stylemate.repository.InventoryRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import java.util.List;

@Service
public class CartService {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final UserRepository userRepository;
    private final ProductVariantRepository variantRepository;
    private final InventoryRepository inventoryRepository;
    private final EntityManager entityManager;

    private static final int MAX_QUANTITY = 100;

    public CartService(
            CartRepository cartRepository,
            CartItemRepository cartItemRepository,
            UserRepository userRepository,
            ProductVariantRepository variantRepository,
            InventoryRepository inventoryRepository,
            EntityManager entityManager
    ) {

        this.cartRepository = cartRepository;
        this.cartItemRepository = cartItemRepository;
        this.userRepository = userRepository;
        this.variantRepository = variantRepository;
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
    // GET OR CREATE CUSTOMER CART
    // =========================================

    private Cart getOrCreateCart(User user) {

        // Serialize cart creation and modification

        entityManager.lock(
                user,
                LockModeType.PESSIMISTIC_WRITE
        );

        entityManager.refresh(user);

        if (!user.isAccountActive()) {

            throw new ResponseStatusException(
                HttpStatus.UNAUTHORIZED,
                "Account is unavailable"
            );
        }

        return cartRepository
                .findByUserIdForUpdate(
                    user.getUserId()
                )
                .orElseGet(() -> {

                    Cart cart = new Cart();

                    cart.setUser(user);

                    return cartRepository
                            .saveAndFlush(cart);
                });
    }

    // =========================================
    // GET CUSTOMER CART
    // =========================================

    @Transactional(readOnly = true)
    public CartResponse getCart(String email) {

        User user = getActiveUser(email);

        return cartRepository
                .findByUser_UserId(user.getUserId())
                .map(this::buildCartResponse)
                .orElseGet(() ->
                    CartResponse.emptyCart(null)
                );
    }

    // =========================================
    // ADD PRODUCT TO CART
    // =========================================

    @Transactional
    public CartResponse addToCart(
            String email,
            AddToCartRequest request
    ) {

        User user = getActiveUser(email);

        Cart cart = getOrCreateCart(user);

        ProductVariant variant =
                getActiveVariant(request.variantId());

        CartItem item = cartItemRepository

                .findByCart_CartIdAndVariant_VariantId(
                    cart.getCartId(),
                    variant.getVariantId()
                )

                .orElseGet(() -> {

                    CartItem newItem = new CartItem();

                    newItem.setCart(cart);
                    newItem.setVariant(variant);

                    return newItem;
                });

        int currentQuantity =
                item.getCartItemId() == null
                    ? 0
                    : item.getQuantity();

        int requestedQuantity =
                request.quantity();

        validateQuantity(requestedQuantity);

        int newQuantity =
                currentQuantity + requestedQuantity;

        validateStock(variant, newQuantity);

        item.setQuantity(newQuantity);

        cartItemRepository.saveAndFlush(item);

        return buildCartResponse(cart);
    }

    // =========================================
    // UPDATE CART ITEM QUANTITY
    // =========================================

    @Transactional
    public CartResponse updateCartItem(
            String email,
            Long cartItemId,
            UpdateCartRequest request
    ) {

        User user = getActiveUser(email);

        Cart cart = getOrCreateCart(user);

        CartItem item = findCartItem(
                cart,
                cartItemId
        );

        ProductVariant variant =
                getActiveVariant(
                    item.getVariant().getVariantId()
                );

        validateStock(
                variant,
                request.quantity()
        );

        item.setQuantity(
                request.quantity()
        );

        cartItemRepository.saveAndFlush(item);

        return buildCartResponse(cart);
    }

    // =========================================
    // REMOVE CART ITEM
    // =========================================

    @Transactional
    public CartResponse removeCartItem(
            String email,
            Long cartItemId
    ) {

        User user = getActiveUser(email);

        Cart cart = getOrCreateCart(user);

        CartItem item = findCartItem(
                cart,
                cartItemId
        );

        cartItemRepository.delete(item);

        cartItemRepository.flush();

        return buildCartResponse(cart);
    }

    // =========================================
    // CLEAR CUSTOMER CART
    // =========================================

    @Transactional
    public CartResponse clearCart(String email) {

        User user = getActiveUser(email);

        Cart cart = getOrCreateCart(user);

        cartItemRepository.deleteByCart_CartId(
                cart.getCartId()
        );

        cartItemRepository.flush();

        return CartResponse.emptyCart(
                cart.getCartId()
        );
    }

    // =========================================
    // FIND CART ITEM WITH OWNERSHIP CHECK
    // =========================================

    private CartItem findCartItem(
            Cart cart,
            Long cartItemId
    ) {

        return cartItemRepository

                .findByCartItemIdAndCart_CartId(
                    cartItemId,
                    cart.getCartId()
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Cart item not found"
                    )
                );
    }

    // =========================================
    // FIND ACTIVE PRODUCT VARIANT
    // =========================================

    private ProductVariant getActiveVariant(
            Long variantId
    ) {

        return variantRepository

                .findById(variantId)

                .filter(variant ->

                    Boolean.TRUE.equals(
                        variant.getIsActive()
                    )

                    && Boolean.TRUE.equals(
                        variant.getProduct().getIsActive()
                    )

                    && Boolean.TRUE.equals(
                        variant.getProduct()
                            .getCategory().getIsActive()
                    )
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Product variant is unavailable"
                    )
                );
    }

    // =========================================
    // VALIDATE QUANTITY
    // =========================================

    private void validateQuantity(int quantity) {

        if (quantity <= 0 || quantity > MAX_QUANTITY) {

            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Quantity must be between 1 and 100"
            );
        }
    }

    // =========================================
    // VALIDATE INVENTORY
    // =========================================

    private void validateStock(
            ProductVariant variant,
            int quantity
    ) {

        validateQuantity(quantity);

        Inventory inventory = inventoryRepository

                .findByVariant_VariantId(
                    variant.getVariantId()
                )

                .orElseThrow(() ->
                    new ResponseStatusException(
                        HttpStatus.CONFLICT,
                        "Product is out of stock"
                    )
                );

        int available =
                inventory.getAvailableQuantity();

        if (quantity > available) {

            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Only " + available
                        + " units are currently available"
            );
        }
    }

    // =========================================
    // BUILD COMPLETE CART RESPONSE
    // =========================================

    private CartResponse buildCartResponse(
            Cart cart
    ) {

        List<CartItemResponse> items =
                cartItemRepository

                    .findByCart_CartIdOrderByCartItemIdAsc(
                        cart.getCartId()
                    )

                    .stream()

                    .map(item -> {

                        Inventory inventory =
                            inventoryRepository

                                .findByVariant_VariantId(
                                    item.getVariant()
                                        .getVariantId()
                                )

                                .orElse(null);

                        return CartItemResponse
                                .fromEntity(
                                    item,
                                    inventory
                                );
                    })

                    .toList();

        return CartResponse.fromItems(
                cart.getCartId(),
                items
        );
    }
}

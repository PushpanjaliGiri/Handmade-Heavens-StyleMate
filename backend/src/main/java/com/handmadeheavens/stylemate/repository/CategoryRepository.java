
package com.handmadeheavens.stylemate.repository;

import com.handmadeheavens.stylemate.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoryRepository
        extends JpaRepository<Category, Long> {

    // Find category using slug
    Optional<Category> findBySlug(String slug);

    // Retrieve all active categories
    List<Category> findByIsActiveTrueOrderByDisplayOrderAsc();

    // Retrieve all categories in display order
    List<Category> findAllByOrderByDisplayOrderAsc();

    // Check whether category slug exists
    boolean existsBySlug(String slug);

    // Search categories by name
    List<Category> findByCategoryNameContainingIgnoreCase(
            String categoryName
    );

    // Count active categories
    long countByIsActiveTrue();
}

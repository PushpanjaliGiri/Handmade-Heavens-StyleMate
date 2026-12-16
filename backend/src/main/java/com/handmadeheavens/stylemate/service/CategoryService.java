
package com.handmadeheavens.stylemate.service;

import com.handmadeheavens.stylemate.entity.Category;
import com.handmadeheavens.stylemate.repository.CategoryRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class CategoryService {

    private final CategoryRepository categoryRepository;

    // Constructor Injection

    public CategoryService(
            CategoryRepository categoryRepository
    ) {
        this.categoryRepository = categoryRepository;
    }

    // Get all active categories for customer website

    public List<Category> getActiveCategories() {

        return categoryRepository
                .findByIsActiveTrueOrderByDisplayOrderAsc();
    }

    // Get all categories for admin dashboard

    public List<Category> getAllCategories() {

        return categoryRepository
                .findAllByOrderByDisplayOrderAsc();
    }

    // Get category by ID

    public Category getCategoryById(Long categoryId) {

        return categoryRepository
                .findById(categoryId)
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Category not found"
                        )
                );
    }

    // Get active category by slug

    public Category getCategoryBySlug(String slug) {

        return categoryRepository
                .findBySlug(slug)
                .filter(category ->
                        Boolean.TRUE.equals(
                                category.getIsActive()
                        )
                )
                .orElseThrow(() ->
                        new ResponseStatusException(
                                HttpStatus.NOT_FOUND,
                                "Category not found"
                        )
                );
    }

    // Search active categories

    public List<Category> searchCategories(String keyword) {

        if (keyword == null || keyword.isBlank()) {

            return getActiveCategories();
        }

        return categoryRepository
                .findByCategoryNameContainingIgnoreCase(
                        keyword.trim()
                )
                .stream()
                .filter(category ->
                        Boolean.TRUE.equals(
                                category.getIsActive()
                        )
                )
                .toList();
    }

    // Count all categories

    public long countAllCategories() {

        return categoryRepository.count();
    }

    // Count active categories

    public long countActiveCategories() {

        return categoryRepository.countByIsActiveTrue();
    }
}

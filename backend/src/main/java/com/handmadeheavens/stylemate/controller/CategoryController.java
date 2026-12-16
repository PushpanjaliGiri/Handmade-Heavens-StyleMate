
package com.handmadeheavens.stylemate.controller;

import com.handmadeheavens.stylemate.entity.Category;
import com.handmadeheavens.stylemate.service.CategoryService;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/categories")
public class CategoryController {

    private final CategoryService categoryService;

    // Constructor Injection

    public CategoryController(
            CategoryService categoryService
    ) {
        this.categoryService = categoryService;
    }

    // Get all active categories

    @GetMapping
    public ResponseEntity<List<Category>> getCategories() {

        return ResponseEntity.ok(
                categoryService.getActiveCategories()
        );
    }

    // Get category by slug

    @GetMapping("/{slug}")
    public ResponseEntity<Category> getCategoryBySlug(
            @PathVariable("slug") String slug
    ) {

        return ResponseEntity.ok(
                categoryService.getCategoryBySlug(slug)
        );
    }

    // Search categories

    @GetMapping("/search")
    public ResponseEntity<List<Category>> searchCategories(
            @RequestParam(
                    name = "keyword",
                    defaultValue = ""
            ) String keyword
    ) {

        return ResponseEntity.ok(
                categoryService.searchCategories(keyword)
        );
    }

    // Count active categories

    @GetMapping("/count")
    public ResponseEntity<Map<String, Object>> countCategories() {

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "totalCategories",
                        categoryService.countActiveCategories()
                )
        );
    }
}

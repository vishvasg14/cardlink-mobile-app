package com.cardlink.controller;

import com.cardlink.entity.Category;
import com.cardlink.service.CategoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/categories")
@RequiredArgsConstructor
public class CategoryController {

    private final CategoryService categoryService;

    @GetMapping
    public ResponseEntity<List<Category>> getAll() {
        return ResponseEntity.ok(categoryService.getAll());
    }

    @PostMapping
    public ResponseEntity<Category> create(
            @RequestParam String name,
            @RequestParam String icon,
            @RequestParam String color) {
        return ResponseEntity.ok(categoryService.create(name, icon, color));
    }
}

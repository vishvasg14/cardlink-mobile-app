package com.cardlink.service;

import com.cardlink.entity.Category;
import com.cardlink.repository.CategoryRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CategoryService {

    private final CategoryRepository categoryRepository;

    public List<Category> getAll() {
        return categoryRepository.findAll();
    }

    public Category create(String name, String icon, String color) {
        Category category = Category.builder()
                .name(name)
                .icon(icon)
                .color(color)
                .cardCount(0)
                .build();
        return categoryRepository.save(category);
    }
}

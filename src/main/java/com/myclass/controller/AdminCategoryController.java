package com.myclass.controller;

import com.myclass.entity.Category;
import com.myclass.service.CategoryService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {

    @Autowired
    private CategoryService categoryService;

    private static final int PAGE_SIZE = 5;

    @GetMapping
    public String list(@RequestParam(defaultValue = "0") int page,
                       @RequestParam(defaultValue = "") String keyword,
                       Model model) {
        int safePage = Math.max(0, page);
        Page<Category> categoryPage;
        if (keyword != null && !keyword.trim().isEmpty()) {
            categoryPage = categoryService.searchByKeyword(keyword.trim(),
                    PageRequest.of(safePage, PAGE_SIZE, Sort.by("id").descending()));
        } else {
            categoryPage = categoryService.findAll(
                    PageRequest.of(safePage, PAGE_SIZE, Sort.by("id").descending()));
        }
        model.addAttribute("categories", categoryPage);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", safePage);
        return "admin/category-list";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        model.addAttribute("category", new Category());
        return "admin/category-form";
    }

    @PostMapping("/create")
    public String create(@Valid @ModelAttribute("category") Category category,
                         BindingResult result,
                         RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "admin/category-form";
        }
        categoryService.save(category);
        redirectAttributes.addFlashAttribute("success", "Category created successfully!");
        return "redirect:/admin/categories";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        Optional<Category> category = categoryService.findById(id);
        if (category.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Category not found!");
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", category.get());
        return "admin/category-form";
    }

    @PostMapping("/edit/{id}")
    public String update(@PathVariable Long id,
                         @Valid @ModelAttribute("category") Category category,
                         BindingResult result,
                         RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "admin/category-form";
        }
        category.setId(id);
        categoryService.save(category);
        redirectAttributes.addFlashAttribute("success", "Category updated successfully!");
        return "redirect:/admin/categories";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        categoryService.deleteById(id);
        redirectAttributes.addFlashAttribute("success", "Category deleted successfully!");
        return "redirect:/admin/categories";
    }
}

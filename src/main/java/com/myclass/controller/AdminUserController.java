package com.myclass.controller;

import com.myclass.entity.User;
import com.myclass.service.UserService;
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
@RequestMapping("/admin/users")
public class AdminUserController {

    @Autowired
    private UserService userService;

    private static final int PAGE_SIZE = 5;

    @GetMapping
    public String list(@RequestParam(defaultValue = "0") int page,
                       @RequestParam(defaultValue = "") String keyword,
                       Model model) {
        int safePage = Math.max(0, page);
        Page<User> userPage;
        if (keyword != null && !keyword.trim().isEmpty()) {
            userPage = userService.searchByKeyword(keyword.trim(),
                    PageRequest.of(safePage, PAGE_SIZE, Sort.by("id").descending()));
        } else {
            userPage = userService.findAll(
                    PageRequest.of(safePage, PAGE_SIZE, Sort.by("id").descending()));
        }
        model.addAttribute("users", userPage);
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", safePage);
        return "admin/user-list";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        model.addAttribute("user", new User());
        return "admin/user-form";
    }

    @PostMapping("/create")
    public String create(@Valid @ModelAttribute("user") User user,
                         BindingResult result,
                         RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            return "admin/user-form";
        }
        if (userService.existsByUsername(user.getUsername())) {
            result.rejectValue("username", "error.user", "Username already exists!");
            return "admin/user-form";
        }
        if (userService.existsByEmail(user.getEmail())) {
            result.rejectValue("email", "error.user", "Email already exists!");
            return "admin/user-form";
        }
        user.setPassword(userService.hashPassword(user.getPassword()));
        userService.save(user);
        redirectAttributes.addFlashAttribute("success", "User created successfully!");
        return "redirect:/admin/users";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        Optional<User> user = userService.findById(id);
        if (user.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "User not found!");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", user.get());
        return "admin/user-form";
    }

    @PostMapping("/edit/{id}")
    public String update(@PathVariable Long id,
                         @ModelAttribute("user") User user,
                         BindingResult result,
                         RedirectAttributes redirectAttributes) {
        Optional<User> existingOpt = userService.findById(id);
        if (existingOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "User not found!");
            return "redirect:/admin/users";
        }
        User existing = existingOpt.get();
        if (user.getFullname() == null || user.getFullname().trim().isEmpty()) {
            result.rejectValue("fullname", "error.user", "Full name is required");
        }
        if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            result.rejectValue("email", "error.user", "Email is required");
        } else if (!user.getEmail().equalsIgnoreCase(existing.getEmail())
                && userService.existsByEmail(user.getEmail())) {
            result.rejectValue("email", "error.user", "Email already exists!");
        }
        if (result.hasErrors()) {
            user.setId(id);
            user.setUsername(existing.getUsername());
            return "admin/user-form";
        }

        existing.setFullname(user.getFullname());
        existing.setEmail(user.getEmail());
        existing.setPhone(user.getPhone());
        existing.setRole(user.getRole());
        existing.setActive(user.isActive());

        // If password field is not empty, update password with hash
        if (user.getPassword() != null && !user.getPassword().trim().isEmpty()) {
            existing.setPassword(userService.hashPassword(user.getPassword()));
        }
        // If password is empty, keep the old password (do nothing)

        userService.save(existing);
        redirectAttributes.addFlashAttribute("success", "User updated successfully!");
        return "redirect:/admin/users";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        userService.deleteById(id);
        redirectAttributes.addFlashAttribute("success", "User deleted successfully!");
        return "redirect:/admin/users";
    }
}

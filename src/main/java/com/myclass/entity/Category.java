package com.myclass.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "Category")
public class Category {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Category name is required")
    @Size(max = 100, message = "Category name must not exceed 100 characters")
    @Column(name = "category_name", nullable = false, length = 100)
    private String categoryName;

    @Column(length = 50)
    private String code;

    @Column(length = 255)
    private String images;

    @Column(nullable = false)
    private boolean status = true;

    public Category() {}

    public Category(String categoryName, String code, String images, boolean status) {
        this.categoryName = categoryName;
        this.code = code;
        this.images = images;
        this.status = status;
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }

    public String getImages() { return images; }
    public void setImages(String images) { this.images = images; }

    public boolean isStatus() { return status; }
    public void setStatus(boolean status) { this.status = status; }
}

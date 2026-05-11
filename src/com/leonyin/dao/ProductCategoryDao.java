package com.leonyin.dao;

import com.leonyin.entity.ProductCategory;
import java.util.List;

public interface ProductCategoryDao {
    ProductCategory findById(String id);
    List<ProductCategory> findAll();
    void insert(ProductCategory category);
    void update(ProductCategory category);
    void delete(String id);
}

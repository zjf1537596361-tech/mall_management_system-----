package com.leonyin.dao;

import com.leonyin.entity.DTO.PageInfo;
import com.leonyin.entity.Product;
import java.util.List;

public interface ProductDao {
    Product findById(String id);
    List<Product> findAll();
    int insert(Product product);
    int update(Product product);
    int delete(String id);

    int countProductsBySalesAndStatus(int i);

    List<Product> getProductsBySales(int limit);

    boolean isProductBelongsToSales(String productId, String salesId);

    boolean changeProductStatus(String productId, int status);

    PageInfo<Product> getProducts(int page, int pageSize, String keyword, String categoryId, Integer status);

    String getMaxProductIdByPrefix(String prefix);
}
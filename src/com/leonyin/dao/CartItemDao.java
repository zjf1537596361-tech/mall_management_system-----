package com.leonyin.dao;

import com.leonyin.entity.CartItem;
import java.util.List;

public interface CartItemDao {
    CartItem findById(String id);
    List<CartItem> findByUserId(String userId);
    void insert(CartItem cartItem);
    void update(CartItem cartItem);
    void delete(String id);

    int findCountById(String id);

    CartItem findByUserProduct(String userId, String productId);
}
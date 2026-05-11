package com.leonyin.dao;

import com.leonyin.entity.OrderItem;
import java.util.List;

public interface OrderItemDao {
    OrderItem findById(String id);
    List<OrderItem> findByOrderId(String orderId);
    void insert(OrderItem item);
    void update(OrderItem item);
    void delete(String id);
}
package com.leonyin.dao;

import com.leonyin.entity.DTO.OrderItemWithProduct;
import com.leonyin.entity.DTO.PageInfo;
import com.leonyin.entity.Order;
import java.util.List;

public interface OrderDao {
    Order findById(String id);
    List<Order> findByUserId(String userId);
    void insert(Order order);
    void update(Order order);
    void delete(String id);

    int countByUserId(String id);

    List<Order> findByUserId(String id, int i, int pageSize);

    int countPendingOrdersBySales();

    double getMonthlySalesBySales(String currentMonth);

    List<Order> getRecentOrdersBySales(int i);

    int countNewOrdersSince(long timestamp);

    boolean isOrderBelongsToSales(String orderId);

    boolean shipOrder(String orderId);

    List<OrderItemWithProduct> getOrderItemsWithProduct(String orderId);

    int countAllOrders();

    int countOrdersByStatus(int status);

    double getTodaySales();

    PageInfo<Order> findOrdersByCondition(String keyword, Integer status, int pageNum, int pageSize);

    boolean cancelOrder(String orderId);
}
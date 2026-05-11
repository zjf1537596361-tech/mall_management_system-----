package com.leonyin.controller.user;

import com.leonyin.dao.CartItemDao;
import com.leonyin.dao.OrderDao;
import com.leonyin.dao.OrderItemDao;
import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.CartItemDaoImpl;
import com.leonyin.dao.impl.OrderDaoImpl;
import com.leonyin.dao.impl.OrderItemDaoImpl;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.*;
import com.leonyin.util.JsonUtil;
import com.leonyin.util.UIDUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 订单控制器
 * 处理订单相关的操作，包括创建订单、完成支付等
 */
@WebServlet("/user/order")
public class OrderServlet extends HttpServlet {
    private final OrderDao orderDao = new OrderDaoImpl();
    private final OrderItemDao orderItemDao = new OrderItemDaoImpl();
    private final CartItemDao cartItemDao = new CartItemDaoImpl();
    private final ProductDao productDao = new ProductDaoImpl();

    /**
     * 处理POST请求，执行订单相关操作
     * @param req HTTP请求对象
     * @param resp HTTP响应对象
     */
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        
        String type = req.getParameter("type");
        Map<String, Object> result = new HashMap<>();
        
        try {
            User user = (User) req.getSession().getAttribute("user");
            // 验证用户是否登录
            if (user == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                JsonUtil.writeJson(resp, result);
                return;
            }
            
            // 创建新订单
            if ("create".equals(type)) {
                createOrder(user.getId(), result);
                req.getSession().setAttribute("cartNumber",0);
            // 完成支付或取消支付
            } else if ("complete".equals(type)) {
                String orderId = req.getParameter("orderId");
                boolean isPaid = "true".equals(req.getParameter("isPaid"));
                completeOrder(orderId, isPaid, user.getId(), result);
            } else {
                result.put("success", false);
                result.put("message", "无效的操作类型");
            }
        } catch (Exception e) {
            e.printStackTrace();
            result.put("success", false);
            result.put("message", "系统错误: " + e.getMessage());
        }
        
        JsonUtil.writeJson(resp, result);
    }

    /**
     * 创建新订单
     * 流程：从购物车获取商品 -> 计算总金额 -> 创建订单记录 -> 创建订单项 -> 清空购物车
     * @param userId 用户ID
     * @param result 返回结果Map
     */
    private void createOrder(String userId, Map<String, Object> result) {
        // 1. 获取用户购物车项
        List<CartItem> cartItems = cartItemDao.findByUserId(userId);
        if (cartItems == null || cartItems.isEmpty()) {
            result.put("success", false);
            result.put("message", "购物车为空，无法创建订单");
            return;
        }

        // 2. 计算总金额
        double totalAmount = 0;
        for (CartItem item : cartItems) {
            Product product = productDao.findById(item.getProductId());
            if (product != null) {
                totalAmount += product.getPrice() * item.getQuantity();
            }
        }

        // 3. 创建订单记录
        Order order = new Order();
        String orderId = UIDUtil.generateUUID();
        order.setId(orderId);
        order.setUserId(userId);
        order.setStatus(0); // 0:未支付
        order.setTotalAmount(totalAmount);
        order.setCreateTime(System.currentTimeMillis());
        order.setPayTime(0);
        orderDao.insert(order);

        // 4. 创建订单项记录
        for (CartItem item : cartItems) {
            Product product = productDao.findById(item.getProductId());
            if (product != null) {
                OrderItem orderItem = new OrderItem();
                orderItem.setId(UIDUtil.generateUUID());
                orderItem.setOrderId(orderId);
                orderItem.setProductId(product.getId());
                orderItem.setQuantity(item.getQuantity());
                orderItem.setUnitPrice(product.getPrice());
                orderItemDao.insert(orderItem);
            }
        }

        // 5. 清空购物车
        for (CartItem item : cartItems) {
            cartItemDao.delete(item.getId());
        }

        // 6. 返回成功结果
        result.put("success", true);
        result.put("message", "订单创建成功");
        result.put("orderId", orderId);
    }

    /**
     * 完成订单支付或取消支付
     * @param orderId 订单ID
     * @param isPaid 是否支付成功
     * @param userId 用户ID（用于验证订单归属）
     * @param result 返回结果Map
     */
    private void completeOrder(String orderId, boolean isPaid, String userId, Map<String, Object> result) {
        // 1. 获取订单信息
        Order order = orderDao.findById(orderId);
        if (order == null) {
            result.put("success", false);
            result.put("message", "订单不存在");
            return;
        }

        // 2. 验证订单是否属于当前用户
        if (!order.getUserId().equals(userId)) {
            result.put("success", false);
            result.put("message", "无权操作此订单");
            return;
        }

        // 3. 更新订单状态
        order.setStatus(isPaid ? 1 : 0); // 1:已支付, 0:未支付
        if (isPaid) {
            order.setPayTime(System.currentTimeMillis());
        }
        orderDao.update(order);

        // 4. 支付成功，扣减库存
        if (isPaid) {
            List<OrderItem> orderItems = orderItemDao.findByOrderId(orderId);
            for (OrderItem item : orderItems) {
                Product product = productDao.findById(item.getProductId());
                if (product != null) {
                    int newStock = product.getStock() - item.getQuantity();
                    if (newStock < 0) {
                        newStock = 0;
                    }
                    product.setStock(newStock);
                    product.setUpdateTime(System.currentTimeMillis());
                    productDao.update(product);
                }
            }
        }

        // 5. 返回结果
        result.put("success", true);
        result.put("message", isPaid ? "支付成功" : "已取消支付");
    }
}

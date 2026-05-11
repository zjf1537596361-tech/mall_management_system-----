package com.leonyin.controller.user;

import com.leonyin.dao.OrderDao;
import com.leonyin.dao.OrderItemDao;
import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.OrderDaoImpl;
import com.leonyin.dao.impl.OrderItemDaoImpl;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.*;
import com.leonyin.util.JsonUtil;
import com.leonyin.util.PageUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/user/orderList")
public class OrderListServlet extends HttpServlet {
    private final OrderDao orderDao = new OrderDaoImpl();
    private final OrderItemDao orderItemDao = new OrderItemDaoImpl();
    private final ProductDao productDao = new ProductDaoImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");
        
        try {
            User user = (User) req.getSession().getAttribute("user");
            if (user == null) {
                resp.sendRedirect("login.jsp");
                return;
            }
            
            // 获取当前页码，默认为1
            int page = 1;
            try {
                page = Integer.parseInt(req.getParameter("page"));
            } catch (NumberFormatException e) {
                // 使用默认值
            }
            
            // 每页显示10条记录
            int pageSize = 10;
            
            // 获取用户订单总数
            int totalCount = orderDao.countByUserId(user.getId());
            
            // 计算总页数
            int totalPage = PageUtil.calculateTotalPage(totalCount, pageSize);
            
            // 获取当前页订单列表
            List<Order> orders = orderDao.findByUserId(user.getId(), (page - 1) * pageSize, pageSize);
            
            // 准备订单详情数据
            List<Map<String, Object>> orderList = new ArrayList<>();
            for (Order order : orders) {
                Map<String, Object> orderMap = new HashMap<>();
                orderMap.put("order", order);
                
                // 获取订单项
                List<OrderItem> items = orderItemDao.findByOrderId(order.getId());
                List<Map<String, Object>> itemList = new ArrayList<>();
                for (OrderItem item : items) {
                    Map<String, Object> itemMap = new HashMap<>();
                    itemMap.put("item", item);
                    
                    // 获取商品信息
                    Product product = productDao.findById(item.getProductId());
                    itemMap.put("product", product);
                    
                    itemList.add(itemMap);
                }
                orderMap.put("items", itemList);
                
                orderList.add(orderMap);
            }
            
            // 设置请求属性
            req.setAttribute("orderList", orderList);
            req.setAttribute("page", page);
            req.setAttribute("totalPage", totalPage);
            req.setAttribute("totalCount", totalCount);
            
            // 转发到订单列表页面
            req.getRequestDispatcher("orderList.jsp").forward(req, resp);
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "系统错误");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json;charset=UTF-8");
        
        String type = req.getParameter("type");
        String orderId = req.getParameter("orderId");
        Map<String, Object> result = new HashMap<>();
        
        try {
            User user = (User) req.getSession().getAttribute("user");
            if (user == null) {
                result.put("success", false);
                result.put("message", "用户未登录");
                JsonUtil.writeJson(resp, result);
                return;
            }
            
            Order order = orderDao.findById(orderId);
            if (order == null || !order.getUserId().equals(user.getId())) {
                result.put("success", false);
                result.put("message", "订单不存在或无权操作");
                JsonUtil.writeJson(resp, result);
                return;
            }
            
            if ("pay".equals(type)) {
                // 支付订单
                if (order.getStatus() != 0) {
                    result.put("success", false);
                    result.put("message", "订单状态不支持支付");
                } else {
                    order.setStatus(1); // 已支付
                    order.setPayTime(System.currentTimeMillis());
                    orderDao.update(order);
                    result.put("success", true);
                    result.put("message", "支付成功");
                }
            } else if ("cancel".equals(type)) {
                // 取消订单
                if (order.getStatus() != 1) {
                    result.put("success", false);
                    result.put("message", "订单状态不支持取消");
                } else {
                    order.setStatus(4); // 已取消
                    orderDao.update(order);
                    result.put("success", true);
                    result.put("message", "取消成功");
                }
            } else if ("confirm".equals(type)) {
                // 确认收货
                if (order.getStatus() != 2) {
                    result.put("success", false);
                    result.put("message", "订单状态不支持确认收货");
                } else {
                    order.setStatus(3); // 已完成
                    orderDao.update(order);
                    result.put("success", true);
                    result.put("message", "确认收货成功");
                }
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
}

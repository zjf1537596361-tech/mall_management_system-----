package com.leonyin.controller.admin;

import com.leonyin.dao.OrderDao;
import com.leonyin.dao.impl.OrderDaoImpl;
import com.leonyin.entity.DTO.OrderItemWithProduct;
import com.leonyin.entity.DTO.PageInfo;
import com.leonyin.entity.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/orderManage")
public class OrderManageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final OrderDao orderDao = new OrderDaoImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 获取查询参数
        String keyword = request.getParameter("keyword");
        String statusParam = request.getParameter("status");
        Integer status = (statusParam != null && !statusParam.isEmpty()) ? Integer.parseInt(statusParam) : null;
        
        // 分页参数
        int pageNum = 1;
        int pageSize = 10;
        try {
            pageNum = Integer.parseInt(request.getParameter("page"));
        } catch (NumberFormatException e) {
            // 使用默认值
        }
        
        // 获取订单统计数据
        int totalOrders = orderDao.countAllOrders();
        int pendingPaymentOrders = orderDao.countOrdersByStatus(0);
        int pendingShipmentOrders = orderDao.countOrdersByStatus(1);
        double todaySales = orderDao.getTodaySales();
        
        // 获取订单列表
        PageInfo<Order> pageInfo = orderDao.findOrdersByCondition(keyword, status, pageNum, pageSize);
        
        // 获取订单详情
        Map<String, List<OrderItemWithProduct>> orderDetails = new HashMap<>();
        for (Order order : pageInfo.getList()) {
            orderDetails.put(order.getId(), orderDao.getOrderItemsWithProduct(order.getId()));
        }
        
        // 设置请求属性
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("pendingPaymentOrders", pendingPaymentOrders);
        request.setAttribute("pendingShipmentOrders", pendingShipmentOrders);
        request.setAttribute("todaySales", todaySales);
        request.setAttribute("pageInfo", pageInfo);
        request.setAttribute("orderDetails", orderDetails);
        
        // 转发到JSP页面
        request.getRequestDispatcher("orderManagement.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String orderId = request.getParameter("id");
        
        if ("ship".equals(action)) {
            // 处理发货操作
            boolean success = orderDao.shipOrder(orderId);
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":" + success + "}");
        } else if ("cancel".equals(action)) {
            // 处理取消订单操作
            boolean success = orderDao.cancelOrder(orderId);
            response.setContentType("application/json");
            response.getWriter().write("{\"success\":" + success + "}");
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的操作");
        }
    }
}

package com.leonyin.controller.admin;

import com.leonyin.controller.user.HomeServlet;
import com.leonyin.dao.OrderDao;
import com.leonyin.dao.impl.OrderDaoImpl;
import com.leonyin.entity.DTO.OrderItemWithProduct;
import com.leonyin.entity.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/orderDetail")
public class OrderListServlet extends HomeServlet {
    public final OrderDao orderDao = new OrderDaoImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String orderId = request.getParameter("id");

        // 获取订单基本信息
        Order order = orderDao.findById(orderId);

        // 获取订单项（商品清单）
        List<OrderItemWithProduct> orderItems = orderDao.getOrderItemsWithProduct(orderId);

        // 设置属性
        request.setAttribute("order", order);
        request.setAttribute("orderItems", orderItems);

        // 转发到JSP页面
        request.getRequestDispatcher("OrderDetail.jsp").forward(request, response);
    }

}

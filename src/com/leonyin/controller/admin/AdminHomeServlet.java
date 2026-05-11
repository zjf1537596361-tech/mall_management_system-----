package com.leonyin.controller.admin;

import com.leonyin.dao.OrderDao;
import com.leonyin.dao.ProductDao;
import com.leonyin.dao.UserDao;
import com.leonyin.dao.impl.OrderDaoImpl;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.dao.impl.UserDaoImpl;
import com.leonyin.entity.Order;
import com.leonyin.entity.Product;
import com.leonyin.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/admin/home")
public class AdminHomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final OrderDao orderDAO = new OrderDaoImpl();
    private final ProductDao productDAO = new ProductDaoImpl();
    private final UserDao userDao = new UserDaoImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 获取当前登录的销售人员信息
        User sales = (User) request.getSession().getAttribute("user");
        if (sales == null) {
            response.sendRedirect("salesLogin");
            return;
        }
        
        // 获取销售人员相关数据
        String salesId = sales.getId();
        
        // 1. 获取待处理订单数量(状态为待发货)
        int pendingOrders = orderDAO.countPendingOrdersBySales();
        
        // 2. 获取商品统计
        int onSaleProducts = productDAO.countProductsBySalesAndStatus(1); // 上架商品
        int offSaleProducts = productDAO.countProductsBySalesAndStatus(0); // 下架商品
        
        // 3. 获取本月销售额
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM");
        String currentMonth = sdf.format(new Date());
        double totalSales = orderDAO.getMonthlySalesBySales(currentMonth);
        
        // 4. 获取最近5个订单
        List<Order> recentOrders = orderDAO.getRecentOrdersBySales(5);
        
        // 5. 获取我的商品(最近5个)
        List<Product> myProducts = productDAO.getProductsBySales(5);
        
        // 设置请求属性
        request.setAttribute("pendingOrders", pendingOrders);
        request.setAttribute("onSaleProducts", onSaleProducts);
        request.setAttribute("offSaleProducts", offSaleProducts);
        request.setAttribute("totalSales", String.format("%.2f", totalSales));
        request.setAttribute("recentOrders", recentOrders);
        request.setAttribute("myProducts", myProducts);
        
        // 转发到JSP页面
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }
}

package com.leonyin.controller.user;

import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.Product;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/user/home")
public class HomeServlet extends HttpServlet {
    private final ProductDao productDao = new ProductDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取所有未删除的商品
        List<Product> products = productDao.findAll();

        // 只保留已上架的商品 (status = 1)
        products = products.stream()
                .filter(p -> p.getStatus() == 1)
                .collect(Collectors.toList());

        // 获取查询参数
        String categoryId = request.getParameter("category");
        String view = request.getParameter("view");
        String sort = request.getParameter("sort");
        int page = 1;
        try {
            page = Integer.parseInt(request.getParameter("page"));
        } catch (NumberFormatException e) {
            page = 1;
        }

        // 按分类筛选
        if (categoryId != null && !categoryId.isEmpty()) {
            products = products.stream()
                    .filter(p -> p.getCategoryId().equals(categoryId))
                    .collect(Collectors.toList());
        }

        // 排序
        if (sort != null) {
            switch (sort) {
                case "price_asc":
                    products.sort((p1, p2) -> Double.compare(p1.getPrice(), p2.getPrice()));
                    break;
                case "price_desc":
                    products.sort((p1, p2) -> Double.compare(p2.getPrice(), p1.getPrice()));
                    break;
                case "newest":
                    products.sort((p1, p2) -> Long.compare(p2.getCreateTime(), p1.getCreateTime()));
                    break;
                case "popular":
                    products.sort((p1, p2) -> Long.compare(p2.getCreateTime(), p1.getCreateTime()));
                    break;
            }
        }

        // 分页
        int pageSize = 8;
        int totalProducts = products.size();
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);

        // 确保当前页在有效范围内
        page = Math.max(1, Math.min(page, totalPages));

        int fromIndex = (page - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, totalProducts);
        List<Product> pagedProducts = products.subList(fromIndex, toIndex);

        // 设置请求属性
        request.setAttribute("products", pagedProducts);
        request.setAttribute("totalProducts", totalProducts);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);

        // 转发到JSP
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }
}
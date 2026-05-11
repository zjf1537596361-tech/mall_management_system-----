package com.leonyin.controller.user;

import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/user/productList")
public class ProductServlet extends HttpServlet {
    private final ProductDao productDao = new ProductDaoImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id == null || id.isEmpty()) {
            resp.sendRedirect("home");
            return;
        }
        
        Product product = productDao.findById(id);
        if (product == null || product.getIdDelete() == 1) {
            resp.sendRedirect("home");
            return;
        }
        
        req.setAttribute("product", product);
        req.getRequestDispatcher("productDetail.jsp").forward(req, resp);
    }
}

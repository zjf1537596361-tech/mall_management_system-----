package com.leonyin.controller.admin;

import com.leonyin.dao.ProductCategoryDao;
import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.ProductCategoryDaoImpl;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.DTO.PageInfo;
import com.leonyin.entity.Product;
import com.leonyin.entity.ProductCategory;
import com.leonyin.util.JsonUtil;
import com.leonyin.util.timeUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/product")
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ProductDao productDao = new ProductDaoImpl();
    private final ProductCategoryDao categoryDao = new ProductCategoryDaoImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.isEmpty()) {
            // 商品列表页
            listProducts(request, response);
        } else if (action.equals("getById")) {
            // 获取单个商品信息
            getProductById(request, response);
        } else if (action.equals("categories")) {
            // 获取所有分类
            getAllCategories(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        if (action == null || action.isEmpty()) {
            // 添加或更新商品
            saveProduct(request, response);
        } else if (action.equals("status")) {
            // 更新商品状态
            updateProductStatus(request, response);
        } else if (action.equals("delete")) {
            // 删除商品
            deleteProduct(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // 商品列表分页查询
    private void listProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // 获取分页参数
            int page = Integer.parseInt(request.getParameter("page") == null ? "1" : request.getParameter("page"));
            int pageSize = Integer.parseInt(request.getParameter("pageSize") == null ? "10" : request.getParameter("pageSize"));

            // 安全获取查询条件参数
            String keyword = request.getParameter("keyword");

            String categoryId = request.getParameter("categoryId");  // 可能为null
            if (categoryId != null && categoryId.trim().isEmpty()) {
                categoryId = null;
            }

            Integer status = null;
            String statusParam = request.getParameter("status");
            if (statusParam != null && !statusParam.trim().isEmpty()) {
                status = Integer.parseInt(statusParam);
            }

            // 查询商品列表
            PageInfo<Product> pageInfo = productDao.getProducts(page, pageSize, keyword, categoryId, status);

            // 查询所有分类（用于筛选）
            List<ProductCategory> categories = categoryDao.findAll();

            // 设置请求属性
            request.setAttribute("pageInfo", pageInfo);
            request.setAttribute("categories", categories);
            request.setAttribute("keyword", keyword);
            request.setAttribute("categoryId", categoryId);
            request.setAttribute("status", status);

            // 转发到JSP页面
            request.getRequestDispatcher("productManagement.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "获取商品列表失败");
        }
    }


    // 获取单个商品信息
    private void getProductById(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            String id = request.getParameter("id");
            Product product = productDao.findById(id);

            Map<String, Object> result = new HashMap<>();
            if (product != null) {
                result.put("success", true);
                result.put("data", product);
            } else {
                result.put("success", false);
                result.put("message", "商品不存在");
            }

            JsonUtil.writeJson(response, result);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "获取商品信息失败");
        }
    }

    // 获取所有分类
    private void getAllCategories(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            List<ProductCategory> categories = categoryDao.findAll();

            Map<String, Object> result = new HashMap<>();
            result.put("success", true);
            result.put("data", categories);

            JsonUtil.writeJson(response, result);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "获取分类列表失败");
        }
    }

    // 保存商品（新增或更新）
    private void saveProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            Map<String, Object> result = new HashMap<>();

            // 获取表单数据
            String idStr = request.getParameter("id");
            String name = request.getParameter("name");
            String categoryId = request.getParameter("categoryId");
            String price = request.getParameter("price");
            String stock = request.getParameter("stock");
            String status = request.getParameter("status");
            String description = request.getParameter("description");

            // 验证必填字段
            if (name == null || name.trim().isEmpty() ||
                    categoryId == null || categoryId.trim().isEmpty() ||
                    price == null || price.trim().isEmpty()) {
                result.put("success", false);
                result.put("message", "名称、分类和价格是必填项");
                JsonUtil.writeJson(response, result);
                return;
            }

            Product product = new Product();
            boolean isNew = false;
            if (idStr != null && !idStr.trim().isEmpty()) {
                product.setId(idStr);
            } else {
                isNew = true;
                product.setId(generateProductId(categoryId));
                product.setCreateTime(timeUtil.getCurrentTimeInMillis());
            }
            product.setName(name);
            product.setCategoryId(categoryId);
            product.setPrice(Double.parseDouble(price));
            product.setStock(stock == null || stock.trim().isEmpty() ? 0 : Integer.parseInt(stock));
            product.setStatus(Integer.parseInt(status));
            product.setDescription(description);
            product.setUpdateTime(timeUtil.getCurrentTimeInMillis());

            boolean success;
            if (isNew) {
                success = productDao.insert(product) > 0;
                result.put("newProductId", product.getId());
            } else {
                success = productDao.update(product) > 0;
            }

            result.put("success", success);
            result.put("message", success ? "保存成功" : "保存失败");

            JsonUtil.writeJson(response, result);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "保存商品失败");
        }
    }

    // 更新商品状态
    private void updateProductStatus(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            String id = request.getParameter("id");
            int status = Integer.parseInt(request.getParameter("status"));

            Product product = productDao.findById(id);
            product.setStatus(status);

            boolean success = productDao.update(product) > 0;

            Map<String, Object> result = new HashMap<>();
            result.put("success", success);
            result.put("message", success ? "状态更新成功" : "状态更新失败");

            JsonUtil.writeJson(response, result);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "更新商品状态失败");
        }
    }

    // 删除商品
    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            String id = request.getParameter("id");

            boolean success = productDao.delete(id) > 0;

            Map<String, Object> result = new HashMap<>();
            result.put("success", success);
            result.put("message", success ? "删除成功" : "删除失败");

            JsonUtil.writeJson(response, result);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "删除商品失败");
        }
    }

    private String generateProductId(String categoryId) {
        String categoryIndex = getCategoryIndex(categoryId);
        String prefix = "p" + categoryIndex;
        String maxId = productDao.getMaxProductIdByPrefix(prefix);
        int nextSeq = 1;
        if (maxId != null) {
            String numStr = maxId.substring(prefix.length());
            nextSeq = Integer.parseInt(numStr) + 1;
        }
        return prefix + String.format("%02d", nextSeq);
    }

    private String getCategoryIndex(String categoryId) {
        switch (categoryId) {
            case "C1": return "0";
            case "C2": return "1";
            case "C3": return "2";
            case "C4": return "3";
            default: return "0";
        }
    }
}

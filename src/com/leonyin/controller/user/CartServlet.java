package com.leonyin.controller.user;

import com.leonyin.dao.CartItemDao;
import com.leonyin.dao.ProductDao;
import com.leonyin.dao.impl.CartItemDaoImpl;
import com.leonyin.dao.impl.ProductDaoImpl;
import com.leonyin.entity.CartItem;
import com.leonyin.entity.Product;
import com.leonyin.entity.User;
import com.leonyin.util.JsonUtil;
import com.leonyin.util.UIDUtil;
import com.leonyin.util.timeUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 购物车控制器
 * 处理购物车的各种操作，包括查看购物车、添加商品、更新数量、删除商品等
 */
@WebServlet("/user/cart")
public class CartServlet extends HttpServlet {
    private final ProductDao productDao = new ProductDaoImpl();
    private final CartItemDao cartItemDao = new CartItemDaoImpl();

    /**
     * 处理GET请求，显示用户购物车页面
     * 支持分页显示购物车商品
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取当前登录用户
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        // 分页参数
        int page = 1;
        int pageSize = 5;
        try {
            page = Integer.parseInt(request.getParameter("page"));
        } catch (NumberFormatException e) {
            page = 1;
        }

        // 获取用户购物车项总数
        int totalItems = cartItemDao.findCountById(user.getId());
        int totalPages = (int) Math.ceil((double) totalItems / pageSize);

        // 获取当前页的购物车项
        List<CartItem> cartItems = getCartItemsByPage(user.getId(), page, pageSize);

        // 获取购物车项对应的商品信息
        List<Product> products = new ArrayList<>();
        for (CartItem item : cartItems) {
            Product product = productDao.findById(item.getProductId());
            if (product != null && product.getIdDelete() == 0 && product.getStatus() == 1) {
                products.add(product);
            }
        }

        // 计算总金额
        double totalAmount = calculateTotalAmount(cartItems, products);

        // 设置请求属性
        request.setAttribute("cartItems", cartItems);
        request.setAttribute("products", products);
        request.setAttribute("totalItems", totalItems);
        request.setAttribute("totalAmount", totalAmount);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);

        // 转发到购物车页面
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }

    /**
     * 处理POST请求，执行购物车相关操作
     * 支持：add（添加商品）、update（更新数量）、delete（删除商品）
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String contextPath = request.getContextPath();

        if (user==null){
            response.sendRedirect(contextPath+"/login.jsp");
        }else {

            String cartItemId = request.getParameter("cartItemId");
            String quantity = request.getParameter("quantity");

            Map<String, Object> result = new HashMap<>();
            response.setContentType("application/json;charset=UTF-8");

            // 添加商品到购物车
            if (type.equals("add")) {
                String id = request.getParameter("id");
                // 检查该商品是否已在购物车中
                CartItem cartItemAdd = cartItemDao.findByUserProduct(user.getId(),id);
                if (cartItemAdd!=null){
                    // 已存在则数量+1
                    cartItemAdd.setQuantity(cartItemAdd.getQuantity()+1);
                    cartItemDao.update(cartItemAdd);
                }else {
                    // 不存在则创建新的购物车项
                    CartItem newItem = new CartItem();
                    newItem.setId(UIDUtil.generateUUID());
                    newItem.setUserId(user.getId());
                    newItem.setQuantity(1);
                    newItem.setProductId(id);
                    newItem.setAddTime(timeUtil.getCurrentTimeInMillis());
                    newItem.setIdDelete(0);

                    cartItemDao.insert(newItem);

                    // 更新会话中的购物车数量
                    session.setAttribute("cartNumber",(int)session.getAttribute("cartNumber")+1);
                }

                response.sendRedirect(request.getContextPath() + "/user/home");
            }else {
                // 更新数量或删除商品
                try {
                    // 验证用户登录状态
                    if (user == null) {
                        result.put("success", false);
                        result.put("message", "用户未登录");
                        response.getWriter().write(JsonUtil.toJson(result));
                        return;
                    }

                    // 验证购物车项存在且属于当前用户
                    CartItem cartItem = cartItemDao.findById(cartItemId);
                    if (cartItem == null || !cartItem.getUserId().equals(user.getId())) {
                        result.put("success", false);
                        result.put("message", "购物车项不存在");
                        response.getWriter().write(JsonUtil.toJson(result));
                        return;
                    }

                    // 更新商品数量
                    if ("update".equals(type)) {
                        int newQuantity = Integer.parseInt(quantity);
                        if (newQuantity <= 0) {
                            result.put("success", false);
                            result.put("message", "数量必须大于0");
                        } else {
                            // 检查商品库存
                            Product product = productDao.findById(cartItem.getProductId());
                            if (product != null && product.getStock() >= newQuantity) {
                                cartItem.setQuantity(newQuantity);
                                cartItem.setAddTime(System.currentTimeMillis());
                                cartItemDao.update(cartItem);
                                result.put("success", true);
                                result.put("message", "数量更新成功");
                                result.put("newQuantity", newQuantity);
                            } else {
                                result.put("success", false);
                                result.put("message", "库存不足");
                            }
                        }
                    // 删除购物车项
                    } else if ("delete".equals(type)) {
                        cartItemDao.delete(cartItemId);
                        result.put("success", true);
                        result.put("message", "商品已从购物车移除");
                    } else {
                        result.put("success", false);
                        result.put("message", "无效操作");
                    }
                } catch (Exception e) {
                    result.put("success", false);
                    result.put("message", "操作失败: " + e.getMessage());
                }

                response.getWriter().write(JsonUtil.toJson(result));
            }
        }
    }

    /**
     * 分页获取用户的购物车项
     * @param userId 用户ID
     * @param page 当前页码
     * @param pageSize 每页数量
     * @return List<CartItem> 当前页的购物车项列表
     */
    private List<CartItem> getCartItemsByPage(String userId, int page, int pageSize) {
        List<CartItem> allItems = cartItemDao.findByUserId(userId);
        int fromIndex = (page - 1) * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, allItems.size());
        return allItems.subList(fromIndex, toIndex);
    }

    /**
     * 计算购物车总金额
     * @param cartItems 购物车项列表
     * @param products 对应的商品列表
     * @return double 购物车总金额
     */
    private double calculateTotalAmount(List<CartItem> cartItems, List<Product> products) {
        double total = 0.0;
        for (int i = 0; i < cartItems.size(); i++) {
            if (i < products.size()) {
                total += cartItems.get(i).getQuantity() * products.get(i).getPrice();
            }
        }
        return total;
    }
}
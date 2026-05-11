package com.leonyin.controller.admin;

import com.leonyin.dao.UserDao;
import com.leonyin.dao.impl.UserDaoImpl;
import com.leonyin.entity.User;
import com.leonyin.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet("/admin/userManage")
public class UserManageServlet extends HttpServlet {
    private final UserDao userDao = new UserDaoImpl();
    private static final int PAGE_SIZE = 10;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        
        if ("search".equals(action)) {
            // 搜索用户
            String searchTerm = req.getParameter("search");
            List<User> userList = searchUsers(searchTerm);
            req.setAttribute("userList", userList);
            req.setAttribute("currentPage", 1);
            req.setAttribute("totalPages", 1);
        } else {
            // 获取用户列表（带分页和状态筛选）
            String statusParam = req.getParameter("status");
            Integer status = (statusParam != null && !statusParam.isEmpty()) ? Integer.parseInt(statusParam) : null;
            
            int page = getIntParameter(req, "page", 1);
            
            List<User> allUsers = userDao.findAllUser();
            
            // 状态筛选
            List<User> filteredUsers = allUsers;
            if (status != null) {
                filteredUsers = allUsers.stream()
                        .filter(user -> user.getStatus() == status)
                        .collect(Collectors.toList());
            }
            
            // 分页处理
            int totalUsers = filteredUsers.size();
            int totalPages = (int) Math.ceil((double) totalUsers / PAGE_SIZE);
            
            // 确保页码在有效范围内
            page = Math.max(1, Math.min(page, totalPages));
            
            int fromIndex = (page - 1) * PAGE_SIZE;
            int toIndex = Math.min(fromIndex + PAGE_SIZE, totalUsers);
            
            List<User> pagedUserList = filteredUsers.subList(fromIndex, toIndex);
            
            req.setAttribute("userList", pagedUserList);
            req.setAttribute("currentPage", page);
            req.setAttribute("totalPages", totalPages);
        }
        
        req.getRequestDispatcher("userManage.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        Map<String, Object> result = new HashMap<>();
        
        try {
            if ("updateStatus".equals(action)) {
                // 更新用户状态
                String userId = req.getParameter("userId");
                int newStatus = Integer.parseInt(req.getParameter("newStatus"));
                
                User user = userDao.findById(userId);
                if (user != null) {
                    user.setStatus(newStatus);
                    userDao.update(user);
                    result.put("success", true);
                    result.put("message", "用户状态更新成功");
                } else {
                    result.put("success", false);
                    result.put("message", "用户不存在");
                }
            } else if ("updateRole".equals(action)) {
                // 更新用户角色
                String userId = req.getParameter("userId");
                int newRole = Integer.parseInt(req.getParameter("newRole"));
                
                // 检查当前用户是否有权限修改角色
                User currentUser = (User) req.getSession().getAttribute("user");
                if (currentUser == null || currentUser.getType() != 1) {
                    result.put("success", false);
                    result.put("message", "权限不足");
                } else {
                    User user = userDao.findById(userId);
                    if (user != null) {
                        user.setType(newRole);
                        userDao.update(user);
                        result.put("success", true);
                        result.put("message", "用户角色更新成功");
                    } else {
                        result.put("success", false);
                        result.put("message", "用户不存在");
                    }
                }
            } else {
                result.put("success", false);
                result.put("message", "无效的操作");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "操作失败: " + e.getMessage());
        }
        
        // 返回JSON响应
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        resp.getWriter().write(JsonUtil.toJson(result));
    }

    private List<User> searchUsers(String searchTerm) {
        // 简单实现：在实际项目中应该使用数据库的LIKE查询
        return userDao.findAll().stream()
                .filter(user -> user.getUsername().contains(searchTerm) || 
                               user.getEmail().contains(searchTerm) || 
                               user.getPhone().contains(searchTerm))
                .collect(Collectors.toList());
    }

    private int getIntParameter(HttpServletRequest req, String paramName, int defaultValue) {
        try {
            return Integer.parseInt(req.getParameter(paramName));
        } catch (NumberFormatException e) {
            return defaultValue;
        }
    }
}

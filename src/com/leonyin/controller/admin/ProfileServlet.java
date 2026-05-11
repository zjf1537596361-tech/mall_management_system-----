package com.leonyin.controller.admin;

import com.leonyin.dao.UserDao;
import com.leonyin.dao.impl.UserDaoImpl;
import com.leonyin.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/profile")
public class ProfileServlet extends HttpServlet {
    private final UserDao userDao = new UserDaoImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取当前登录用户
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect("login");
            return;
        }
        
        // 从数据库获取最新用户信息
        User currentUser = userDao.findById(user.getId());
        req.setAttribute("user", currentUser);
        
        // 转发到profile.jsp
        req.getRequestDispatcher("profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect("login");
            return;
        }
        
        String action = req.getParameter("action");
        
        if ("updateProfile".equals(action)) {
            updateProfile(req, resp, user);
        } else if ("changePassword".equals(action)) {
            changePassword(req, resp, user);
        } else {
            resp.sendRedirect("profile");
        }
    }
    
    private void updateProfile(HttpServletRequest req, HttpServletResponse resp, User sessionUser) throws ServletException, IOException {
        // 获取表单数据
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        
        // 从数据库获取最新用户信息
        User user = userDao.findById(sessionUser.getId());
        if (user == null) {
            req.setAttribute("error", "用户不存在");
            doGet(req, resp);
            return;
        }
        
        // 更新用户信息
        user.setUsername(username);
        user.setEmail(email);
        user.setPhone(phone);
        
        // 保存到数据库
        userDao.update(user);
        
        // 更新session中的用户信息
        req.getSession().setAttribute("user", user);
        
        // 重定向回个人中心
        resp.sendRedirect("profile");
    }
    
    private void changePassword(HttpServletRequest req, HttpServletResponse resp, User sessionUser) throws ServletException, IOException {
        // 获取表单数据
        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        
        // 从数据库获取最新用户信息
        User user = userDao.findById(sessionUser.getId());
        if (user == null) {
            req.setAttribute("error", "用户不存在");
            doGet(req, resp);
            return;
        }
        
        // 验证当前密码是否正确
        if (currentPassword.equals(user.getPassword())) {
            req.setAttribute("passwordError", "当前密码不正确");
            doGet(req, resp);
            return;
        }

        // 更新密码
        user.setPassword(newPassword);
        userDao.update(user);
        
        // 更新session中的用户信息
        req.getSession().setAttribute("user", user);
        
        // 重定向回个人中心并显示成功消息
        req.setAttribute("success", "密码修改成功");
        doGet(req, resp);
    }
}

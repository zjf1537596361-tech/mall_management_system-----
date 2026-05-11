package com.leonyin.controller;

import com.leonyin.dao.UserDao;
import com.leonyin.dao.impl.UserDaoImpl;
import com.leonyin.entity.User;
import com.leonyin.util.UIDUtil;
import com.leonyin.util.timeUtil;
import com.mysql.cj.util.TimeUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDao userDao = new UserDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 显示注册页面
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 获取表单数据
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        
        // 基本验证
        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "两次输入的密码不一致");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 检查邮箱是否已注册 (这里应该是数据库查询)
        boolean emailExists = checkEmailExists(email);
        if (emailExists) {
            request.setAttribute("errorMessage", "该邮箱已被注册，请使用其他邮箱");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 创建用户 (这里应该是数据库操作)
        User user = new User();
        user.setId(UIDUtil.generateUUID());
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);
        user.setType(0);
        user.setStatus(1);
        user.setPhone(phone);
        user.setRegisterTime(timeUtil.getCurrentTimeInMillis());
        user.setIdDelete(0);

        userDao.insert(user);

        request.setAttribute("successMessage", "注册成功！请登录您的账户");
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    private boolean checkEmailExists(String email) {
        User user = userDao.findByEmail(email);
        return user != null;
    }

}
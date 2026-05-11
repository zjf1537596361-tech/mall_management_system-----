package com.leonyin.controller;

import com.leonyin.dao.CartItemDao;
import com.leonyin.dao.UserDao;
import com.leonyin.dao.impl.CartItemDaoImpl;
import com.leonyin.dao.impl.UserDaoImpl;
import com.leonyin.entity.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDao userDao = new UserDaoImpl();

    private final CartItemDao cartItemDao = new CartItemDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 显示登录页面
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");
        
        // 这里应该是你的业务逻辑，验证用户名和密码
        User user = userDao.findByEmail(email);

        if (user!=null && password.equals(user.getPassword())) {

            if (user.getStatus() == 2 && user.getType()==0){
                request.setAttribute("errorMessage", "账号尚未审核通过");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else if (user.getStatus() == 0) {
                request.setAttribute("errorMessage", "账已被禁用");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else if (user.getStatus() == 4 && user.getType()==0) {
                request.setAttribute("errorMessage", "您的注册请求被拒绝");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }


            // 登录成功
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            // 记住我功能
            if (remember != null) {
                Cookie userCookie = new Cookie("rememberedUser", email);
                userCookie.setMaxAge(30 * 24 * 60 * 60); // 30天
                response.addCookie(userCookie);
            } else {
                // 删除记住我的cookie
                Cookie[] cookies = request.getCookies();
                if (cookies != null) {
                    for (Cookie cookie : cookies) {
                        if (cookie.getName().equals("rememberedUser")) {
                            cookie.setMaxAge(0);
                            response.addCookie(cookie);
                            break;
                        }
                    }
                }
            }

            if (user.getType()==0){
                int count = cartItemDao.findCountById(user.getId());
                session.setAttribute("cartNumber",count);
                response.sendRedirect(request.getContextPath() + "/user/home");
            }else if (user.getType()==2){
                response.sendRedirect(request.getContextPath() + "/sale/home");
            } else if (user.getType() == 1) {
                response.sendRedirect(request.getContextPath() + "/admin/home");
            }
        } else {
            // 登录失败
            request.setAttribute("errorMessage", "用户名或密码错误");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

}
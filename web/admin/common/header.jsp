<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- 导航栏 -->
<nav class="navbar navbar-expand-lg navbar-light bg-white fixed-top" style="border-bottom: 1px solid #e8e8e8;">
  <div class="container">
    <a class="navbar-brand fw-bold" href="home" style="letter-spacing: 1px; font-size: 1.1rem;">ADMIN</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'dashboard' ? 'active' : ''}" href="home">工作台</a>
        </li>
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'products' ? 'active' : ''}" href="product">商品管理</a>
        </li>
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'orders' ? 'active' : ''}" href="orderManage">订单管理</a>
        </li>
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'users' ? 'active' : ''}" href="userManage">用户管理</a>
        </li>
      </ul>

      <ul class="navbar-nav">
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
            <img src="../images/user.png" alt="头像" class="user-avatar me-1">
            ${sessionScope.user.username}
          </a>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><a class="dropdown-item" href="profile.jsp">个人设置</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">退出登录</a></li>
          </ul>
        </li>
      </ul>
    </div>
  </div>
</nav>

<style>
  .navbar-brand {
    color: #1a1a1a !important;
  }
  .nav-link {
    font-weight: 500;
    color: #666 !important;
    padding: 8px 16px !important;
    transition: all 0.2s ease;
    font-size: 0.9rem;
  }
  .nav-link:hover {
    color: #1a1a1a !important;
  }
  .nav-link.active {
    color: #1a1a1a !important;
    font-weight: 600;
  }
  .user-avatar {
    width: 28px;
    height: 28px;
    border-radius: 50%;
    object-fit: cover;
    border: 1px solid #e8e8e8;
  }
  .dropdown-menu {
    border: 1px solid #e8e8e8;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.06);
    padding: 6px;
  }
  .dropdown-item {
    border-radius: 4px;
    padding: 7px 14px;
    font-size: 0.9rem;
    color: #666;
    transition: all 0.2s ease;
  }
  .dropdown-item:hover {
    background: #f5f5f5;
    color: #1a1a1a;
  }
  .dropdown-divider {
    border-color: #f0f0f0;
  }
</style>
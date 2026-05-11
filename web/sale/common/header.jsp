<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<nav class="navbar navbar-expand-lg navbar-light bg-white fixed-top" style="border-bottom: 1px solid #e8e8e8;">
  <div class="container">
    <a class="navbar-brand fw-bold" href="home" style="letter-spacing: 1px; font-size: 1.1rem;">SALES</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'dashboard' ? 'active' : ''}" href="home">
            <i class="fas fa-tachometer-alt me-1"></i>工作台
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'products' ? 'active' : ''}" href="product">
            <i class="fas fa-box-open me-1"></i>商品管理
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link ${param.activeTab eq 'orders' ? 'active' : ''}" href="orderManage">
            <i class="fas fa-clipboard-list me-1"></i>订单管理
          </a>
        </li>
      </ul>

      <ul class="navbar-nav">
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
            <span class="user-avatar-placeholder me-1"><i class="fas fa-user"></i></span>
            ${sessionScope.user.username}
          </a>
          <ul class="dropdown-menu dropdown-menu-end shadow-sm" style="border: 1px solid #e8e8e8; border-radius: 8px;">
            <li><a class="dropdown-item" href="profile.jsp"><i class="fas fa-user-cog me-1 text-muted"></i>个人设置</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt me-1"></i>退出登录</a></li>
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
  .user-avatar-placeholder {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 28px;
    height: 28px;
    border-radius: 50%;
    background: #f0f0f0;
    color: #999;
    font-size: 0.8rem;
  }
  .dropdown-item {
    font-size: 0.85rem;
    color: #666;
    padding: 8px 16px;
    transition: all 0.15s ease;
  }
  .dropdown-item:hover {
    background: #f5f5f5;
    color: #1a1a1a;
  }
  .dropdown-divider {
    border-color: #f0f0f0;
  }
</style>
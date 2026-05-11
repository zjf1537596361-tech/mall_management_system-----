<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${requestScope.pageTitle}" default="商城首页"/></title>

    <!-- Bootstrap 5.1.3 CSS -->
    <link href="../bootstrap-5.1.3-dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome 图标库 -->
    <link rel="stylesheet" href="../fontawesome-free-6.7.2-web/css/all.min.css">

    <!-- 自定义CSS -->
    <style>
        :root {
            --primary: #000000;
            --primary-hover: #333333;
            --text-primary: #1a1a1a;
            --text-secondary: #666666;
            --text-muted: #999999;
            --bg-body: #f5f5f5;
            --bg-white: #ffffff;
            --border-color: #e8e8e8;
            --border-light: #f0f0f0;
            --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.04);
            --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 8px 24px rgba(0, 0, 0, 0.08);
            --radius: 8px;
            --radius-lg: 12px;
            --transition: all 0.2s ease;
        }
        body {
            padding-top: 56px;
            background-color: var(--bg-body);
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
            color: var(--text-primary);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
        }
        .navbar {
            background: var(--bg-white) !important;
            border-bottom: 1px solid var(--border-color);
            box-shadow: none;
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.25rem;
            letter-spacing: 1px;
            color: var(--text-primary) !important;
            padding: 8px 0;
        }
        .navbar-brand:hover {
            color: var(--text-primary) !important;
        }
        .nav-link {
            font-weight: 500;
            color: var(--text-secondary) !important;
            padding: 8px 16px !important;
            transition: var(--transition);
            font-size: 0.9rem;
        }
        .nav-link:hover {
            color: var(--text-primary) !important;
        }
        .nav-link.active {
            color: var(--text-primary) !important;
            font-weight: 600;
        }
        .user-avatar {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            object-fit: cover;
        }
        .cart-count {
            position: absolute;
            top: -4px;
            right: -6px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: var(--primary);
            color: white;
            font-size: 0.6rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
        }
        .dropdown-menu {
            border: 1px solid var(--border-color);
            border-radius: var(--radius);
            box-shadow: var(--shadow-md);
            padding: 6px;
        }
        .dropdown-item {
            border-radius: 4px;
            transition: var(--transition);
            padding: 7px 14px;
            font-size: 0.9rem;
            color: var(--text-secondary);
        }
        .dropdown-item:hover {
            background: #f5f5f5;
            color: var(--text-primary);
        }
        .dropdown-divider {
            border-color: var(--border-light);
        }
        .btn {
            border-radius: var(--radius);
            transition: var(--transition);
            font-weight: 500;
            font-size: 0.9rem;
            padding: 6px 18px;
        }
        .btn-primary {
            background: var(--primary);
            border: 1px solid var(--primary);
            color: white;
        }
        .btn-primary:hover {
            background: var(--primary-hover);
            border-color: var(--primary-hover);
            transform: none;
            box-shadow: none;
        }
        .btn-outline-primary {
            border: 1px solid var(--border-color);
            color: var(--text-primary);
            background: transparent;
        }
        .btn-outline-primary:hover {
            border-color: var(--primary);
            background: transparent;
            color: var(--primary);
            transform: none;
            box-shadow: none;
        }
        .card {
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            box-shadow: none;
            transition: var(--transition);
            background: var(--bg-white);
        }
        .card:hover {
            box-shadow: var(--shadow-md);
        }
        .card-header {
            background: var(--bg-white);
            border-bottom: 1px solid var(--border-light);
            border-radius: var(--radius-lg) var(--radius-lg) 0 0 !important;
            padding: 1rem 1.25rem;
        }
        .card-body {
            padding: 1.25rem;
        }
        .card-footer {
            background: var(--bg-white);
            border-top: 1px solid var(--border-light);
            border-radius: 0 0 var(--radius-lg) var(--radius-lg) !important;
        }
        .badge {
            border-radius: 4px;
            font-weight: 500;
            padding: 0.3em 0.7em;
            font-size: 0.75rem;
        }
        .badge.bg-danger {
            background: var(--primary) !important;
        }
        .badge.bg-primary {
            background: var(--primary) !important;
        }
        .badge.bg-success {
            background: #333 !important;
        }
        .badge.bg-warning {
            background: #666 !important;
            color: white;
        }
        .table {
            border-radius: var(--radius);
            overflow: hidden;
            font-size: 0.9rem;
        }
        .table th {
            font-weight: 600;
            color: var(--text-primary);
            background: #fafafa;
            border-bottom: 1px solid var(--border-color);
        }
        .table td {
            border-color: var(--border-light);
            vertical-align: middle;
        }
        .table-hover tbody tr:hover {
            background: #fafafa;
        }
        .form-control, .form-select {
            border-radius: var(--radius);
            border: 1px solid var(--border-color);
            transition: var(--transition);
            padding: 0.5rem 0.75rem;
            font-size: 0.9rem;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 2px rgba(0, 0, 0, 0.06);
        }
        .pagination .page-link {
            border: 1px solid var(--border-color);
            margin: 0 2px;
            border-radius: var(--radius);
            color: var(--text-secondary);
            transition: var(--transition);
            padding: 0.35rem 0.75rem;
            font-size: 0.85rem;
        }
        .pagination .page-link:hover {
            background: #f5f5f5;
            color: var(--text-primary);
            border-color: var(--border-color);
        }
        .pagination .page-item.active .page-link {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }
        .pagination .page-item.disabled .page-link {
            color: #ccc;
        }
        .alert {
            border: 1px solid var(--border-color);
            border-radius: var(--radius);
            background: var(--bg-white);
            color: var(--text-primary);
        }
        .modal-content {
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
        }
        .modal-header {
            border-bottom: 1px solid var(--border-light);
        }
        .modal-footer {
            border-top: 1px solid var(--border-light);
        }
        .breadcrumb {
            background: transparent;
            padding: 0;
            font-size: 0.85rem;
        }
        .breadcrumb a {
            color: var(--text-secondary);
            text-decoration: none;
        }
        .breadcrumb a:hover {
            color: var(--text-primary);
        }
        .breadcrumb-item.active {
            color: var(--text-primary);
        }
        .text-muted {
            color: var(--text-muted) !important;
        }
        .text-primary {
            color: var(--primary) !important;
        }
        .text-danger {
            color: var(--primary) !important;
        }
        .border {
            border-color: var(--border-color) !important;
        }
        ::selection {
            background: #1a1a1a;
            color: white;
        }
        ::-webkit-scrollbar {
            width: 6px;
        }
        ::-webkit-scrollbar-track {
            background: #f5f5f5;
        }
        ::-webkit-scrollbar-thumb {
            background: #ccc;
            border-radius: 3px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #aaa;
        }
    </style>
</head>
<body>
<!-- 导航栏 -->
<nav class="navbar navbar-expand-lg navbar-light bg-white fixed-top">
    <div class="container">
        <a class="navbar-brand" href="home">STORE</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link ${param.activeTab eq 'home' ? 'active' : ''}" href="home">首页</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle ${param.activeTab eq 'categories' ? 'active' : ''}" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                        分类
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="home?category=C1">电子产品</a></li>
                        <li><a class="dropdown-item" href="home?category=C2">服装</a></li>
                        <li><a class="dropdown-item" href="home?category=C3">图书</a></li>
                        <li><a class="dropdown-item" href="home?category=C4">家居用品</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="home">全部</a></li>
                    </ul>
                </li>
            </ul>

            <ul class="navbar-nav align-items-center">
                <li class="nav-item position-relative me-2">
                    <a class="nav-link py-1" href="cart">
                        <i class="fas fa-shopping-cart"></i>
                        <c:if test="${not empty sessionScope.cartNumber && sessionScope.cartNumber > 0}">
                            <span class="cart-count">${sessionScope.cartNumber}</span>
                        </c:if>
                    </a>
                </li>

                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle py-1" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown">
                                <img src="../images/user.png" alt="用户头像" class="user-avatar me-1">
                                    ${sessionScope.user.username}
                                <c:if test="${sessionScope.user.type == 1}">
                                    <span class="badge bg-danger ms-1">管理员</span>
                                </c:if>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="profile.jsp"><i class="fas fa-user-circle me-2"></i>个人中心</a></li>
                                <li><a class="dropdown-item" href="orderList"><i class="fas fa-clipboard-list me-2"></i>我的订单</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt me-2"></i>退出登录</a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link btn btn-outline-primary me-2 py-1" href="${pageContext.request.contextPath}/login">登录</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn btn-primary py-1" href="${pageContext.request.contextPath}/register">注册</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<main class="container mt-4">
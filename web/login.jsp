<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商城登录</title>

    <!-- Bootstrap 5.1.3 CSS -->
    <link href="bootstrap-5.1.3-dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome 图标库 -->
    <link rel="stylesheet" href="fontawesome-free-6.7.2-web/css/all.min.css">

    <!-- 自定义CSS -->
    <style>
        body {
            background-color: #f5f5f5;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
            -webkit-font-smoothing: antialiased;
        }
        .login-container {
            max-width: 400px;
            margin: 120px auto;
            padding: 40px;
            border-radius: 12px;
            border: 1px solid #e8e8e8;
            background-color: white;
        }
        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .login-header h2 {
            color: #1a1a1a;
            font-weight: 700;
            font-size: 1.5rem;
            letter-spacing: 1px;
        }
        .login-header p {
            color: #999;
            font-size: 0.85rem;
        }
        .form-label {
            font-weight: 500;
            color: #666;
            font-size: 0.85rem;
        }
        .form-control {
            border-radius: 8px;
            border: 1px solid #e8e8e8;
            padding: 10px 14px;
            font-size: 0.9rem;
        }
        .form-control:focus {
            border-color: #000;
            box-shadow: 0 0 0 2px rgba(0, 0, 0, 0.06);
        }
        .btn-login {
            background-color: #000;
            border: 1px solid #000;
            padding: 10px;
            font-weight: 600;
            border-radius: 8px;
            color: white;
            transition: all 0.2s ease;
        }
        .btn-login:hover {
            background-color: #333;
            border-color: #333;
        }
        .login-container a {
            color: #666;
            font-size: 0.85rem;
            transition: color 0.2s ease;
        }
        .login-container a:hover {
            color: #000;
        }
        .alert {
            border-radius: 8px;
            border: 1px solid #e8e8e8;
            font-size: 0.85rem;
        }
        .alert-danger {
            background: #fafafa;
            color: #666;
            border-color: #e8e8e8;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="login-container">
        <div class="login-header">
            <h2>登录</h2>
            <p>请输入您的账号和密码</p>
        </div>

        <!-- 错误消息显示 -->
        <c:if test="${not empty requestScope.errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ${requestScope.errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <form action="login" method="post">
            <div class="mb-3">
                <label for="email" class="form-label"><i class="fas fa-user me-2"></i>邮箱</label>
                <input type="email" class="form-control" id="email" name="email" placeholder="请输入账号邮箱" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label"><i class="fas fa-lock me-2"></i>密码</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="请输入密码" required>
            </div>
            <button type="submit" class="btn btn-primary btn-login w-100">
                <i class="fas fa-sign-in-alt me-2"></i>登录
            </button>

        </form>

        <div class="text-center mt-4">
            <p>还没有账号? <a href="register.jsp" class="text-decoration-none">立即注册</a></p>
        </div>
    </div>
</div>

<!-- Bootstrap 5.1.3 JS Bundle with Popper -->
<script src="bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>

<!-- 自定义JS -->
<script>
    // 页面加载完成后执行
    document.addEventListener('DOMContentLoaded', function() {
        // 如果有记住我功能，恢复用户名
        <c:if test="${not empty cookie.rememberedUser.value}">
        document.getElementById('username').value = '${cookie.rememberedUser.value}';
        document.getElementById('remember').checked = true;
        </c:if>

        // 自动聚焦到用户名输入框
        document.getElementById('username').focus();
    });
</script>
</body>
</html>
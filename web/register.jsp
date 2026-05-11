<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>商城注册</title>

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
    .register-container {
      max-width: 460px;
      margin: 80px auto;
      padding: 40px;
      border-radius: 12px;
      border: 1px solid #e8e8e8;
      background-color: white;
    }
    .register-header {
      text-align: center;
      margin-bottom: 30px;
    }
    .register-header h2 {
      color: #1a1a1a;
      font-weight: 700;
      font-size: 1.5rem;
      letter-spacing: 1px;
    }
    .register-header p {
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
    .btn-register {
      background-color: #000;
      border: 1px solid #000;
      padding: 10px;
      font-weight: 600;
      border-radius: 8px;
      color: white;
      transition: all 0.2s ease;
    }
    .btn-register:hover {
      background-color: #333;
      border-color: #333;
    }
    .register-container a {
      color: #666;
      font-size: 0.85rem;
      transition: color 0.2s ease;
    }
    .register-container a:hover {
      color: #000;
    }
    .password-strength {
      height: 4px;
      margin-top: 6px;
      background-color: #f0f0f0;
      border-radius: 2px;
      overflow: hidden;
    }
    .password-strength-bar {
      height: 100%;
      width: 0;
      transition: width 0.3s ease;
    }
    .weak {
      background-color: #999;
      width: 30%;
    }
    .medium {
      background-color: #666;
      width: 60%;
    }
    .strong {
      background-color: #000;
      width: 100%;
    }
    .form-text {
      font-size: 0.8rem;
      color: #999;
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
    .alert-success {
      background: #fafafa;
      color: #333;
      border-color: #e8e8e8;
    }
  </style>
</head>
<body>
<div class="container">
  <div class="register-container">
    <div class="register-header">
      <h2>创建新账户</h2>
      <p>填写以下信息完成注册</p>
    </div>

    <!-- 错误消息显示 -->
    <c:if test="${not empty requestScope.errorMessage}">
      <div class="alert alert-danger alert-dismissible fade show" role="alert">
          ${requestScope.errorMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
      </div>
    </c:if>

    <!-- 成功消息显示 -->
    <c:if test="${not empty requestScope.successMessage}">
      <div class="alert alert-success alert-dismissible fade show" role="alert">
          ${requestScope.successMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
      </div>
    </c:if>

    <form action="register" method="post" id="registerForm">
      <div class="mb-3">
        <label for="username" class="form-label"><i class="fas fa-at me-2"></i>用户名</label>
        <input type="text" class="form-control" id="username" name="username" placeholder="请输入用户名" required>
        <div class="form-text">用户名应为4-20个字符，可包含字母、数字和下划线</div>
      </div>

      <div class="mb-3">
        <label for="email" class="form-label"><i class="fas fa-envelope me-2"></i>电子邮箱</label>
        <input type="email" class="form-control" id="email" name="email" placeholder="example@example.com" required>
      </div>

      <div class="mb-3">
        <label for="phone" class="form-label"><i class="fas fa-phone me-2"></i>手机号码</label>
        <input type="tel" class="form-control" id="phone" name="phone" placeholder="请输入手机号码" required>
      </div>

      <div class="mb-3">
        <label for="password" class="form-label"><i class="fas fa-lock me-2"></i>密码</label>
        <input type="password" class="form-control" id="password" name="password" placeholder="请输入密码" required>
        <div class="password-strength">
          <div class="password-strength-bar" id="passwordStrength"></div>
        </div>
        <div class="form-text">密码长度至少8位，包含大小写字母和数字</div>
      </div>

      <div class="mb-3">
        <label for="confirmPassword" class="form-label"><i class="fas fa-lock me-2"></i>确认密码</label>
        <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="请再次输入密码" required>
        <div class="invalid-feedback" id="confirmPasswordFeedback">两次输入的密码不一致</div>
      </div>

      <button type="submit" class="btn btn-register w-100">
        <i class="fas fa-user-plus me-2"></i>立即注册
      </button>
    </form>

    <div class="text-center mt-4">
      <p>已有账号? <a href="login.jsp" class="text-decoration-none">立即登录</a></p>
    </div>
  </div>
</div>

<!-- Bootstrap 5.1.3 JS Bundle with Popper -->
<script src="bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>

<!-- 自定义JS -->
<script>
  document.addEventListener('DOMContentLoaded', function() {
    // 密码强度检测
    const passwordInput = document.getElementById('password');
    const passwordStrengthBar = document.getElementById('passwordStrength');

    passwordInput.addEventListener('input', function() {
      const password = this.value;
      let strength = 0;

      // 长度检测
      if (password.length >= 8) strength += 1;
      if (password.length >= 12) strength += 1;

      // 包含小写字母
      if (/[a-z]/.test(password)) strength += 1;

      // 包含大写字母
      if (/[A-Z]/.test(password)) strength += 1;

      // 包含数字
      if (/[0-9]/.test(password)) strength += 1;

      // 包含特殊字符
      if (/[^a-zA-Z0-9]/.test(password)) strength += 1;

      // 更新强度条
      passwordStrengthBar.className = 'password-strength-bar';
      if (password.length === 0) {
        passwordStrengthBar.style.width = '0';
      } else if (strength <= 2) {
        passwordStrengthBar.classList.add('weak');
      } else if (strength <= 4) {
        passwordStrengthBar.classList.add('medium');
      } else {
        passwordStrengthBar.classList.add('strong');
      }
    });

    // 密码一致性验证
    const confirmPasswordInput = document.getElementById('confirmPassword');
    const passwordInputForConfirm = document.getElementById('password');
    const confirmPasswordFeedback = document.getElementById('confirmPasswordFeedback');

    function validatePasswordMatch() {
      if (passwordInputForConfirm.value !== confirmPasswordInput.value) {
        confirmPasswordInput.classList.add('is-invalid');
        confirmPasswordFeedback.style.display = 'block';
        return false;
      } else {
        confirmPasswordInput.classList.remove('is-invalid');
        confirmPasswordFeedback.style.display = 'none';
        return true;
      }
    }

    confirmPasswordInput.addEventListener('input', validatePasswordMatch);
    passwordInputForConfirm.addEventListener('input', validatePasswordMatch);

    // 表单提交验证
    document.getElementById('registerForm').addEventListener('submit', function(e) {
      if (!validatePasswordMatch()) {
        e.preventDefault();
      }
    });

    // 自动聚焦到第一个输入框
    document.getElementById('firstName').focus();
  });
</script>
</body>
</html>
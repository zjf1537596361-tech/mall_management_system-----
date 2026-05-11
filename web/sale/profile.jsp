<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>销售人员工作台 - 商城管理系统</title>

  <!-- Bootstrap 5.1.3 CSS -->
  <link href="../bootstrap-5.1.3-dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Font Awesome 图标库 -->
  <link rel="stylesheet" href="../fontawesome-free-6.7.2-web/css/all.min.css">

  <!-- 自定义CSS -->
  <style>
    :root {
      --primary-color: #0d6efd;
      --secondary-color: #6c757d;
      --light-color: #f8f9fa;
      --dark-color: #212529;
    }
    body {
      padding-top: 56px;
      background-color: #f5f5f5;
      font-family: 'Microsoft YaHei', sans-serif;
    }
    .dashboard-card {
      transition: all 0.3s ease;
      border-radius: 10px;
      overflow: hidden;
      height: 100%;
      border: none;
    }
    .dashboard-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    }
    .card-icon {
      font-size: 2.5rem;
      margin-bottom: 1rem;
    }
    .stat-card {
      border-left: 4px solid var(--primary-color);
      border-radius: 8px;
    }
    .order-status-badge {
      font-size: 0.8rem;
      padding: 0.35em 0.65em;
      font-weight: 500;
    }
    .product-img {
      width: 60px;
      height: 60px;
      object-fit: cover;
      border-radius: 4px;
      border: 1px solid #dee2e6;
    }
    .user-avatar {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      object-fit: cover;
    }
    .welcome-card {
      background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
      border-radius: 10px;
      border: none;
    }
    .table th {
      font-weight: 600;
      color: #495057;
    }
    .badge {
      font-weight: 500;
    }
    .nav-pills .nav-link.active {
      background-color: var(--primary-color);
    }
    .search-box {
      max-width: 300px;
    }
  </style>
</head>
<body>

<c:set var="pageTitle" value="个人中心" scope="request"/>

<jsp:include page="common/header.jsp"/>

<!-- 主要内容区域 -->
<div class="row">
  <!-- 左侧导航 -->
  <div class="col-md-2">

  </div>

  <!-- 右侧内容 -->
  <div class="col-md-9">
    <div class="card">
      <div class="card-header d-flex justify-content-between align-items-center">
        <h5 class="mb-0">个人信息</h5>
        <button class="btn btn-sm btn-outline-primary" id="editProfileBtn">
          <i class="fas fa-edit me-1"></i>编辑信息
        </button>
      </div>

      <div class="card-body">
        <!-- 个人信息展示 -->
        <div id="profileView">
          <div class="row mb-3">
            <div class="col-md-4 fw-bold">用户名：</div>
            <div class="col-md-8">${sessionScope.user.username}</div>
          </div>
          <div class="row mb-3">
            <div class="col-md-4 fw-bold">电子邮箱：</div>
            <div class="col-md-8">${sessionScope.user.email}</div>
          </div>
          <div class="row mb-3">
            <div class="col-md-4 fw-bold">手机号码：</div>
            <div class="col-md-8">${sessionScope.user.phone}</div>
          </div>
          <div class="row mb-3">
            <div class="col-md-4 fw-bold">用户类型：</div>
            <div class="col-md-8">
                <span class="text-primary">销售员</span>
            </div>
          </div>
          <div class="row mb-3">
            <div class="col-md-4 fw-bold">注册时间：</div>
            <div class="col-md-8">
              <fmt:formatDate value="${sessionScope.user.registerDate}" pattern="yyyy-MM-dd HH:mm:ss" />
            </div>
          </div>
        </div>

        <!-- 个人信息编辑表单 -->
        <form id="profileForm" action="profile" method="post" class="d-none">
          <input type="hidden" name="action" value="updateProfile">
          <div class="mb-3">
            <label for="username" class="form-label">用户名</label>
            <input type="text" class="form-control" id="username" name="username" value="${sessionScope.user.username}" required>
          </div>
          <div class="mb-3">
            <label for="email" class="form-label">电子邮箱</label>
            <input type="email" class="form-control" id="email" name="email" value="${sessionScope.user.email}" required>
          </div>
          <div class="mb-3">
            <label for="phone" class="form-label">手机号码</label>
            <input type="tel" class="form-control" id="phone" name="phone" value="${sessionScope.user.phone}">
          </div>
          <div class="d-flex justify-content-end">
            <button type="button" class="btn btn-outline-secondary me-2" id="cancelEditBtn">取消</button>
            <button type="submit" class="btn btn-primary">保存更改</button>
          </div>
        </form>
      </div>
    </div>

    <!-- 修改密码卡片 -->
    <div class="card mt-4">
      <div class="card-header">
        <h5 class="mb-0">修改密码</h5>
      </div>
      <div class="card-body">
        <form id="changePasswordForm" action="profile" method="post">
          <input type="hidden" name="action" value="changePassword">
          <div class="mb-3">
            <label for="currentPassword" class="form-label">当前密码</label>
            <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
          </div>
          <div class="mb-3">
            <label for="newPassword" class="form-label">新密码</label>
            <input type="password" class="form-control" id="newPassword" name="newPassword" required>
            <div class="form-text">密码长度至少8位，包含字母和数字</div>
          </div>
          <div class="mb-3">
            <label for="confirmPassword" class="form-label">确认新密码</label>
            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
          </div>
          <div class="d-flex justify-content-end">
            <button type="submit" class="btn btn-primary">修改密码</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<jsp:include page="common/footer.jsp"/>
<script src="../bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>

<script src="js/profile.js"></script>
</body>
</html>

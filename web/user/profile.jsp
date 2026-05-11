<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="个人中心" scope="request"/>

<jsp:include page="common/header.jsp"/>

<!-- 面包屑导航 -->
<nav aria-label="breadcrumb" class="mb-4">
  <ol class="breadcrumb">
    <li class="breadcrumb-item"><a href="home">首页</a></li>
    <li class="breadcrumb-item active" aria-current="page">个人中心</li>
  </ol>
</nav>

<!-- 主要内容区域 -->
<div class="row">
  <!-- 左侧导航 -->
  <div class="col-md-3">
    <div class="card mb-4">
      <div class="card-header bg-primary text-white">
        <h5 class="mb-0">个人中心</h5>
      </div>
      <div class="list-group list-group-flush">
        <a href="profile" class="list-group-item list-group-item-action active">
          <i class="fas fa-user-circle me-2"></i>个人信息
        </a>
        <a href="orderList" class="list-group-item list-group-item-action">
          <i class="fas fa-list-alt me-2"></i>我的订单
        </a>
        <a href="cart" class="list-group-item list-group-item-action">
          <i class="fas fa-map-marker-alt me-2"></i>购物车
        </a>
      </div>
    </div>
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
            <div class="col-md-4 fw-bold">账号状态：</div>
            <div class="col-md-8">
              <c:choose>
                <c:when test="${sessionScope.user.status == 0}"><span class="badge bg-danger">已禁用</span></c:when>
                <c:when test="${sessionScope.user.status == 1}"><span class="badge bg-success">正常</span></c:when>
                <c:when test="${sessionScope.user.status == 2}"><span class="badge bg-warning">审核中</span></c:when>
              </c:choose>
            </div>
          </div>
          <div class="row mb-3">
            <div class="col-md-4 fw-bold">用户类型：</div>
            <div class="col-md-8">
              <c:choose>
                <c:when test="${sessionScope.user.type == 0}">普通用户</c:when>
                <c:when test="${sessionScope.user.type == 1}"><span class="text-primary">管理员</span></c:when>
              </c:choose>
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

<script src="js/profile.js"></script>

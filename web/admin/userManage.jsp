<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 - 商城管理系统</title>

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
        .user-table th {
            font-weight: 600;
            color: #495057;
            background-color: #f8f9fa;
        }
        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
        }
        .badge {
            font-weight: 500;
        }
        .action-btn {
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
        }
        .search-box {
            max-width: 300px;
        }
        .filter-tabs .nav-link {
            color: #495057;
            font-weight: 500;
        }
        .filter-tabs .nav-link.active {
            color: var(--primary-color);
            border-bottom: 2px solid var(--primary-color);
        }
        .toast-container {
            z-index: 1100;
        }
    </style>
</head>
<body>
<!-- 引入导航栏 -->
<jsp:include page="common/header.jsp">
    <jsp:param name="activeTab" value="user"/>
</jsp:include>

<main class="container mt-4">
    <div class="row mb-4">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-white d-flex justify-content-between align-items-center">
                    <h4 class="mb-0"><i class="fas fa-users me-2"></i>用户管理</h4>
                    <div class="d-flex">
                        <div class="input-group search-box">
                            <input type="text" class="form-control" placeholder="搜索用户..." id="searchInput">
                            <button class="btn btn-outline-secondary" type="button" id="searchBtn">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <!-- 用户状态筛选 -->
                    <ul class="nav nav-tabs filter-tabs mb-4">
                        <li class="nav-item">
                            <a class="nav-link ${param.status == null ? 'active' : ''}" href="userManage">全部用户</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.status == '1' ? 'active' : ''}" href="userManage?status=1">正常</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.status == '0' ? 'active' : ''}" href="userManage?status=0">禁用</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.status == '2' ? 'active' : ''}" href="userManage?status=2">待审核</a>
                        </li>
                    </ul>

                    <!-- 用户列表表格 -->
                    <div class="table-responsive">
                        <table class="table table-hover user-table">
                            <thead>
                            <tr>
                                <th width="50">ID</th>
                                <th width="120">用户名</th>
                                <th width="150">邮箱</th>
                                <th width="120">手机号</th>
                                <th width="100">注册时间</th>
                                <th width="100">用户状态</th>
                                <th width="100">用户类型</th>
                                <th width="150">操作</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${requestScope.userList}" var="user">
                                <tr>
                                    <td>${user.id}</td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="me-2">
                                                <img src="https://ui-avatars.com/api/?name=${user.username}&background=random"
                                                     class="user-avatar" alt="${user.username}">
                                            </div>
                                            <div>${user.username}</div>
                                        </div>
                                    </td>
                                    <td>${user.email}</td>
                                    <td>${user.phone}</td>
                                    <td><fmt:formatDate value="${user.getRegisterDate()}" pattern="yyyy-MM-dd HH:mm"/></td>
                                    <td>
                      <span class="badge
                        ${user.status == 0 ? 'bg-danger' :
                         user.status == 1 ? 'bg-success' :
                         user.status == 2 ? 'bg-warning' : 'bg-secondary'}">
                              ${user.status == 0 ? '禁用' :
                                      user.status == 1 ? '正常' :
                                              user.status == 2 ? '待审核' : '已拒绝'}
                      </span>
                                    </td>
                                    <td>
                      <span class="badge
                        ${user.type == 0 ? 'bg-primary' :
                         user.type == 1 ? 'bg-danger' : 'bg-info'}">
                              ${user.type == 0 ? '普通用户' :
                                      user.type == 1 ? '管理员' : '销售人员'}
                      </span>
                                    </td>
                                    <td>
                                        <div class="d-flex flex-wrap gap-1">
                                            <!-- 审核按钮（仅对审核中用户显示） -->
                                            <c:if test="${user.status == 2}">
                                                <button class="btn btn-sm btn-success action-btn approve-btn"
                                                        data-user-id="${user.id}">
                                                    <i class="fas fa-check me-1"></i>通过
                                                </button>
                                                <button class="btn btn-sm btn-danger action-btn reject-btn"
                                                        data-user-id="${user.id}">
                                                    <i class="fas fa-times me-1"></i>拒绝
                                                </button>
                                            </c:if>

                                            <!-- 状态切换按钮 -->
                                            <c:if test="${user.status != 2}">
                                                <button class="btn btn-sm ${user.status == 1 ? 'btn-warning' : 'btn-success'} action-btn toggle-status-btn"
                                                        data-user-id="${user.id}"
                                                        data-current-status="${user.status}">
                                                    <i class="fas ${user.status == 1 ? 'fa-ban' : 'fa-check-circle'} me-1"></i>
                                                        ${user.status == 1 ? '禁用' : '启用'}
                                                </button>
                                            </c:if>

                                            <!-- 角色切换按钮 -->
                                            <div class="dropdown d-inline-block">
                                                <button class="btn btn-sm btn-secondary action-btn dropdown-toggle"
                                                        type="button" id="roleDropdown${user.id}"
                                                        data-bs-toggle="dropdown" aria-expanded="false">
                                                    <i class="fas fa-user-cog me-1"></i>角色
                                                </button>
                                                <ul class="dropdown-menu" aria-labelledby="roleDropdown${user.id}">
                                                    <li>
                                                        <a class="dropdown-item ${user.type == 0 ? 'active' : ''} change-role-btn"
                                                           href="#" data-user-id="${user.id}" data-role="0">
                                                            普通用户
                                                        </a>
                                                    </li>
                                                    <li>
                                                        <a class="dropdown-item ${user.type == 2 ? 'active' : ''} change-role-btn"
                                                           href="#" data-user-id="${user.id}" data-role="2">
                                                            销售人员
                                                        </a>
                                                    </li>
                                                    <c:if test="${sessionScope.user.type == 1}">
                                                        <li>
                                                            <a class="dropdown-item ${user.type == 1 ? 'active' : ''} change-role-btn"
                                                               href="#" data-user-id="${user.id}" data-role="1">
                                                                管理员
                                                            </a>
                                                        </li>
                                                    </c:if>
                                                </ul>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- 分页 -->
                    <nav aria-label="Page navigation">
                        <ul class="pagination justify-content-center">
                            <li class="page-item ${requestScope.currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link" href="userManage?page=${requestScope.currentPage - 1}&status=${param.status}">上一页</a>
                            </li>
                            <c:forEach begin="1" end="${requestScope.totalPages}" var="i">
                                <li class="page-item ${requestScope.currentPage == i ? 'active' : ''}">
                                    <a class="page-link" href="userManage?page=${i}&status=${param.status}">${i}</a>
                                </li>
                            </c:forEach>
                            <li class="page-item ${requestScope.currentPage == requestScope.totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="userManage?page=${requestScope.currentPage + 1}&status=${param.status}">下一页</a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- 引入页脚 -->
<jsp:include page="common/footer.jsp"/>

<!-- JavaScript部分 -->
<script src="../bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>
<script src="js/userManagement.js"></script>
</body>
</html>

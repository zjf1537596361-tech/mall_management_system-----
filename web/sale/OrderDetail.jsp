<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>订单详情 - 商城管理系统</title>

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
<!-- 引入导航栏 -->
<jsp:include page="common/header.jsp">
  <jsp:param name="activeTab" value="order"/>
</jsp:include>

<main class="container mt-4">
  <div class="row">
    <div class="col-12">
      <div class="card mb-4">
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
          <h4 class="mb-0">订单详情 #${requestScope.order.id}</h4>
          <div>
            <a href="orderManage" class="btn btn-sm btn-outline-secondary">
              <i class="fas fa-arrow-left me-1"></i>返回订单列表
            </a>
          </div>
        </div>
        <div class="card-body">
          <!-- 订单基本信息 -->
          <div class="row mb-4">
            <div class="col-md-6">
              <h5 class="mb-3"><i class="fas fa-info-circle me-2 text-primary"></i>订单信息</h5>
              <table class="table table-sm table-borderless">
                <tr>
                  <td width="120">订单状态：</td>
                  <td>
                                        <span class="badge
                                            ${requestScope.order.status == 0 ? 'bg-secondary' :
                                              requestScope.order.status == 1 ? 'bg-warning' :
                                              requestScope.rder.status == 2 ? 'bg-info' :
                                              requestScope.order.status == 3 ? 'bg-success' : 'bg-danger'}">
                                          ${requestScope.order.status == 0 ? '未支付' :
                                                  requestScope.order.status == 1 ? '已支付' :
                                                          requestScope.order.status == 2 ? '已发货' :
                                                                  requestScope.order.status == 3 ? '已完成' : '已取消'}
                                        </span>
                  </td>
                </tr>
                <tr>
                  <td>订单金额：</td>
                  <td class="fw-bold">¥<fmt:formatNumber value="${requestScope.order.totalAmount}" pattern="#,##0.00"/></td>
                </tr>
                <tr>
                  <td>创建时间：</td>
                  <td><fmt:formatDate value="${requestScope.order.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                </tr>
                <c:if test="${requestScope.order.status >= 1}">
                  <tr>
                    <td>支付时间：</td>
                    <td><fmt:formatDate value="${requestScope.order.payDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                  </tr>
                </c:if>
              </table>
            </div>
            <div class="col-md-6">
              <h5 class="mb-3"><i class="fas fa-user me-2 text-primary"></i>客户信息</h5>
              <table class="table table-sm table-borderless">
                <tr>
                  <td width="120">客户ID：</td>
                  <td>${requestScope.order.userId}</td>
                </tr>
                <!-- 这里可以添加更多客户信息，如果有的话 -->
              </table>
            </div>
          </div>

          <!-- 商品清单 -->
          <h5 class="mb-3"><i class="fas fa-boxes me-2 text-primary"></i>商品清单</h5>
          <div class="table-responsive">
            <table class="table table-bordered">
              <thead class="table-light">
              <tr>
                <th width="60">序号</th>
                <th>商品信息</th>
                <th width="100">单价</th>
                <th width="80">数量</th>
                <th width="120">小计</th>
              </tr>
              </thead>
              <tbody>
              <c:forEach items="${requestScope.orderItems}" var="item" varStatus="status">
                <tr>
                  <td>${status.index + 1}</td>
                  <td>
                    <div class="d-flex align-items-center">
                      <div>
                        <div class="fw-medium">${item.productName}</div>
                        <small class="text-muted">商品ID: ${item.productId}</small>
                      </div>
                    </div>
                  </td>
                  <td>¥<fmt:formatNumber value="${item.unitPrice}" pattern="#,##0.00"/></td>
                  <td>${item.quantity}</td>
                  <td class="fw-bold">¥<fmt:formatNumber value="${item.unitPrice * item.quantity}" pattern="#,##0.00"/></td>
                </tr>
              </c:forEach>
              </tbody>
              <tfoot>
              <tr>
                <td colspan="4" class="text-end fw-bold">商品总金额：</td>
                <td class="fw-bold">¥<fmt:formatNumber value="${requestScope.order.totalAmount}" pattern="#,##0.00"/></td>
              </tr>
              </tfoot>
            </table>
          </div>

          <!-- 操作按钮 -->
          <div class="d-flex justify-content-end mt-4">
            <c:if test="${requestScope.order.status == 1}">
              <button class="btn btn-primary me-2 ship-btn" data-order-id="${requestScope.order.id}">
                <i class="fas fa-truck me-1"></i>确认发货
              </button>
            </c:if>
            <button class="btn btn-outline-secondary me-2" onclick="window.print()">
              <i class="fas fa-print me-1"></i>打印订单
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</main>

<!-- 引入页脚 -->
<jsp:include page="common/footer.jsp"/>

<!-- JavaScript部分 -->
<script src="js/orderDetail.js">

</script>

<!-- 添加到CSS部分 -->
<style>
  .toast {
    transition: opacity 0.3s ease;
    opacity: 0;
  }
  .toast.show {
    opacity: 1;
  }
  .bg-success {
    background-color: var(--bs-success) !important;
  }
  .bg-danger {
    background-color: var(--bs-danger) !important;
  }
</style>

</body>
</html>

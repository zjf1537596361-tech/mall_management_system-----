<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
            --primary: #000000;
            --primary-hover: #333333;
            --text-primary: #1a1a1a;
            --text-secondary: #666666;
            --text-muted: #999999;
            --bg-body: #f5f5f5;
            --border-color: #e8e8e8;
            --border-light: #f0f0f0;
            --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.04);
            --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.06);
            --radius: 8px;
            --radius-lg: 12px;
            --transition: all 0.2s ease;
        }
        body {
            padding-top: 56px;
            background-color: var(--bg-body);
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
            color: var(--text-primary);
            -webkit-font-smoothing: antialiased;
        }
        .dashboard-card {
            transition: var(--transition);
            border-radius: var(--radius-lg);
            overflow: hidden;
            height: 100%;
            border: 1px solid var(--border-color);
            background: white;
        }
        .dashboard-card:hover {
            box-shadow: var(--shadow-md);
        }
        .card-icon {
            font-size: 2rem;
            margin-bottom: 0.75rem;
            color: var(--text-secondary);
        }
        .stat-card {
            border-left: 3px solid var(--primary);
            border-radius: var(--radius);
        }
        .order-status-badge {
            font-size: 0.75rem;
            padding: 0.3em 0.6em;
            font-weight: 500;
            border-radius: 3px;
        }
        .product-img {
            width: 56px;
            height: 56px;
            object-fit: cover;
            border-radius: var(--radius);
            border: 1px solid var(--border-color);
        }
        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            object-fit: cover;
        }
        .welcome-card {
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            background: white;
        }
        .table th {
            font-weight: 600;
            color: var(--text-primary);
            background: #fafafa;
            border-bottom: 1px solid var(--border-color);
            font-size: 0.85rem;
        }
        .table td {
            border-color: var(--border-light);
            vertical-align: middle;
        }
        .badge {
            font-weight: 500;
            border-radius: 3px;
        }
        .badge.bg-primary { background: var(--primary) !important; }
        .badge.bg-success { background: #333 !important; }
        .badge.bg-warning { background: #666 !important; color: white; }
        .badge.bg-info { background: #999 !important; color: white; }
        .badge.bg-secondary { background: #ccc !important; color: #666; }
        .nav-pills .nav-link.active {
            background-color: var(--primary);
        }
        .nav-pills .nav-link {
            color: var(--text-secondary);
        }
        .nav-pills .nav-link:hover {
            color: var(--text-primary);
        }
        .search-box {
            max-width: 300px;
        }
        .card {
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            background: white;
        }
        .card-header {
            background: white;
            border-bottom: 1px solid var(--border-light);
        }
        .card-header h5 {
            font-weight: 600;
            color: var(--text-primary);
        }
        .btn {
            border-radius: var(--radius);
            font-weight: 500;
            font-size: 0.85rem;
        }
        .btn-primary {
            background: var(--primary);
            border: 1px solid var(--primary);
            color: white;
        }
        .btn-primary:hover {
            background: var(--primary-hover);
            border-color: var(--primary-hover);
        }
        .btn-outline-primary {
            border: 1px solid var(--border-color);
            color: var(--text-primary);
        }
        .btn-outline-primary:hover {
            border-color: var(--primary);
            color: var(--primary);
            background: transparent;
        }
        .form-control, .form-select {
            border-radius: var(--radius);
            border: 1px solid var(--border-color);
            font-size: 0.9rem;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 2px rgba(0, 0, 0, 0.06);
        }
        h3, h4, h5 {
            color: var(--text-primary);
        }
        .text-muted {
            color: var(--text-muted) !important;
        }
        .text-primary {
            color: var(--primary) !important;
        }
    </style>
</head>
<body>
<!-- 引入导航栏 -->
<jsp:include page="common/header.jsp">
    <jsp:param name="activeTab" value="dashboard"/>
</jsp:include>

<main class="container mt-4">
    <!-- 欢迎信息和快速统计 -->
    <div class="row mb-4">
        <div class="col-md-8">
            <div class="card welcome-card">
                <div class="card-body">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h3 class="mb-2">欢迎回来，${sessionScope.user.username}！</h3>
                            <p class="text-muted mb-0">今天是 <span id="currentDate" class="fw-bold"></span>，您有 <span class="text-primary fw-bold">${requestScope.pendingOrders}</span> 个待处理订单</p>
                        </div>
                        <div class="col-md-4 text-center">
                            <img src="../images/sales-dashboard.png" alt="工作台" class="img-fluid" style="max-height: 100px;">
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="row g-3">
                <div class="col-6">
                    <div class="card stat-card h-100">
                        <div class="card-body py-3">
                            <div class="d-flex align-items-center">
                                <div class="bg-primary bg-opacity-10 p-3 rounded me-3">
                                    <i class="fas fa-box-open text-primary"></i>
                                </div>
                                <div>
                                    <h6 class="card-subtitle mb-1 text-muted">上架商品</h6>
                                    <h4 class="card-title mb-0">${requestScope.onSaleProducts}</h4>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-6">
                    <div class="card stat-card h-100">
                        <div class="card-body py-3">
                            <div class="d-flex align-items-center">
                                <div class="bg-secondary bg-opacity-10 p-3 rounded me-3">
                                    <i class="fas fa-box text-secondary"></i>
                                </div>
                                <div>
                                    <h6 class="card-subtitle mb-1 text-muted">下架商品</h6>
                                    <h4 class="card-title mb-0">${requestScope.offSaleProducts}</h4>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-12">
                    <div class="card stat-card">
                        <div class="card-body py-3">
                            <div class="d-flex align-items-center">
                                <div class="bg-primary bg-opacity-10 p-3 rounded me-3">
                                    <i class="fas fa-yen-sign text-primary"></i>
                                </div>
                                <div>
                                    <h6 class="card-subtitle mb-1 text-muted">本月销售额</h6>
                                    <h4 class="card-title mb-0">¥${requestScope.totalSales}</h4>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 最近订单和我的商品 -->
    <div class="row">
        <!-- 最近订单 -->
        <div class="col-lg-8 mb-4">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center bg-white">
                    <h5 class="mb-0"><i class="fas fa-clipboard-list me-2 text-primary"></i>最近订单</h5>
                    <div>
                        <a href="orderManage" class="btn btn-sm btn-outline-primary">查看全部</a>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                            <tr>
                                <th width="120">订单号</th>
                                <th width="100">客户ID</th>
                                <th width="100">金额</th>
                                <th width="100">状态</th>
                                <th width="120">日期</th>
                                <th width="140">操作</th> <!-- 增加宽度以适应新按钮 -->
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${requestScope.recentOrders}" var="order">
                                <tr>
                                    <td class="fw-bold">#${order.id}</td>
                                    <td>${order.userId}</td>
                                    <td class="fw-bold">¥${order.totalAmount}</td>
                                    <td>
                                <span class="badge
                                    ${order.status == 0 ? 'bg-secondary' :
                                      order.status == 1 ? 'bg-warning' :
                                      order.status == 2 ? 'bg-info' :
                                      order.status == 3 ? 'bg-success' : 'bg-danger'}
                                    order-status-badge">
                                        ${order.status == 0 ? '未支付' :
                                                order.status == 1 ? '已支付' :
                                                        order.status == 2 ? '已发货' :
                                                                order.status == 3 ? '已完成' : '已取消'}
                                </span>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${order.createDate}" pattern="yyyy-MM-dd"/>
                                    </td>
                                    <td>
                                        <div class="d-flex">
                                            <a href="orderDetail?id=${order.id}"
                                               class="btn btn-sm btn-outline-primary me-2"
                                               data-bs-toggle="tooltip"
                                               title="查看订单详情">
                                                <i class="fas fa-info-circle me-1"></i>详情
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty requestScope.recentOrders}">
                                <tr>
                                    <td colspan="6" class="text-center py-4 text-muted">
                                        <i class="fas fa-inbox fa-2x mb-2"></i>
                                        <p class="mb-0">暂无最近订单</p>
                                    </td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- 我的商品 -->
        <div class="col-lg-4 mb-4">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center bg-white">
                    <h5 class="mb-0"><i class="fas fa-box-open me-2 text-primary"></i>我的商品</h5>
                    <div>
                        <a href="product" class="btn btn-sm btn-outline-primary">管理全部</a>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                            <tr>
                                <th>商品</th>
                                <th width="80">状态</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${requestScope.myProducts}" var="product">
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div>
                                                <div class="fw-medium">${product.name}</div>
                                                <small class="text-muted">¥${product.price} · 库存 ${product.stock}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                            <span class="badge ${product.status == 1 ? 'bg-success' : 'bg-secondary'} order-status-badge">
                                                    ${product.status == 1 ? '上架' : '下架'}
                                            </span>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty requestScope.myProducts}">
                                <tr>
                                    <td colspan="3" class="text-center py-4 text-muted">
                                        <i class="fas fa-box-open fa-2x mb-2"></i>
                                        <p class="mb-0">暂无商品</p>
                                        <a href="addProduct" class="btn btn-sm btn-primary mt-2">添加商品</a>
                                    </td>
                                </tr>
                            </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- 引入页脚 -->
<jsp:include page="common/footer.jsp"/>

<!-- Bootstrap 5.1.3 JS Bundle with Popper -->
<script src="../bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>

<!-- 自定义JS -->
<script>
    // 显示当前日期
    document.addEventListener('DOMContentLoaded', function() {
        const now = new Date();
        const options = { year: 'numeric', month: 'long', day: 'numeric', weekday: 'long' };
        document.getElementById('currentDate').textContent = now.toLocaleDateString('zh-CN', options);

    });

    // 实时通知功能
    function checkNewOrders() {
        fetch('checkNewOrders')
            .then(response => response.json())
            .then(data => {
                if(data.count > 0) {
                    showNotification('您有 ' + data.count + ' 个新订单待处理', 'orderManage');
                }
                setTimeout(checkNewOrders, 30000); // 每30秒检查一次
            });
    }

    function showNotification(message, url) {
        // 检查浏览器是否支持通知
        if (!("Notification" in window)) {
            console.log("此浏览器不支持桌面通知");
            return;
        }

        // 检查是否已授予权限
        if (Notification.permission === "granted") {
            createNotification(message, url);
        } else if (Notification.permission !== "denied") {
            Notification.requestPermission().then(permission => {
                if (permission === "granted") {
                    createNotification(message, url);
                }
            });
        }
    }

    function createNotification(message, url) {
        const notification = new Notification("商城管理系统通知", {
            body: message,
            icon: "../images/notification-icon.png"
        });

        notification.onclick = function() {
            window.open(url);
            notification.close();
        };
    }

    // 页面加载完成后开始检查新订单
    window.addEventListener('load', function() {
        checkNewOrders();
    });
</script>
</body>
</html>

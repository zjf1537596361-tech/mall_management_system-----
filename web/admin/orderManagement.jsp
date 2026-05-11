<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单管理 - 商城管理系统</title>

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
        .order-status-badge {
            font-size: 0.75rem;
            padding: 0.3em 0.6em;
            font-weight: 500;
            border-radius: 3px;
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
        .badge.bg-danger { background: var(--primary) !important; }
        .search-box {
            max-width: 300px;
        }
        .card {
            border: 1px solid var(--border-color);
            border-radius: var(--radius-lg);
            background: white;
        }
        .card-header {
            background-color: white;
            border-bottom: 1px solid var(--border-light);
        }
        .card-header h4 {
            font-weight: 600;
            color: var(--text-primary);
        }
        .empty-state {
            padding: 3rem 0;
            text-align: center;
        }
        .empty-state i {
            font-size: 2.5rem;
            color: #ccc;
            margin-bottom: 1rem;
        }
        .action-btn {
            width: 30px;
            height: 30px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: var(--radius);
            transition: var(--transition);
            border: 1px solid var(--border-color);
            color: var(--text-secondary);
        }
        .action-btn:hover {
            border-color: var(--primary);
            color: var(--primary);
            background: transparent;
        }
        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            object-fit: cover;
        }
        .stat-card {
            border-left: 3px solid var(--primary);
            border-radius: var(--radius);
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
        .btn-outline-danger {
            border: 1px solid var(--border-color);
            color: var(--text-secondary);
        }
        .btn-outline-danger:hover {
            border-color: #999;
            color: var(--text-primary);
        }
        .btn-outline-warning {
            border: 1px solid var(--border-color);
            color: var(--text-secondary);
        }
        .btn-outline-warning:hover {
            border-color: #999;
            color: var(--text-primary);
        }
        .btn-outline-secondary {
            border: 1px solid var(--border-color);
            color: var(--text-secondary);
        }
        .btn-outline-secondary:hover {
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
        .pagination .page-link {
            border: 1px solid var(--border-color);
            margin: 0 2px;
            border-radius: var(--radius);
            color: var(--text-secondary);
            transition: var(--transition);
            font-size: 0.85rem;
        }
        .pagination .page-link:hover {
            background: #f5f5f5;
            color: var(--text-primary);
        }
        .pagination .page-item.active .page-link {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }
        .modal-content {
            border: none;
            border-radius: var(--radius-lg);
            box-shadow: 0 8px 32px rgba(0,0,0,0.12);
        }
        .modal-header {
            border-bottom: 1px solid var(--border-light);
        }
        .modal-footer {
            border-top: 1px solid var(--border-light);
        }
        h4, h5, h6 {
            color: var(--text-primary);
        }
        .text-muted {
            color: var(--text-muted) !important;
        }
        .text-primary {
            color: var(--primary) !important;
        }
        .text-warning {
            color: #666 !important;
        }
        .text-info {
            color: #999 !important;
        }
        .text-success {
            color: #333 !important;
        }
        .bg-primary { background-color: var(--primary) !important; }
    </style>
</head>
<body>
<!-- 引入导航栏 -->
<jsp:include page="common/header.jsp">
    <jsp:param name="activeTab" value="orders"/>
</jsp:include>

<main class="container mt-4">
    <!-- 订单统计卡片 -->
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card stat-card">
                <div class="card-body py-3">
                    <div class="d-flex align-items-center">
                        <div class="bg-primary bg-opacity-10 p-3 rounded me-3">
                            <i class="fas fa-clipboard-list text-primary"></i>
                        </div>
                        <div>
                            <h6 class="card-subtitle mb-1 text-muted">总订单数</h6>
                            <h4 class="card-title mb-0">${requestScope.totalOrders}</h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card">
                <div class="card-body py-3">
                    <div class="d-flex align-items-center">
                        <div class="bg-primary bg-opacity-10 p-3 rounded me-3">
                            <i class="fas fa-money-bill-wave text-primary"></i>
                        </div>
                        <div>
                            <h6 class="card-subtitle mb-1 text-muted">待支付订单</h6>
                            <h4 class="card-title mb-0">${requestScope.pendingPaymentOrders}</h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card">
                <div class="card-body py-3">
                    <div class="d-flex align-items-center">
                        <div class="bg-primary bg-opacity-10 p-3 rounded me-3">
                            <i class="fas fa-truck text-primary"></i>
                        </div>
                        <div>
                            <h6 class="card-subtitle mb-1 text-muted">待发货订单</h6>
                            <h4 class="card-title mb-0">${requestScope.pendingShipmentOrders}</h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card stat-card">
                <div class="card-body py-3">
                    <div class="d-flex align-items-center">
                        <div class="bg-primary bg-opacity-10 p-3 rounded me-3">
                            <i class="fas fa-yen-sign text-primary"></i>
                        </div>
                        <div>
                            <h6 class="card-subtitle mb-1 text-muted">今日销售额</h6>
                            <h4 class="card-title mb-0">¥<fmt:formatNumber value="${requestScope.todaySales}" pattern="#,##0.00"/></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 订单列表 -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4 class="mb-0"><i class="fas fa-clipboard-list me-2 text-primary"></i>订单列表</h4>
                    <div class="d-flex">
                        <div class="input-group search-box me-2">
                            <input type="text" class="form-control" placeholder="搜索订单号..." id="searchInput" value="${param.keyword}">
                            <button class="btn btn-outline-secondary" type="button" id="searchBtn">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                        <select class="form-select" id="statusFilter" style="width: auto;">
                            <option value="">全部状态</option>
                            <option value="0" ${param.status == '0' ? 'selected' : ''}>未支付</option>
                            <option value="1" ${param.status == '1' ? 'selected' : ''}>已支付</option>
                            <option value="2" ${param.status == '2' ? 'selected' : ''}>已发货</option>
                            <option value="3" ${param.status == '3' ? 'selected' : ''}>已完成</option>
                            <option value="4" ${param.status == '4' ? 'selected' : ''}>已取消</option>
                        </select>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                            <tr>
                                <th width="150">订单号</th>
                                <th width="120">客户ID</th>
                                <th width="100">金额</th>
                                <th width="120">状态</th>
                                <th width="150">创建时间</th>
                                <th width="140">操作</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${requestScope.pageInfo.list}" var="order">
                                <tr>
                                    <td class="fw-bold">#${order.id}</td>
                                    <td>${order.userId}</td>
                                    <td class="fw-bold">¥<fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00"/></td>
                                    <td>
                                            <span class="badge
                                                ${order.status == 0 ? 'bg-secondary' :
                                                  order.status == 1 ? 'bg-primary' :
                                                  order.status == 2 ? 'bg-secondary' :
                                                  order.status == 3 ? 'bg-primary' : 'bg-secondary'}
                                                order-status-badge">
                                                    ${order.status == 0 ? '未支付' :
                                                            order.status == 1 ? '已支付' :
                                                                    order.status == 2 ? '已发货' :
                                                                            order.status == 3 ? '已完成' : '已取消'}
                                            </span>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${order.createDate}" pattern="yyyy-MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <div class="d-flex">
                                            <a href="orderDetail?id=${order.id}"
                                               class="btn btn-sm btn-outline-primary me-2"
                                               data-bs-toggle="tooltip"
                                               title="查看订单详情">
                                                <i class="fas fa-info-circle"></i>
                                            </a>
                                            <c:if test="${order.status == 1}">
                                                <button class="btn btn-sm btn-outline-warning me-2 ship-btn"
                                                        data-order-id="${order.id}"
                                                        data-bs-toggle="tooltip"
                                                        title="标记为已发货">
                                                    <i class="fas fa-truck"></i>
                                                </button>
                                            </c:if>
                                            <c:if test="${order.status == 0}">
                                                <button class="btn btn-sm btn-outline-danger cancel-btn"
                                                        data-order-id="${order.id}"
                                                        data-bs-toggle="tooltip"
                                                        title="取消订单">
                                                    <i class="fas fa-times"></i>
                                                </button>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty requestScope.pageInfo.list}">
                                <tr>
                                    <td colspan="6" class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <p class="text-muted mb-0">暂无订单数据</p>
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

    <!-- 分页部分 -->
    <c:if test="${not empty requestScope.pageInfo.list}">
        <div class="row">
            <div class="col-12">
                <nav aria-label="Page navigation">
                    <ul class="pagination pagination-sm justify-content-center">
                        <c:if test="${requestScope.pageInfo.pageNum > 1}">
                            <li class="page-item">
                                <a class="page-link" href="orderManage?page=${requestScope.pageInfo.pageNum-1}&status=${param.status}&keyword=${param.keyword}" aria-label="Previous">
                                    <span aria-hidden="true">&laquo;</span>
                                </a>
                            </li>
                        </c:if>

                        <c:forEach begin="1" end="${requestScope.pageInfo.pages}" var="pageNum">
                            <li class="page-item ${requestScope.pageInfo.pageNum == pageNum ? 'active' : ''}">
                                <a class="page-link" href="orderManage?page=${pageNum}&status=${param.status}&keyword=${param.keyword}">${pageNum}</a>
                            </li>
                        </c:forEach>

                        <c:if test="${requestScope.pageInfo.pageNum < requestScope.pageInfo.pages}">
                            <li class="page-item">
                                <a class="page-link" href="orderManage?page=${requestScope.pageInfo.pageNum+1}&status=${param.status}&keyword=${param.keyword}" aria-label="Next">
                                    <span aria-hidden="true">&raquo;</span>
                                </a>
                            </li>
                        </c:if>
                    </ul>
                </nav>
            </div>
        </div>
    </c:if>
</main>

<!-- 发货确认模态框 -->
<div class="modal fade" id="shipModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-sm">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">确认发货</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>确定要将订单 <span id="shipOrderId" class="fw-bold"></span> 标记为已发货吗？</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-primary btn-sm" id="confirmShip">确认发货</button>
            </div>
        </div>
    </div>
</div>

<!-- 取消订单确认模态框 -->
<div class="modal fade" id="cancelModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-sm">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">确认取消</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>确定要取消订单 <span id="cancelOrderId" class="fw-bold"></span> 吗？</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
                <button type="button" class="btn btn-danger btn-sm" id="confirmCancel">确认取消</button>
            </div>
        </div>
    </div>
</div>

<!-- 引入页脚 -->
<jsp:include page="common/footer.jsp"/>

<!-- Bootstrap 5.1.3 JS Bundle with Popper -->
<script src="../bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>

<!-- 自定义JS -->
<script>
    // 搜索功能
    document.getElementById('searchBtn').addEventListener('click', function() {
        const keyword = document.getElementById('searchInput').value.trim();
        const status = document.getElementById('statusFilter').value;
        window.location.href = 'orderManage?keyword=' + encodeURIComponent(keyword) + '&status=' + status;
    });

    // 状态筛选
    document.getElementById('statusFilter').addEventListener('change', function() {
        const keyword = document.getElementById('searchInput').value.trim();
        const status = this.value;
        window.location.href = 'orderManage?keyword=' + encodeURIComponent(keyword) + '&status=' + status;
    });

    // 发货按钮点击事件
    document.addEventListener('click', function(e) {
        if (e.target.closest('.ship-btn')) {
            const btn = e.target.closest('.ship-btn');
            const orderId = btn.getAttribute('data-order-id');

            // 设置模态框中的订单号
            document.getElementById('shipOrderId').textContent = '#' + orderId;

            // 显示发货确认模态框
            const modal = new bootstrap.Modal(document.getElementById('shipModal'));
            modal.show();

            // 确认发货按钮事件
            document.getElementById('confirmShip').onclick = function() {
                modal.hide();

                // 显示加载状态
                const originalText = btn.innerHTML;
                btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
                btn.disabled = true;

                // 发送发货请求
                fetch('orderManage?action=ship&id=' + orderId, {
                    method: 'POST'
                })
                    .then(response => {
                        if (!response.ok) {
                            throw new Error('Network response was not ok');
                        }
                        return response.json();
                    })
                    .then(data => {
                        if (data.success) {
                            alert('订单 #' + orderId + ' 已成功标记为已发货！');
                            location.reload();
                        } else {
                            throw new Error(data.message || '发货操作失败');
                        }
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        alert(error.message || '发货请求失败，请稍后重试');
                        btn.innerHTML = originalText;
                        btn.disabled = false;
                    });
            };
        }
    });

    // 取消订单按钮点击事件
    document.addEventListener('click', function(e) {
        if (e.target.closest('.cancel-btn')) {
            const btn = e.target.closest('.cancel-btn');
            const orderId = btn.getAttribute('data-order-id');

            // 设置模态框中的订单号
            document.getElementById('cancelOrderId').textContent = '#' + orderId;

            // 显示取消确认模态框
            const modal = new bootstrap.Modal(document.getElementById('cancelModal'));
            modal.show();

            // 确认取消按钮事件
            document.getElementById('confirmCancel').onclick = function() {
                modal.hide();

                // 显示加载状态
                const originalText = btn.innerHTML;
                btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
                btn.disabled = true;

                // 发送取消请求
                fetch('orderManage?action=cancel&id=' + orderId, {
                    method: 'POST'
                })
                    .then(response => {
                        if (!response.ok) {
                            throw new Error('Network response was not ok');
                        }
                        return response.json();
                    })
                    .then(data => {
                        if (data.success) {
                            alert('订单 #' + orderId + ' 已成功取消！');
                            location.reload();
                        } else {
                            throw new Error(data.message || '取消操作失败');
                        }
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        alert(error.message || '取消请求失败，请稍后重试');
                        btn.innerHTML = originalText;
                        btn.disabled = false;
                    });
            };
        }
    });

    // 初始化工具提示
    document.addEventListener('DOMContentLoaded', function() {
        const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    });
</script>
</body>
</html>

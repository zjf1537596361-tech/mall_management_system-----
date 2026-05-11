<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="我的订单" scope="request"/>

<jsp:include page="common/header.jsp"/>

<!-- 面包屑导航 -->
<nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="home">首页</a></li>
        <li class="breadcrumb-item active" aria-current="page">我的订单</li>
    </ol>
</nav>

<!-- 订单列表 -->
<div class="card mb-4">
    <div class="card-header d-flex justify-content-between align-items-center">
        <h5 class="mb-0">我的订单</h5>
        <div class="text-muted">
            共 ${requestScope.totalCount} 条订单记录
        </div>
    </div>

    <div class="card-body">
        <c:if test="${empty requestScope.orderList}">
            <div class="alert alert-info">您还没有任何订单</div>
        </c:if>

        <c:forEach items="${requestScope.orderList}" var="orderMap">
            <div class="order-card border rounded mb-3">
                <div class="order-header p-3 bg-light d-flex justify-content-between align-items-center">
                    <div>
                        <span class="fw-bold me-3">订单编号: ${orderMap.order.id}</span>
                        <span class="text-muted me-3">
                            <fmt:formatDate value="${orderMap.order.createDate}" pattern="yyyy-MM-dd HH:mm:ss" />
                        </span>
                        <span class="badge ${orderMap.order.status == 0 ? 'bg-secondary' :
                                          orderMap.order.status == 1 ? 'bg-primary' :
                                          orderMap.order.status == 2 ? 'bg-secondary' :
                                          orderMap.order.status == 3 ? 'bg-primary' : 'bg-secondary'}">
                            <c:choose>
                                <c:when test="${orderMap.order.status == 0}">待支付</c:when>
                                <c:when test="${orderMap.order.status == 1}">已支付</c:when>
                                <c:when test="${orderMap.order.status == 2}">已发货</c:when>
                                <c:when test="${orderMap.order.status == 3}">已完成</c:when>
                                <c:when test="${orderMap.order.status == 4}">已取消</c:when>
                            </c:choose>
                        </span>
                    </div>
                    <div class="fw-bold">
                        订单总金额: ¥<fmt:formatNumber value="${orderMap.order.totalAmount}" pattern="#,##0.00" />
                    </div>
                </div>

                <div class="order-body p-3">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                            <tr>
                                <th width="35%">商品名称</th>
                                <th width="15%">单价</th>
                                <th width="15%">数量</th>
                                <th width="20%">小计</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${orderMap.items}" var="itemMap">
                                <tr>
                                    <td>${itemMap.product.name}</td>
                                    <td>¥<fmt:formatNumber value="${itemMap.item.unitPrice}" pattern="#,##0.00" /></td>
                                    <td>${itemMap.item.quantity}</td>
                                    <td>¥<fmt:formatNumber value="${itemMap.item.unitPrice * itemMap.item.quantity}" pattern="#,##0.00" /></td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="order-footer p-3 bg-light d-flex justify-content-end">
                    <c:if test="${orderMap.order.status == 0}">
                        <button class="btn btn-primary me-2 pay-btn" data-order-id="${orderMap.order.id}">
                            <i class="fas fa-credit-card me-1"></i> 立即支付
                        </button>
                    </c:if>
                    <c:if test="${orderMap.order.status == 1}">
                        <button class="btn btn-outline-danger me-2 cancel-btn" data-order-id="${orderMap.order.id}">
                            <i class="fas fa-times-circle me-1"></i> 取消订单
                        </button>
                    </c:if>
                    <c:if test="${orderMap.order.status == 2}">
                        <button class="btn btn-success confirm-btn" data-order-id="${orderMap.order.id}">
                            <i class="fas fa-check-circle me-1"></i> 确认收货
                        </button>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- 分页控件 -->
    <c:if test="${requestScope.totalPages > 1}">
        <div class="card-footer">
            <nav aria-label="Page navigation">
                <ul class="pagination justify-content-center mb-0">
                    <li class="page-item ${requestScope.currentPage == 1 ? 'disabled' : ''}">
                        <a class="page-link" href="orderList?page=${requestScope.currentPage - 1}" aria-label="Previous">
                            <span aria-hidden="true">&laquo;</span>
                        </a>
                    </li>

                    <c:forEach begin="1" end="${requestScope.totalPages}" var="i">
                        <c:choose>
                            <c:when test="${i == requestScope.currentPage}">
                                <li class="page-item active"><span class="page-link">${i}</span></li>
                            </c:when>
                            <c:otherwise>
                                <li class="page-item"><a class="page-link" href="orderList?page=${i}">${i}</a></li>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>

                    <li class="page-item ${requestScope.currentPage == requestScope.totalPages ? 'disabled' : ''}">
                        <a class="page-link" href="orderList?page=${requestScope.currentPage + 1}" aria-label="Next">
                            <span aria-hidden="true">&raquo;</span>
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
    </c:if>
</div>

<!-- 支付模态框 -->
<div class="modal fade" id="paymentModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">微信支付</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <p>请使用微信扫描二维码完成支付</p>
                <img id="paymentQrCode" src="" alt="支付二维码" class="img-fluid mb-3">
                <p></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-success" id="completePayment">
                    <i class="fas fa-check-circle me-1"></i> 完成支付
                </button>
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times-circle me-1"></i> 放弃支付
                </button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>

<style>
    .order-card {
        border: 1px solid var(--border-color);
        border-radius: var(--radius-lg);
        transition: var(--transition);
        overflow: hidden;
    }
    .order-card:hover {
        box-shadow: var(--shadow-md);
    }
    .order-header {
        background: #fafafa !important;
        border-bottom: 1px solid var(--border-light);
    }
    .order-header .fw-bold {
        font-size: 0.85rem;
        color: var(--text-primary);
    }
    .order-header .badge {
        font-size: 0.75rem;
        padding: 0.35em 0.7em;
        border-radius: 3px;
    }
    .order-body .table {
        margin-bottom: 0;
    }
    .order-body .table th {
        font-weight: 600;
        color: var(--text-primary);
        background: #fafafa;
        border-bottom: 1px solid var(--border-color);
        font-size: 0.85rem;
    }
    .order-body .table td {
        vertical-align: middle;
        padding: 0.75rem;
        border-color: var(--border-light);
    }
    .order-body .table-hover tbody tr:hover {
        background: #fafafa;
    }
    .order-footer {
        background: #fafafa !important;
        border-top: 1px solid var(--border-light);
        gap: 8px;
    }
    .order-footer .btn {
        border-radius: var(--radius);
        font-weight: 500;
        font-size: 0.85rem;
    }
    .card .card-header h5 {
        font-weight: 600;
        color: var(--text-primary);
    }
    .card .card-header h5::before {
        content: '';
        display: inline-block;
        width: 3px;
        height: 16px;
        background: var(--primary);
        margin-right: 10px;
        vertical-align: middle;
    }
    .alert.alert-info {
        background: #fafafa;
        color: var(--text-secondary);
        border: 1px solid var(--border-color);
        border-radius: var(--radius);
    }
    .pay-btn {
        background: var(--primary);
        border: 1px solid var(--primary);
        color: white;
    }
    .pay-btn:hover {
        background: var(--primary-hover);
        border-color: var(--primary-hover);
    }
    .cancel-btn {
        border: 1px solid var(--border-color);
        color: var(--text-secondary);
    }
    .cancel-btn:hover {
        border-color: #999;
        color: var(--text-primary);
    }
</style>

<script src="js/cartList.js"></script>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="pageTitle" value="我的购物车" scope="request"/>
<jsp:include page="common/header.jsp"/>

<!-- 面包屑导航 -->
<nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="home">首页</a></li>
        <li class="breadcrumb-item active" aria-current="page">购物车</li>
    </ol>
</nav>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-8">
            <h4><i class="fas fa-shopping-cart me-2"></i>我的购物车</h4>

            <c:choose>
                <c:when test="${empty requestScope.cartItems}">
                    <div class="empty-cart text-center py-5">
                        <div class="empty-cart-icon mb-4">
                            <i class="fas fa-shopping-cart"></i>
                        </div>
                        <h5 class="text-muted mb-3">您的购物车是空的</h5>
                        <p class="text-muted mb-4">快去挑选心仪的商品吧！</p>
                        <a href="home" class="btn btn-primary btn-lg px-5">
                            <i class="fas fa-arrow-left me-2"></i>去购物
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive mt-4">
                        <table class="table table-hover">
                            <thead class="table-light">
                            <tr>
                                <th width="40%">商品信息</th>
                                <th width="15%">单价</th>
                                <th width="20%">数量</th>
                                <th width="15%">小计</th>
                                <th width="10%">操作</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach items="${requestScope.cartItems}" var="item" varStatus="status">
                                <c:set var="product" value="${requestScope.products[status.index]}"/>
                                <tr data-cart-item-id="${item.id}">
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="me-3 position-relative">
                                                <c:choose>
                                                    <c:when test="${not empty product.imageUrl}">
                                                        <img src="${pageContext.request.contextPath}${product.imageUrl}" alt="${product.name}" class="img-fluid rounded" onerror="this.src='${pageContext.request.contextPath}/images/default-product.png'">
                                                    </c:when>
                                                    <c:otherwise>
                                                        <img src="${pageContext.request.contextPath}/images/default-product.png" alt="默认图片" class="img-fluid rounded">
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div>
                                                <h6 class="mb-1">${product.name}</h6>
                                                <small class="text-muted">${product.categoryId == "C1" ? "电子产品" :
                                                        product.categoryId == "C2" ? "服装" :
                                                                product.categoryId == "C3" ? "图书" : "家具用品"}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>¥<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/></td>
                                    <td>
                                        <div class="input-group input-group-sm" style="width: 120px;">
                                            <button class="btn btn-outline-secondary quantity-minus" type="button">-</button>
                                            <input type="number" class="form-control text-center quantity-input"
                                                   value="${item.quantity}" min="1" max="${product.stock}"
                                                   data-product-id="${product.id}" data-cart-item-id="${item.id}">
                                            <button class="btn btn-outline-secondary quantity-plus" type="button">+</button>
                                        </div>
                                        <small class="text-muted d-block mt-1">库存: ${product.stock}</small>
                                    </td>
                                    <td class="subtotal">¥<fmt:formatNumber value="${product.price * item.quantity}" pattern="#,##0.00"/></td>
                                    <td>
                                        <button class="btn btn-sm btn-outline-danger delete-item"
                                                data-cart-item-id="${item.id}">
                                            <i class="fas fa-trash-alt"></i>
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- 分页控件 -->
                    <c:if test="${requestScope.totalPages > 1}">
                        <nav aria-label="Page navigation" class="mt-4">
                            <ul class="pagination justify-content-center">
                                <li class="page-item ${requestScope.currentPage == 1 ? 'disabled' : ''}">
                                    <a class="page-link" href="cart?page=${requestScope.currentPage - 1}" aria-label="Previous">
                                        <span aria-hidden="true">&laquo;</span>
                                    </a>
                                </li>
                                <c:forEach begin="1" end="${requestScope.totalPages}" var="i">
                                    <c:choose>
                                        <c:when test="${i == requestScope.currentPage}">
                                            <li class="page-item active"><span class="page-link">${i}</span></li>
                                        </c:when>
                                        <c:otherwise>
                                            <li class="page-item"><a class="page-link" href="cart?page=${i}">${i}</a></li>
                                        </c:otherwise>
                                    </c:choose>
                                </c:forEach>
                                <li class="page-item ${requestScope.currentPage == requestScope.totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="cart?page=${requestScope.currentPage + 1}" aria-label="Next">
                                        <span aria-hidden="true">&raquo;</span>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-light">
                    <h5 class="mb-0">订单摘要</h5>
                </div>
                <div class="card-body">
                    <div class="d-flex justify-content-between mb-2">
                        <span>商品总数</span>
                        <span>${requestScope.totalItems} 件</span>
                    </div>
                    <div class="d-flex justify-content-between mb-3">
                        <span>总金额</span>
                        <span class="text-primary fw-bold">¥<fmt:formatNumber value="${requestScope.totalAmount}" pattern="#,##0.00"/></span>
                    </div>
                    <c:if test="${not empty requestScope.cartItems}">
                        <button class="btn btn-primary w-100" id="checkout-btn">
                            <i class="fas fa-credit-card me-2"></i>去结算
                        </button>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 操作结果模态框 -->
<div class="modal fade" id="operationResultModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="operationResultTitle">操作结果</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="operationResultMessage">
                <!-- 消息内容将通过JavaScript动态填充 -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>

<style>
    .empty-cart {
        background: white;
        border: 1px solid var(--border-color);
        border-radius: var(--radius-lg);
    }
    .empty-cart-icon i {
        font-size: 4rem;
        color: #ccc;
        background: #f5f5f5;
        padding: 1.5rem;
        border-radius: 50%;
    }
    .table-responsive .table {
        margin-bottom: 0;
    }
    .table-responsive .table th {
        font-weight: 600;
        color: var(--text-primary);
        background: #fafafa;
        border-bottom: 1px solid var(--border-color);
        font-size: 0.85rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    .table-responsive .table td {
        vertical-align: middle;
        padding: 1rem 0.75rem;
        border-color: var(--border-light);
    }
    .table-responsive .table-hover tbody tr {
        transition: var(--transition);
    }
    .table-responsive .table-hover tbody tr:hover {
        background: #fafafa;
    }
    .table-responsive .img-fluid.rounded {
        width: 72px;
        height: 72px;
        object-fit: cover;
        border-radius: var(--radius) !important;
        border: 1px solid var(--border-light);
    }
    .input-group.input-group-sm {
        border-radius: var(--radius);
        overflow: hidden;
        border: 1px solid var(--border-color);
    }
    .input-group.input-group-sm .btn {
        border: none;
        background: #fafafa;
        color: var(--text-secondary);
        font-weight: 600;
    }
    .input-group.input-group-sm .btn:hover {
        background: #f0f0f0;
        color: var(--text-primary);
    }
    .input-group.input-group-sm .form-control {
        border: none;
        border-left: 1px solid var(--border-color);
        border-right: 1px solid var(--border-color);
        font-weight: 600;
    }
    .card.shadow-sm {
        border: 1px solid var(--border-color);
        border-radius: var(--radius-lg);
        box-shadow: none;
        position: sticky;
        top: 80px;
    }
    .card.shadow-sm .card-header {
        background: white;
        border-bottom: 1px solid var(--border-light);
    }
    .card.shadow-sm .card-header h5 {
        font-weight: 600;
        color: var(--text-primary);
    }
    .card.shadow-sm .card-body .text-primary.fw-bold {
        font-size: 1.25rem;
        color: var(--primary) !important;
    }
    .btn-outline-danger {
        border: 1px solid var(--border-color);
        color: var(--text-secondary);
        transition: var(--transition);
    }
    .btn-outline-danger:hover {
        background: #fafafa;
        border-color: #999;
        color: var(--text-primary);
        transform: none;
    }
</style>

<!-- JavaScript -->
<script src="js/cart.js"></script>

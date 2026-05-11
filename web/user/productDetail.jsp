<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="${requestScope.product.name} - 商品详情" scope="request"/>

<jsp:include page="common/header.jsp"/>

<!-- 面包屑导航 -->
<nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="home">首页</a></li>
        <li class="breadcrumb-item active" aria-current="page">${requestScope.product.name}</li>
    </ol>
</nav>

<!-- 商品详情主要内容 -->
<div class="row">
    <!-- 商品图片区域 -->
    <div class="col-md-6">
        <div class="card mb-4">
            <div class="card-body text-center">
                <c:choose>
                    <c:when test="${not empty requestScope.product.imageUrl}">
                        <img id="mainImage" src="${pageContext.request.contextPath}${requestScope.product.imageUrl}" alt="${requestScope.product.name}" class="img-fluid rounded" onerror="this.src='${pageContext.request.contextPath}/images/default-product.png'">
                    </c:when>
                    <c:otherwise>
                        <img id="mainImage" src="${pageContext.request.contextPath}/images/default-product.png" alt="${requestScope.product.name}" class="img-fluid rounded">
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
    
    <!-- 商品信息区域 -->
    <div class="col-md-6">
        <div class="card mb-4">
            <div class="card-body">
                <h2 class="card-title">${requestScope.product.name}</h2>

                <!-- 商品状态 -->
                <div class="mb-3">
                    <span class="badge ${requestScope.product.status == 1 ? 'bg-primary' : 'bg-secondary'}">
                        ${requestScope.product.status == 1 ? '上架中' : '已下架'}
                    </span>
                </div>

                <!-- 价格信息 -->
                <div class="mb-3">
                    <h3 class="text-primary">
                        <fmt:formatNumber value="${requestScope.product.price}" type="currency" pattern="¥#,##0.00"/>
                    </h3>
                </div>

                <!-- 库存信息 -->
                <div class="mb-3">
                    <span class="fw-bold">库存：</span>
                    <span class="text-muted">
                        ${requestScope.product.stock > 0 ? requestScope.product.stock : '缺货'}
                    </span>
                </div>

                <!-- 数量选择 -->
                <div class="mb-3">
                    <span class="fw-bold">数量：</span>
                    <div class="input-group quantity-selector mt-1">
                        <button class="btn btn-outline-secondary qty-minus" type="button">−</button>
                        <input type="number" class="form-control text-center qty-input" value="1" min="1" max="${requestScope.product.stock}" id="quantity">
                        <button class="btn btn-outline-secondary qty-plus" type="button">+</button>
                    </div>
                </div>

                <!-- 操作按钮 -->
                <div class="mb-3">
                    <form action="cart" method="post" id="addToCartForm" onsubmit="return addToCart()">
                        <input type="hidden" name="id" value="${requestScope.product.id}">
                        <input type="hidden" name="type" value="add">
                        <input type="hidden" name="quantity" id="cartQuantity" value="1">
                        <button class="btn btn-primary btn-lg w-100" id="addToCartBtn" ${requestScope.product.status != 1 || requestScope.product.stock <= 0 ? 'disabled' : ''}>
                            <i class="fas fa-shopping-cart me-2"></i>加入购物车
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 商品详情描述 -->
<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h4>商品详情</h4>
            </div>
            <div class="card-body">
                <div class="product-description">
                    ${requestScope.product.description}
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 商品参数 -->
<div class="row mt-4">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h4>商品参数</h4>
            </div>
            <div class="card-body">
                <table class="table table-bordered">
                    <tbody>
                    <tr>
                        <th style="width: 20%;">商品ID</th>
                        <td>${requestScope.product.id}</td>
                    </tr>
                    <tr>
                        <th>商品名称</th>
                        <td>${requestScope.product.name}</td>
                    </tr>
                    <tr>
                        <th>商品价格</th>
                        <td><fmt:formatNumber value="${requestScope.product.price}" type="currency" pattern="¥#,##0.00"/></td>
                    </tr>
                    <tr>
                        <th>库存数量</th>
                        <td>${requestScope.product.stock}</td>
                    </tr>
                    <tr>
                        <th>上架时间</th>
                        <td><fmt:formatDate value="${requestScope.product.createDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                    </tr>
                    <tr>
                        <th>更新时间</th>
                        <td><fmt:formatDate value="${requestScope.product.updateDate}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>

<script SRC="js/productDetail.js">

</script>

<style>
    .product-description {
        line-height: 1.8;
        color: var(--text-secondary);
        font-size: 0.9rem;
    }
    .product-description img {
        max-width: 100%;
        height: auto;
        border-radius: var(--radius);
    }
    .thumb {
        cursor: pointer;
        transition: var(--transition);
        border: 1px solid var(--border-color);
        border-radius: var(--radius);
        padding: 2px;
    }
    .thumb:hover {
        border-color: #999;
    }
    #mainImage {
        max-height: 400px;
        object-fit: contain;
        transition: var(--transition);
        border-radius: var(--radius);
    }
    .card .card-header h4 {
        font-weight: 600;
        font-size: 1rem;
        margin-bottom: 0;
        color: var(--text-primary);
    }
    .card .card-header h4::before {
        content: '';
        display: inline-block;
        width: 3px;
        height: 16px;
        background: var(--primary);
        margin-right: 10px;
        vertical-align: middle;
    }
    .table-bordered {
        border-color: var(--border-color);
        border-radius: var(--radius);
        overflow: hidden;
    }
    .table-bordered th {
        background: #fafafa;
        font-weight: 600;
        color: var(--text-primary);
    }
    .table-bordered td, .table-bordered th {
        padding: 0.75rem 1rem;
        border-color: var(--border-light);
    }
    h2.card-title {
        font-weight: 700;
        color: var(--text-primary);
        font-size: 1.35rem;
    }
    h3.text-primary {
        font-weight: 700;
        color: var(--primary) !important;
    }
    .card.mb-4 {
        overflow: hidden;
    }
    .quantity-selector {
        width: 130px;
        border-radius: var(--radius);
        overflow: hidden;
        border: 1px solid var(--border-color);
    }
    .quantity-selector .btn {
        border: none;
        background: #fafafa;
        color: var(--text-secondary);
        font-weight: 600;
        font-size: 1rem;
        padding: 0.25rem 0.6rem;
    }
    .quantity-selector .btn:hover {
        background: #f0f0f0;
        color: var(--text-primary);
    }
    .quantity-selector .form-control {
        border: none;
        border-left: 1px solid var(--border-color);
        border-right: 1px solid var(--border-color);
        font-weight: 600;
        font-size: 0.9rem;
        padding: 0.25rem 0;
    }
</style>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const qtyInput = document.getElementById('quantity');
        const cartQty = document.getElementById('cartQuantity');
        const minusBtn = document.querySelector('.qty-minus');
        const plusBtn = document.querySelector('.qty-plus');
        const maxStock = parseInt('${requestScope.product.stock}');

        function updateQuantity() {
            let val = parseInt(qtyInput.value);
            if (isNaN(val) || val < 1) val = 1;
            if (val > maxStock) val = maxStock;
            qtyInput.value = val;
            cartQty.value = val;
        }

        if (minusBtn) {
            minusBtn.addEventListener('click', function() {
                let val = parseInt(qtyInput.value);
                if (val > 1) qtyInput.value = val - 1;
                updateQuantity();
            });
        }

        if (plusBtn) {
            plusBtn.addEventListener('click', function() {
                let val = parseInt(qtyInput.value);
                if (val < maxStock) qtyInput.value = val + 1;
                updateQuantity();
            });
        }

        if (qtyInput) {
            qtyInput.addEventListener('change', updateQuantity);
        }
    });

    function addToCart() {
        const qty = document.getElementById('quantity').value;
        document.getElementById('cartQuantity').value = qty;
        return true;
    }
</script>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="pageTitle" value="商城首页" scope="request"/>

<jsp:include page="common/header.jsp"/>

<!-- 面包屑导航 -->
<nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="home">首页</a></li>
        <c:if test="${not empty param.category}">
            <li class="breadcrumb-item active" aria-current="page">
                    ${param.category == "C1" ? "电子产品" : param.category == "C2" ? "服装" : param.category == "C3" ? "图书" : "家具用品"}
            </li>
        </c:if>
    </ol>
</nav>

<!-- 分类导航卡片 -->
<div class="row g-3 mb-4">
    <div class="col-6 col-md-3">
        <a href="home?category=C1${not empty param.view ? '&view='.concat(param.view) : ''}${not empty param.sort ? '&sort='.concat(param.sort) : ''}"
           class="text-decoration-none">
            <div class="category-card ${param.category == 'C1' ? 'active' : ''}">
                <div class="category-icon">
                    <i class="fas fa-microchip"></i>
                </div>
                <div class="category-name">电子产品</div>
            </div>
        </a>
    </div>
    <div class="col-6 col-md-3">
        <a href="home?category=C2${not empty param.view ? '&view='.concat(param.view) : ''}${not empty param.sort ? '&sort='.concat(param.sort) : ''}"
           class="text-decoration-none">
            <div class="category-card ${param.category == 'C2' ? 'active' : ''}">
                <div class="category-icon">
                    <i class="fas fa-tshirt"></i>
                </div>
                <div class="category-name">服装</div>
            </div>
        </a>
    </div>
    <div class="col-6 col-md-3">
        <a href="home?category=C3${not empty param.view ? '&view='.concat(param.view) : ''}${not empty param.sort ? '&sort='.concat(param.sort) : ''}"
           class="text-decoration-none">
            <div class="category-card ${param.category == 'C3' ? 'active' : ''}">
                <div class="category-icon">
                    <i class="fas fa-book"></i>
                </div>
                <div class="category-name">图书</div>
            </div>
        </a>
    </div>
    <div class="col-6 col-md-3">
        <a href="home?category=C4${not empty param.view ? '&view='.concat(param.view) : ''}${not empty param.sort ? '&sort='.concat(param.sort) : ''}"
           class="text-decoration-none">
            <div class="category-card ${param.category == 'C4' ? 'active' : ''}">
                <div class="category-icon">
                    <i class="fas fa-couch"></i>
                </div>
                <div class="category-name">家具用品</div>
            </div>
        </a>
    </div>
    <c:if test="${not empty param.category}">
        <div class="col-6 col-md-3">
            <a href="home${not empty param.view ? '?view='.concat(param.view) : ''}${not empty param.sort ? '&sort='.concat(param.sort) : ''}"
               class="text-decoration-none">
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-th-large"></i>
                    </div>
                    <div class="category-name">全部商品</div>
                </div>
            </a>
        </div>
    </c:if>
</div>

<!-- 商品浏览控制栏 -->
<div class="d-flex justify-content-between align-items-center mb-4">
    <h4>
        <c:choose>
            <c:when test="${not empty param.category}">
                ${param.category == "C1" ? "电子产品" : param.category == "C2" ? "服装" : param.category == "C3" ? "图书" : "家具用品"} 分类
            </c:when>
            <c:otherwise>所有商品</c:otherwise>
        </c:choose>
        <small class="text-muted ms-2">共 ${requestScope.totalProducts} 件商品</small>
    </h4>

    <div class="d-flex align-items-center">
        <div class="btn-group me-3" role="group">
            <c:set var="queryString" value="${fn:replace(pageContext.request.queryString, '&view=list', '')}" />
            <c:set var="queryString" value="${fn:replace(queryString, '&view=grid', '')}" />
            <c:set var="queryString" value="${fn:replace(queryString, 'view=list', '')}" />
            <c:set var="queryString" value="${fn:replace(queryString, 'view=grid', '')}" />

            <a href="?${queryString}${empty queryString ? '' : '&'}view=list"
               class="btn btn-outline-secondary ${empty param.view or param.view eq 'list' ? 'active' : ''}">
                <i class="fas fa-list"></i> 列表视图
            </a>
            <a href="?${queryString}${empty queryString ? '' : '&'}view=grid"
               class="btn btn-outline-secondary ${param.view eq 'grid' ? 'active' : ''}">
                <i class="fas fa-th"></i> 网格视图
            </a>
        </div>

        <div class="dropdown">
            <button class="btn btn-outline-secondary dropdown-toggle" type="button" id="sortDropdown" data-bs-toggle="dropdown">
                <i class="fas fa-sort me-1"></i>
                <c:choose>
                    <c:when test="${param.sort == 'price_asc'}">价格从低到高</c:when>
                    <c:when test="${param.sort == 'price_desc'}">价格从高到低</c:when>
                    <c:when test="${param.sort == 'newest'}">最新上架</c:when>
                    <c:otherwise>排序方式</c:otherwise>
                </c:choose>
            </button>
            <ul class="dropdown-menu dropdown-menu-end">
                <li><a class="dropdown-item" href="?${pageContext.request.queryString.replaceAll('&sort=[^&]*', '')}">默认排序</a></li>
                <li><hr class="dropdown-divider"></li>
                <li><a class="dropdown-item" href="?${pageContext.request.queryString.replaceAll('&sort=[^&]*', '')}&sort=price_asc">价格从低到高</a></li>
                <li><a class="dropdown-item" href="?${pageContext.request.queryString.replaceAll('&sort=[^&]*', '')}&sort=price_desc">价格从高到低</a></li>
                <li><a class="dropdown-item" href="?${pageContext.request.queryString.replaceAll('&sort=[^&]*', '')}&sort=newest">最新上架</a></li>
            </ul>
        </div>
    </div>
</div>

<!-- 商品展示区域 -->
<c:choose>
    <c:when test="${empty param.view or param.view eq 'list'}">
        <!-- 列表视图 -->
        <div class="list-group mb-4">
            <c:forEach items="${requestScope.products}" var="product">
                <a href="productList?id=${product.id}" class="list-group-item list-group-item-action">
                    <div class="row align-items-center">
                        <div class="col-md-2 position-relative">
                            <c:choose>
                                <c:when test="${not empty product.imageUrl}">
                                    <img src="${pageContext.request.contextPath}${product.imageUrl}" alt="${product.name}" class="img-fluid rounded" onerror="this.src='${pageContext.request.contextPath}/images/default-product.png'">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/images/default-product.png" alt="默认图片" class="img-fluid rounded">
                                </c:otherwise>
                            </c:choose>
                            <c:if test="${product.stock > 0 && product.stock < 10}">
                                <span class="badge-hot">热销</span>
                            </c:if>
                            <c:if test="${product.stock == 0}">
                                <span class="badge-soldout">售罄</span>
                            </c:if>
                        </div>
                        <div class="col-md-4">
                            <h5 class="mb-1">${product.name}</h5>
                            <p class="mb-1 text-muted">${fn:substring(product.description, 0, 50)}${fn:length(product.description) > 50 ? '...' : ''}</p>
                            <div class="mt-2">
                                <span class="badge bg-primary me-2">${product.categoryId == "C1" ? "电子产品" : product.categoryId == "C2" ? "服装" : product.categoryId == "C3" ? "图书" : "家具用品"}</span>
                                <small class="text-muted">库存: ${product.stock}</small>
                            </div>
                        </div>
                        <div class="col-md-2 text-center">
                            <h5 class="text-primary mb-0">¥${product.price}</h5>
                            <small class="text-muted">
                                <i class="fas fa-check-circle"></i>
                                <c:choose>
                                    <c:when test="${product.stock > 0}">有现货</c:when>
                                    <c:otherwise>缺货</c:otherwise>
                                </c:choose>
                            </small>
                        </div>
                        <div class="col-md-2">
                            <form action="cart" method="post" onclick="event.stopPropagation()">
                                <input type="hidden" name="id" value="${product.id}">
                                <input type="hidden" name="type" value="add">
                                <button class="btn btn-primary w-100 mb-2" type="submit">
                                    <i class="fas fa-cart-plus me-1"></i> 加入购物车
                                </button>
                            </form>
                        </div>
                    </div>
                </a>
            </c:forEach>
        </div>
    </c:when>
    <c:otherwise>
        <!-- 网格视图 -->
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 row-cols-xl-4 g-4 mb-4">
            <c:forEach items="${requestScope.products}" var="product">
                <div class="col">
                    <div class="card h-100 position-relative">
                        <c:if test="${product.stock > 0 && product.stock < 10}">
                            <span class="badge-hot-grid">热销</span>
                        </c:if>
                        <c:if test="${product.stock == 0}">
                            <span class="badge-soldout-grid">售罄</span>
                        </c:if>
                        <a href="productList?id=${product.id}" class="text-decoration-none text-dark">
                            <div class="card-body">
                                <div class="text-center mb-3">
                                    <c:choose>
                                        <c:when test="${not empty product.imageUrl}">
                                            <img src="${pageContext.request.contextPath}${product.imageUrl}" alt="${product.name}" class="img-fluid rounded" style="max-height: 150px; object-fit: cover;" onerror="this.src='${pageContext.request.contextPath}/images/default-product.png'">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${pageContext.request.contextPath}/images/default-product.png" alt="默认图片" class="img-fluid rounded" style="max-height: 150px; object-fit: cover;">
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <h5 class="card-title">${product.name}</h5>
                                <p class="card-text text-muted small">${fn:substring(product.description, 0, 50)}${fn:length(product.description) > 50 ? '...' : ''}</p>
                            </div>
                        </a>
                        <div class="card-footer bg-transparent">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <span class="text-primary fw-bold">¥${product.price}</span>
                                <small class="text-muted">库存: ${product.stock}</small>
                            </div>
                            <div class="d-grid gap-2">
                                <form action="cart" method="post">
                                    <input type="hidden" name="id" value="${product.id}">
                                    <input type="hidden" name="type" value="add">
                                    <button class="btn btn-sm btn-primary">
                                        <i class="fas fa-cart-plus me-1"></i> 加入购物车
                                    </button>
                                </form>
                            </div>
                            <div class="mt-2">
                                <small class="text-muted">
                                    <i class="fas fa-tag me-1"></i>${product.categoryId == "C1" ? "电子产品" : product.categoryId == "C2" ? "服装" : product.categoryId == "C3" ? "图书" : "家具用品"}
                                    <span class="ms-2">
                                <i class="fas fa-check-circle text-muted me-1"></i>
                                <c:choose>
                                    <c:when test="${product.stock > 0}">有现货</c:when>
                                    <c:otherwise>缺货</c:otherwise>
                                </c:choose>
                            </span>
                                </small>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:otherwise>
</c:choose>

<!-- 分页控件 -->
<c:if test="${requestScope.totalPages > 1}">
    <nav aria-label="Page navigation">
        <ul class="pagination justify-content-center">
            <li class="page-item ${requestScope.currentPage == 1 ? 'disabled' : ''}">
                <a class="page-link" href="?${pageContext.request.queryString.replaceAll('&page=[^&]*', '')}&page=${requestScope.currentPage - 1}" aria-label="Previous">
                    <span aria-hidden="true">&laquo;</span>
                </a>
            </li>

            <c:forEach begin="1" end="${requestScope.totalPages}" var="i">
                <c:choose>
                    <c:when test="${i == requestScope.currentPage}">
                        <li class="page-item active"><span class="page-link">${i}</span></li>
                    </c:when>
                    <c:otherwise>
                        <li class="page-item"><a class="page-link" href="?${pageContext.request.queryString.replaceAll('&page=[^&]*', '')}&page=${i}">${i}</a></li>
                    </c:otherwise>
                </c:choose>
            </c:forEach>

            <li class="page-item ${requestScope.currentPage == requestScope.totalPages ? 'disabled' : ''}">
                <a class="page-link" href="?${pageContext.request.queryString.replaceAll('&page=[^&]*', '')}&page=${requestScope.currentPage + 1}" aria-label="Next">
                    <span aria-hidden="true">&raquo;</span>
                </a>
            </li>
        </ul>
    </nav>
</c:if>

<jsp:include page="common/footer.jsp"/>

<style>
    .category-card {
        background: white;
        border: 1px solid var(--border-color);
        border-radius: var(--radius-lg);
        padding: 1.25rem 0.75rem;
        text-align: center;
        transition: var(--transition);
        cursor: pointer;
    }
    .category-card:hover {
        border-color: #ccc;
        box-shadow: var(--shadow-md);
    }
    .category-card.active {
        border-color: var(--primary);
        background: #fafafa;
    }
    .category-card .category-icon {
        font-size: 1.75rem;
        color: var(--text-secondary);
        margin-bottom: 0.5rem;
        transition: var(--transition);
    }
    .category-card:hover .category-icon {
        color: var(--text-primary);
    }
    .category-card.active .category-icon {
        color: var(--primary);
    }
    .category-card .category-name {
        font-weight: 600;
        color: var(--text-primary);
        font-size: 0.9rem;
    }
    .badge-hot {
        position: absolute;
        top: 8px;
        left: 8px;
        background: var(--primary);
        color: white;
        padding: 2px 10px;
        border-radius: 3px;
        font-size: 0.7rem;
        font-weight: 600;
        letter-spacing: 0.5px;
    }
    .badge-soldout {
        position: absolute;
        top: 8px;
        left: 8px;
        background: #999;
        color: white;
        padding: 2px 10px;
        border-radius: 3px;
        font-size: 0.7rem;
        font-weight: 600;
    }
    .badge-hot-grid {
        position: absolute;
        top: 12px;
        left: 12px;
        z-index: 10;
        background: var(--primary);
        color: white;
        padding: 3px 12px;
        border-radius: 3px;
        font-size: 0.7rem;
        font-weight: 600;
        letter-spacing: 0.5px;
    }
    .badge-soldout-grid {
        position: absolute;
        top: 12px;
        left: 12px;
        z-index: 10;
        background: #999;
        color: white;
        padding: 3px 12px;
        border-radius: 3px;
        font-size: 0.7rem;
        font-weight: 600;
    }
    .list-group-item {
        border: 1px solid var(--border-color);
        border-radius: var(--radius-lg) !important;
        margin-bottom: 10px;
        transition: var(--transition);
        padding: 1.25rem;
    }
    .list-group-item:hover {
        border-color: #ccc;
        box-shadow: var(--shadow-md);
        background: white;
    }
    .list-group-item .img-fluid {
        border-radius: var(--radius);
        width: 100%;
        height: 140px;
        object-fit: cover;
    }
    .card.h-100 {
        transition: var(--transition);
        overflow: hidden;
    }
    .card.h-100:hover {
        box-shadow: var(--shadow-md);
    }
    .card.h-100 .card-body img {
        transition: var(--transition);
        height: 180px;
        object-fit: cover;
        border-radius: var(--radius);
    }
    .card.h-100 .card-title {
        font-weight: 600;
        font-size: 0.95rem;
        color: var(--text-primary);
    }
    .card.h-100 .card-footer {
        border-top: 1px solid var(--border-light);
        background: white;
    }
    .btn-group .btn {
        border-radius: var(--radius) !important;
        margin: 0 2px;
        font-size: 0.85rem;
    }
    .btn-group .btn.active {
        background: var(--primary);
        color: white;
        border-color: var(--primary);
    }
    .btn-group .btn:not(.active) {
        border-color: var(--border-color);
        color: var(--text-secondary);
    }
    .btn-group .btn:not(.active):hover {
        border-color: var(--primary);
        color: var(--primary);
        background: transparent;
    }
    .text-primary.fw-bold {
        font-size: 1.15rem;
        color: var(--primary) !important;
    }
    h4 {
        font-weight: 600;
        font-size: 1.1rem;
        color: var(--text-primary);
    }
    h4 small.text-muted {
        font-size: 0.85rem;
        font-weight: 400;
    }
</style>
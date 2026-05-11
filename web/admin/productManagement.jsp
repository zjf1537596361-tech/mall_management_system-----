<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>商品管理 - 商城管理系统</title>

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
    .product-img {
      width: 56px;
      height: 56px;
      object-fit: cover;
      border-radius: var(--radius);
      border: 1px solid var(--border-color);
    }
    .status-badge {
      font-size: 0.75rem;
      padding: 0.3em 0.6em;
      font-weight: 500;
      border-radius: 3px;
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
      background-color: white;
      border-bottom: 1px solid var(--border-light);
    }
    .card-header h4 {
      font-weight: 600;
      color: var(--text-primary);
    }
    .table th {
      font-weight: 600;
      color: var(--text-primary);
      background-color: #fafafa;
      border-bottom: 1px solid var(--border-color);
      font-size: 0.85rem;
    }
    .table td {
      vertical-align: middle;
      border-color: var(--border-light);
    }
    .table-hover tbody tr:hover {
      background: #fafafa;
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
    .badge {
      font-weight: 500;
      border-radius: 3px;
    }
    .badge.bg-primary { background: var(--primary) !important; }
    .badge.bg-success { background: #333 !important; }
    .badge.bg-warning { background: #666 !important; color: white; }
    .badge.bg-danger { background: var(--primary) !important; }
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
    .empty-state {
      padding: 3rem 0;
      text-align: center;
    }
    .empty-state i {
      font-size: 2.5rem;
      color: #ccc;
      margin-bottom: 1rem;
    }
    .form-label.required:after {
      content: " *";
      color: var(--primary);
    }
    #productForm .form-control, #productForm .form-select {
      margin-bottom: 1rem;
      border-radius: var(--radius);
      border: 1px solid var(--border-color);
      transition: var(--transition);
    }
    #productForm .form-control:focus, #productForm .form-select:focus {
      border-color: var(--primary);
      box-shadow: 0 0 0 2px rgba(0, 0, 0, 0.06);
    }
    #previewImage {
      max-width: 200px;
      max-height: 200px;
      margin-top: 10px;
      display: none;
      border-radius: var(--radius);
      border: 1px solid var(--border-color);
    }
    .loading-overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0,0,0,0.5);
      display: flex;
      justify-content: center;
      align-items: center;
      z-index: 1050;
      display: none;
    }
    .loading-spinner {
      color: white;
      font-size: 3rem;
    }
    .user-avatar {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      object-fit: cover;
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
    .btn-outline-success {
      border: 1px solid var(--border-color);
      color: var(--text-secondary);
    }
    .btn-outline-success:hover {
      border-color: #999;
      color: var(--text-primary);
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
    h4, h5 {
      color: var(--text-primary);
    }
    .text-muted {
      color: var(--text-muted) !important;
    }
    .text-primary {
      color: var(--primary) !important;
    }
    ::-webkit-scrollbar {
      width: 8px;
    }
    ::-webkit-scrollbar-track {
      background: #f1f1f1;
    }
    ::-webkit-scrollbar-thumb {
      background: #c1c1c1;
      border-radius: 4px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #a1a1a1;
    }
  </style>
</head>
<body>
<!-- 引入导航栏 -->
<jsp:include page="common/header.jsp">
  <jsp:param name="activeTab" value="products"/>
</jsp:include>

<main class="container mt-4">
  <div class="row mb-4">
    <div class="col-12">
      <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
          <h4 class="mb-0"><i class="fas fa-boxes me-2 text-primary"></i>商品管理</h4>
          <div>
            <button class="btn btn-primary btn-sm" id="addProductBtn">
              <i class="fas fa-plus me-1"></i>添加商品
            </button>
          </div>
        </div>
        <div class="card-body">
          <!-- 修改商品表格部分 -->
          <table class="table table-hover">
            <thead>
            <tr>
              <th width="80">图片</th>
              <th width="280">ID</th>
              <th>商品名称</th>
              <th width="120">分类</th>
              <th width="100">价格</th>
              <th width="80">库存</th>
              <th width="100">状态</th>
              <th width="150">创建时间</th>
              <th width="120">操作</th>
            </tr>
            </thead>
            <tbody id="productTableBody">
            <c:forEach items="${requestScope.pageInfo.list}" var="product">
              <tr data-id="${product.id}">
                <td>
                  <c:choose>
                    <c:when test="${not empty product.imageUrl}">
                      <img src="${pageContext.request.contextPath}${product.imageUrl}" alt="${product.name}" class="product-img" onerror="this.src='${pageContext.request.contextPath}/images/default-product.png'">
                    </c:when>
                    <c:otherwise>
                      <img src="${pageContext.request.contextPath}/images/default-product.png" alt="默认图片" class="product-img">
                    </c:otherwise>
                  </c:choose>
                </td>
                <td>${product.id}</td>
                <td>
                  <div class="fw-bold">${product.name}</div>
                  <small class="text-muted">${product.description}</small>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${product.categoryId == 'C1'}">电子产品</c:when>
                    <c:when test="${product.categoryId == 'C2'}">服装</c:when>
                    <c:when test="${product.categoryId == 'C3'}">图书</c:when>
                    <c:when test="${product.categoryId == 'C4'}">家具用品</c:when>
                    <c:otherwise>${product.categoryId}</c:otherwise>
                  </c:choose>
                </td>
                <td class="text-primary fw-bold">¥${product.price}</td>
                <td>${product.stock}</td>
                <td>
          <span class="badge ${product.status == 1 ? 'bg-primary' : 'bg-secondary'} status-badge">
              ${product.status == 1 ? '上架' : '下架'}
          </span>
                </td>
                <td>
                  <fmt:formatDate value="${product.createDate}" pattern="yyyy-MM-dd HH:mm"/>
                </td>
                <td>
                  <div class="d-flex">
                    <button class="btn btn-sm btn-outline-primary me-2 action-btn edit-btn"
                            title="编辑" data-id="${product.id}">
                      <i class="fas fa-edit"></i>
                    </button>
                    <button class="btn btn-sm ${product.status == 1 ? 'btn-outline-warning' : 'btn-outline-success'} me-2 action-btn toggle-status"
                            data-id="${product.id}"
                            data-status="${product.status}"
                            title="${product.status == 1 ? '下架' : '上架'}">
                      <i class="fas ${product.status == 1 ? 'fa-eye-slash' : 'fa-eye'}"></i>
                    </button>
                    <button class="btn btn-sm btn-outline-danger action-btn delete-btn"
                            data-id="${product.id}"
                            title="删除">
                      <i class="fas fa-trash-alt"></i>
                    </button>
                  </div>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty requestScope.pageInfo.list}">
              <tr>
                <td colspan="9" class="empty-state">
                  <i class="fas fa-box-open"></i>
                  <p class="text-muted mb-0">暂无商品数据</p>
                </td>
              </tr>
            </c:if>
            </tbody>
          </table>

          <!-- 修改分页部分 -->
          <c:if test="${not empty requestScope.pageInfo.list}">
            <div class="row mt-3">
              <div class="col-12">
                <nav aria-label="Page navigation">
                  <ul class="pagination pagination-sm justify-content-center">
                    <c:if test="${requestScope.pageInfo.pageNum > 1}">
                      <li class="page-item">
                        <a class="page-link" href="product?page=${requestScope.pageInfo.pageNum-1}&keyword=${param.keyword}&categoryId=${param.categoryId}&status=${param.status}" aria-label="Previous">
                          <span aria-hidden="true">&laquo;</span>
                        </a>
                      </li>
                    </c:if>

                    <c:forEach begin="1" end="${requestScope.pageInfo.pages}" var="pageNum">
                      <li class="page-item ${requestScope.pageInfo.pageNum == pageNum ? 'active' : ''}">
                        <a class="page-link" href="product?page=${pageNum}&keyword=${param.keyword}&categoryId=${param.categoryId}&status=${param.status}">${pageNum}</a>
                      </li>
                    </c:forEach>

                    <c:if test="${requestScope.pageInfo.pageNum < requestScope.pageInfo.pages}">
                      <li class="page-item">
                        <a class="page-link" href="product?page=${requestScope.pageInfo.pageNum+1}&keyword=${param.keyword}&categoryId=${param.categoryId}&status=${param.status}" aria-label="Next">
                          <span aria-hidden="true">&raquo;</span>
                        </a>
                      </li>
                    </c:if>
                  </ul>
                </nav>
              </div>
            </div>
          </c:if>

        </div>
      </div>
    </div>
  </div>
</main>

<!-- 商品表单模态框 -->
<div class="modal fade" id="productModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="modalTitle">添加商品</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form id="productForm">
        <div class="modal-body">
          <input type="hidden" id="productId" name="id">

          <div class="row">
            <div class="col-md-6">
              <label for="name" class="form-label required">商品名称</label>
              <input type="text" class="form-control" id="name" name="name" required>

              <label for="categoryId" class="form-label required">商品分类</label>
              <select class="form-select" id="categoryId" name="categoryId" required>
                <option value="">请选择分类</option>
                <c:forEach items="${requestScope.categories}" var="category">
                  <option value="${category.id}">${category.name}</option>
                </c:forEach>
              </select>

              <label for="price" class="form-label required">价格</label>
              <input type="number" class="form-control" id="price" name="price" min="0" step="0.01" required>

              <label for="stock" class="form-label required">库存</label>
              <input type="number" class="form-control" id="stock" name="stock" min="0" required>
            </div>

            <div class="col-md-6">
              <label for="status" class="form-label">状态</label>
              <select class="form-select" id="status" name="status">
                <option value="1">上架</option>
                <option value="0">下架</option>
              </select>

              <label for="productImage" class="form-label">商品图片</label>
              <input type="file" class="form-control" id="productImage" accept=".jpg,.jpeg,.png,.gif">
              <div class="mt-2">
                <img id="previewImage" alt="图片预览" class="img-thumbnail" style="max-width: 150px; display: none;">
              </div>
            </div>
          </div>

          <label for="description" class="form-label">商品简介</label>
          <textarea class="form-control" id="description" name="description" rows="2"></textarea>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
          <button type="submit" class="btn btn-primary" id="saveBtn">保存</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- 删除确认模态框 -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-sm">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">确认删除</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <p>确定要删除这个商品吗？此操作不可恢复！</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">取消</button>
        <button type="button" class="btn btn-danger btn-sm" id="confirmDelete">确定删除</button>
      </div>
    </div>
  </div>
</div>

<!-- 加载中遮罩层 -->
<div class="loading-overlay">
  <div class="loading-spinner">
    <i class="fas fa-spinner fa-spin"></i>
  </div>
</div>

<!-- 引入页脚 -->
<jsp:include page="common/footer.jsp"/>

<!-- Bootstrap 5.1.3 JS Bundle with Popper -->
<script src="../bootstrap-5.1.3-dist/js/bootstrap.bundle.min.js"></script>

<script src="js/productManagement.js"></script>
</body>
</html>
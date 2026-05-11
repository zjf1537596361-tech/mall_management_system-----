document.addEventListener('DOMContentLoaded', function() {
    // 初始化工具提示
    const tooltipTriggerList = [].slice.call(document.querySelectorAll('[title]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // 模态框实例
    const productModal = new bootstrap.Modal(document.getElementById('productModal'));
    const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));

    let currentProductId = null;
    let needUploadImage = false;

    // 添加商品按钮
    document.getElementById('addProductBtn').addEventListener('click', function() {
        document.getElementById('modalTitle').textContent = '添加商品';
        document.getElementById('productForm').reset();
        document.getElementById('status').value = '1'; // 默认上架状态
        document.getElementById('previewImage').style.display = 'none';
        currentProductId = null;
        needUploadImage = false;
        productModal.show();
    });

    // 图片预览
    document.getElementById('productImage').addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                document.getElementById('previewImage').src = e.target.result;
                document.getElementById('previewImage').style.display = 'block';
            };
            reader.readAsDataURL(file);
            needUploadImage = true;
        }
    });

    // 编辑商品按钮
    document.addEventListener('click', function(e) {
        if (e.target.closest('.edit-btn')) {
            const productId = e.target.closest('.edit-btn').getAttribute('data-id');
            loadProductData(productId);
        }
    });

    // 加载商品数据
    function loadProductData(productId) {
        showLoading();

        fetch('product?action=getById&id=' + productId)
            .then(response => response.json())
            .then(data => {
                if (data.success && data.data) {
                    const product = data.data;
                    currentProductId = product.id;
                    needUploadImage = false;

                    document.getElementById('modalTitle').textContent = '编辑商品';
                    document.getElementById('productId').value = product.id;
                    document.getElementById('name').value = product.name;
                    document.getElementById('categoryId').value = product.categoryId;
                    document.getElementById('price').value = product.price;
                    document.getElementById('stock').value = product.stock;
                    document.getElementById('status').value = product.status;
                    document.getElementById('description').value = product.description || '';

                    if (product.imageUrl) {
                        document.getElementById('previewImage').src = product.imageUrl;
                        document.getElementById('previewImage').style.display = 'block';
                    } else {
                        document.getElementById('previewImage').style.display = 'none';
                    }

                    productModal.show();
                } else {
                    alert(data.message || '获取商品信息失败');
                }
                hideLoading();
            })
            .catch(error => {
                console.error('Error:', error);
                alert('请求失败，请稍后重试');
                hideLoading();
            });
    }

    // 保存商品
    document.getElementById('productForm').addEventListener('submit', function(e) {
        e.preventDefault();
        showLoading();

        const productId = document.getElementById('productId').value;

        const name = document.getElementById('name').value;
        const categoryId = document.getElementById('categoryId').value;
        const price = document.getElementById('price').value;
        const stock = document.getElementById('stock').value;
        const status = document.getElementById('status').value;
        const description = document.getElementById('description').value;

        if (!productId) {
            saveProductFirst();
        } else {
            saveProductThenImage(productId);
        }
    });

    function saveProductFirst() {
        const name = document.getElementById('name').value;
        const categoryId = document.getElementById('categoryId').value;
        const price = document.getElementById('price').value;
        const stock = document.getElementById('stock').value;
        const status = document.getElementById('status').value;
        const description = document.getElementById('description').value;

        fetch('product', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `id=&name=${name}&categoryId=${categoryId}&price=${price}&stock=${stock}&status=${status
            }&description=${description}`
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    if (needUploadImage) {
                        uploadImage(data.newProductId || document.getElementById('productId').value);
                    } else {
                        alert('保存成功');
                        productModal.hide();
                        location.reload();
                    }
                } else {
                    alert(data.message || '保存失败');
                    hideLoading();
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('请求失败，请稍后重试');
                hideLoading();
            });
    }

    function saveProductThenImage(productId) {
        const name = document.getElementById('name').value;
        const categoryId = document.getElementById('categoryId').value;
        const price = document.getElementById('price').value;
        const stock = document.getElementById('stock').value;
        const status = document.getElementById('status').value;
        const description = document.getElementById('description').value;

        fetch('product', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `id=${productId}&name=${name}&categoryId=${categoryId}&price=${price}&stock=${stock}&status=${status
            }&description=${description}`
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    if (needUploadImage) {
                        uploadImage(productId);
                    } else {
                        alert('保存成功');
                        productModal.hide();
                        location.reload();
                    }
                } else {
                    alert(data.message || '保存失败');
                    hideLoading();
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('请求失败，请稍后重试');
                hideLoading();
            });
    }

    function uploadImage(productId) {
        const formData = new FormData();
        formData.append('productId', productId);
        formData.append('productImage', document.getElementById('productImage').files[0]);

        fetch('upload', {
            method: 'POST',
            body: formData
        })
            .then(response => response.json())
            .then(data => {
                hideLoading();
                if (data.success) {
                    alert('保存成功');
                    productModal.hide();
                    location.reload();
                } else {
                    alert(data.message || '图片上传失败');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                hideLoading();
                alert('图片上传请求失败，请稍后重试');
            });
    }


    // 上下架状态切换
    document.addEventListener('click', function(e) {
        if (e.target.closest('.toggle-status')) {
            const button = e.target.closest('.toggle-status');
            const productId = button.getAttribute('data-id');
            const currentStatus = parseInt(button.getAttribute('data-status'));
            const newStatus = currentStatus === 1 ? 0 : 1;
            const action = newStatus === 1 ? '上架' : '下架';

            if(confirm('确定要' + action + '这个商品吗？')) {
                showLoading();
                button.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
                button.disabled = true;

                fetch('product', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=status&id=' + productId + '&status=' + newStatus
                })
                    .then(response => response.json())
                    .then(data => {
                        if (data.success) {
                            location.reload();
                        } else {
                            alert(data.message || '操作失败');
                            button.innerHTML = '<i class="fas ' + (currentStatus === 1 ? 'fa-eye-slash' : 'fa-eye') + '"></i>';
                            button.disabled = false;
                        }
                        hideLoading();
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        alert('请求失败，请稍后重试');
                        button.innerHTML = '<i class="fas ' + (currentStatus === 1 ? 'fa-eye-slash' : 'fa-eye') + '"></i>';
                        button.disabled = false;
                        hideLoading();
                    });
            }
        }
    });

    // 删除商品
    let deleteProductId = null;
    document.addEventListener('click', function(e) {
        if (e.target.closest('.delete-btn')) {
            deleteProductId = e.target.closest('.delete-btn').getAttribute('data-id');
            deleteModal.show();
        }
    });

    document.getElementById('confirmDelete').addEventListener('click', function() {
        if (!deleteProductId) return;

        showLoading();
        const button = this;
        button.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>删除中';
        button.disabled = true;

        fetch('product', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'action=delete&id=' + deleteProductId
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    location.reload();
                } else {
                    alert(data.message || '删除失败');
                    deleteModal.hide();
                    button.innerHTML = '确定删除';
                    button.disabled = false;
                }
                hideLoading();
            })
            .catch(error => {
                console.error('Error:', error);
                alert('请求失败，请稍后重试');
                deleteModal.hide();
                button.innerHTML = '确定删除';
                button.disabled = false;
                hideLoading();
            });
    });

    // 显示加载中
    function showLoading() {
        document.querySelector('.loading-overlay').style.display = 'flex';
    }

    // 隐藏加载中
    function hideLoading() {
        document.querySelector('.loading-overlay').style.display = 'none';
    }
});

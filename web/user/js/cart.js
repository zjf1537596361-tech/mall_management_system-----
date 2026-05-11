document.addEventListener('DOMContentLoaded', function() {
    // 显示操作结果
    function showOperationResult(isSuccess, message) {
        const modal = new bootstrap.Modal(document.getElementById('operationResultModal'));
        const title = document.getElementById('operationResultTitle');
        const body = document.getElementById('operationResultMessage');

        if(isSuccess) {
            title.innerHTML = '<i class="fas fa-check-circle text-success me-2"></i>操作成功';
            title.className = 'modal-title text-success';
        } else {
            title.innerHTML = '<i class="fas fa-exclamation-circle text-danger me-2"></i>操作失败';
            title.className = 'modal-title text-danger';
        }

        body.textContent = message;
        modal.show();

        // 添加模态框关闭事件监听
        const modalElement = document.getElementById('operationResultModal');
        modalElement.addEventListener('hidden.bs.modal', function() {
            // 只有在成功操作后才刷新页面
            if(isSuccess) {
                location.reload();
            }
        });
    }

    // 数量减按钮
    document.querySelectorAll('.quantity-minus').forEach(button => {
        button.addEventListener('click', function() {
            const input = this.nextElementSibling;
            let value = parseInt(input.value);
            if (value > 1) {
                input.value = value - 1;
                input.dispatchEvent(new Event('change'));
            }
        });
    });

    // 数量加按钮
    document.querySelectorAll('.quantity-plus').forEach(button => {
        button.addEventListener('click', function() {
            const input = this.previousElementSibling;
            const max = parseInt(input.getAttribute('max'));
            let value = parseInt(input.value);
            if (value < max) {
                input.value = value + 1;
                input.dispatchEvent(new Event('change'));
            } else {
                showOperationResult(false, "已达到最大库存数量");
            }
        });
    });

    // 数量输入框变化
    document.querySelectorAll('.quantity-input').forEach(input => {
        input.addEventListener('change', function() {
            const cartItemId = this.dataset.cartItemId;
            const newQuantity = this.value;
            const max = parseInt(this.getAttribute('max'));

            if (newQuantity < 1) {
                this.value = 1;
                return;
            }

            if (newQuantity > max) {
                this.value = max;
                showOperationResult(false, "库存不足，已设置为最大可用数量");
                return;
            }

            updateCartItem(cartItemId, newQuantity);
        });
    });

    // 删除商品
    document.querySelectorAll('.delete-item').forEach(button => {
        button.addEventListener('click', function() {
            if (confirm('确定要从购物车中移除该商品吗？')) {
                const cartItemId = this.dataset.cartItemId;
                deleteCartItem(cartItemId);
            }
        });
    });

    // 更新购物车项
    function updateCartItem(cartItemId, quantity) {
        fetch('cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `type=update&cartItemId=${cartItemId}&quantity=${quantity}`
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    showOperationResult(true, data.message);
                } else {
                    showOperationResult(false, data.message);
                }
            })
            .catch(() => {
                showOperationResult(false, "请求失败，请稍后再试");
            });
    }

    // 删除购物车项
    function deleteCartItem(cartItemId) {
        fetch('cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `type=delete&cartItemId=${cartItemId}`
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // 移除表格行
                    const row = document.querySelector(`tr[data-cart-item-id="${cartItemId}"]`);
                    row.parentNode.removeChild(row);

                    // 如果购物车为空，显示空购物车提示
                    if (document.querySelectorAll('tbody tr').length === 0) {
                        location.reload();
                    }

                    showOperationResult(true, data.message);
                } else {
                    showOperationResult(false, data.message);
                }
            })
            .catch(() => {
                showOperationResult(false, "请求失败，请稍后再试");
            });
    }

    // 结算按钮
// 修改结算按钮事件处理
    document.getElementById('checkout-btn')?.addEventListener('click', function() {
        // 创建订单并跳转到支付页面
        createOrderForPayment();
    });

// 创建订单并跳转支付
    function createOrderForPayment() {
        fetch('order', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'type=create'
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // 显示支付模态框
                    showPaymentModal(data.orderId);
                } else {
                    showOperationResult(false, data.message);
                }
            })
            .catch(() => {
                showOperationResult(false, "创建订单失败，请稍后再试");
            });
    }

    // 显示支付模态框
    function showPaymentModal(orderId) {
        // 获取总金额 - 使用更通用的选择器
        let totalAmountElement = document.querySelector('.card-body span.total-amount');
        if (!totalAmountElement) {
            // 如果没有特定类名，尝试其他方式查找
            const spans = document.querySelectorAll('.card-body span');
            for (let span of spans) {
                if (span.textContent.includes('总金额')) {
                    totalAmountElement = span.nextElementSibling;
                    break;
                }
            }
        } else {
            totalAmountElement = totalAmountElement.nextElementSibling;
        }

        const totalAmount = totalAmountElement ? totalAmountElement.textContent.substring(1) : '0.00';

        const modalHtml = `
    <div class="modal fade" id="paymentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">微信支付</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body text-center">
                    <p>请使用微信扫描二维码完成支付</p>
                    <img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=${orderId}" 
                         alt="支付二维码" class="img-fluid mb-3">
                    <p>订单金额: ¥${totalAmount}</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-success" id="completePayment">完成支付</button>
                    <button type="button" class="btn btn-secondary" id="cancelPayment">放弃支付</button>
                </div>
            </div>
        </div>
    </div>
    `;

        // 添加到body
        const div = document.createElement('div');
        div.innerHTML = modalHtml;
        document.body.appendChild(div);

        // 显示模态框
        const paymentModal = new bootstrap.Modal(document.getElementById('paymentModal'));
        paymentModal.show();

        // 添加事件监听
        document.getElementById('completePayment').addEventListener('click', function() {
            completePayment(orderId, true);
            paymentModal.hide();
        });

        document.getElementById('cancelPayment').addEventListener('click', function() {
            completePayment(orderId, false);
            paymentModal.hide();
        });

        // 模态框关闭时移除
        document.getElementById('paymentModal').addEventListener('hidden.bs.modal', function() {
            document.body.removeChild(div);
        });
    }


    // 完成支付处理
    function completePayment(orderId, isPaid) {
        fetch('order', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: `type=complete&orderId=${orderId}&isPaid=${isPaid}`
        })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    showOperationResult(true, isPaid ? "支付成功！" : "已取消支付");
                    // 刷新页面
                    setTimeout(() => location.reload(), 1500);
                } else {
                    showOperationResult(false, data.message);
                }
            })
            .catch(() => {
                showOperationResult(false, "处理支付结果失败，请稍后再试");
            });
    }

});
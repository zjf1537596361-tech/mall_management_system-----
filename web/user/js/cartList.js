document.addEventListener('DOMContentLoaded', function() {
    // 支付按钮点击事件
    document.querySelectorAll('.pay-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const orderId = this.getAttribute('data-order-id');
            showPaymentModal(orderId);
        });
    });

    // 取消订单按钮点击事件
    document.querySelectorAll('.cancel-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const orderId = this.getAttribute('data-order-id');
            if (confirm('确定要取消此订单吗？')) {
                updateOrderStatus(orderId, 'cancel');
            }
        });
    });

    // 确认收货按钮点击事件
    document.querySelectorAll('.confirm-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const orderId = this.getAttribute('data-order-id');
            if (confirm('确认收到商品了吗？')) {
                updateOrderStatus(orderId, 'confirm');
            }
        });
    });

    // 完成支付按钮点击事件
    document.getElementById('completePayment')?.addEventListener('click', function() {
        const orderId = this.getAttribute('data-order-id');
        updateOrderStatus(orderId, 'pay');
        const modal = bootstrap.Modal.getInstance(document.getElementById('paymentModal'));
        modal.hide();
    });
});

// 显示支付模态框
function showPaymentModal(orderId) {
    // 设置二维码和金额
    document.getElementById('paymentQrCode').src =
        `https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=${orderId}`;

    // 获取订单金额
    const orderCard = document.querySelector(`.order-card [data-order-id="${orderId}"]`).closest('.order-card');
    const amountElement = orderCard.querySelector('.order-header .fw-bold');


    // 设置订单ID到完成支付按钮
    document.getElementById('completePayment').setAttribute('data-order-id', orderId);

    // 显示模态框
    const modal = new bootstrap.Modal(document.getElementById('paymentModal'));
    modal.show();
}


// 更新订单状态
function updateOrderStatus(orderId, type) {
    fetch('orderList', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `type=${type}&orderId=${orderId}`
    })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
                location.reload();
            } else {
                alert(data.message);
            }
        })
        .catch(() => {
            alert('操作失败，请稍后再试');
        });
}
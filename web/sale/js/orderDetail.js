// 发货按钮点击事件 - 使用更优雅的实现
document.addEventListener('DOMContentLoaded', function() {
    // 初始化Toast
    const toastContainer = document.createElement('div');
    toastContainer.id = 'toast-container';
    toastContainer.className = 'toast-container position-fixed bottom-0 end-0 p-3';
    toastContainer.style.zIndex = '1100';
    document.body.appendChild(toastContainer);

    // 发货按钮事件
    const shipBtn = document.querySelector('.ship-btn');
    if (shipBtn) {
        shipBtn.addEventListener('click', handleShipOrder);
    }
});

// 处理发货函数
function handleShipOrder() {
    const orderId = this.getAttribute('data-order-id');
    const btn = this;

    // 显示确认对话框
    if (!confirm(`确定要将订单 #${orderId} 标记为已发货吗？`)) {
        return;
    }

    // 显示加载状态
    const originalText = btn.innerHTML;
    btn.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>处理中';
    btn.disabled = true;

    // 发送发货请求
    fetch('orderManage', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `action=ship&id=${orderId}`
    })
        .then(response => {
            if (!response.ok) {
                throw new Error('网络响应不正常');
            }
            return response.json();
        })
        .then(data => {
            if (data.success) {
                showToast('success', `订单 #${orderId} 已成功发货`, () => {
                    location.reload();
                });
            } else {
                throw new Error(data.message || '发货操作失败');
            }
        })
        .catch(error => {
            console.error('Error:', error);
            showToast('error', error.message || '发货失败，请稍后重试');
            btn.innerHTML = originalText;
            btn.disabled = false;
        });
}

// 显示Toast通知
function showToast(type, message, callback) {
    // 创建toast元素
    const toastEl = document.createElement('div');
    toastEl.className = `toast show align-items-center text-white bg-${type} border-0`;
    toastEl.setAttribute('role', 'alert');
    toastEl.setAttribute('aria-live', 'assertive');
    toastEl.setAttribute('aria-atomic', 'true');

    toastEl.innerHTML = `
      <div class="d-flex">
        <div class="toast-body">
          <i class="fas ${type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'} me-2"></i>
          ${message}
        </div>
        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
      </div>
    `;

    // 添加到容器
    document.getElementById('toast-container').appendChild(toastEl);

    // 自动隐藏
    setTimeout(() => {
        toastEl.classList.remove('show');
        setTimeout(() => {
            toastEl.remove();
            if (callback) callback();
        }, 300);
    }, 3000);

    // 关闭按钮事件
    toastEl.querySelector('.btn-close').addEventListener('click', () => {
        toastEl.classList.remove('show');
        setTimeout(() => {
            toastEl.remove();
            if (callback) callback();
        }, 300);
    });
}
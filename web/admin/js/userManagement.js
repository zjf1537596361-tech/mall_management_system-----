document.addEventListener('DOMContentLoaded', function() {
    // 初始化Toast容器
    const toastContainer = document.createElement('div');
    toastContainer.id = 'toast-container';
    toastContainer.className = 'toast-container position-fixed bottom-0 end-0 p-3';
    document.body.appendChild(toastContainer);

    // 搜索功能
    document.getElementById('searchBtn').addEventListener('click', function() {
        const searchTerm = document.getElementById('searchInput').value.trim();
        if (searchTerm) {
            window.location.href = 'userManage?search=' + encodeURIComponent(searchTerm);
        }
    });

    // 审核通过按钮
    document.querySelectorAll('.approve-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const userId = this.getAttribute('data-user-id');
            updateUserStatus(userId, 1, this);
        });
    });

    // 审核拒绝按钮
    document.querySelectorAll('.reject-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const userId = this.getAttribute('data-user-id');
            updateUserStatus(userId, 3, this);
        });
    });

    // 切换用户状态按钮
    document.querySelectorAll('.toggle-status-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            const userId = this.getAttribute('data-user-id');
            const currentStatus = parseInt(this.getAttribute('data-current-status'));
            const newStatus = currentStatus === 1 ? 0 : 1;

            updateUserStatus(userId, newStatus, this);
        });
    });

    // 更改用户角色
    document.querySelectorAll('.change-role-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            const userId = this.getAttribute('data-user-id');
            const newRole = parseInt(this.getAttribute('data-role'));

            updateUserRole(userId, newRole, this);
        });
    });
});

// 更新用户状态
function updateUserStatus(userId, newStatus, button) {
    const originalText = button.innerHTML;
    button.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>';
    button.disabled = true;

    fetch('userManage', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `action=updateStatus&userId=${userId}&newStatus=${newStatus}`
    })
        .then(response => {
            if (!response.ok) throw new Error('网络响应不正常');
            return response.json();
        })
        .then(data => {
            if (data.success) {
                showToast('success', '用户状态更新成功', () => location.reload());
            } else {
                throw new Error(data.message || '状态更新失败');
            }
        })
        .catch(error => {
            console.error('Error:', error);
            showToast('error', error.message || '操作失败，请稍后重试');
            button.innerHTML = originalText;
            button.disabled = false;
        });
}

// 更新用户角色
function updateUserRole(userId, newRole, button) {
    const originalText = button.innerHTML;
    button.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>';
    button.disabled = true;

    fetch('userManage', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `action=updateRole&userId=${userId}&newRole=${newRole}`
    })
        .then(response => {
            if (!response.ok) throw new Error('网络响应不正常');
            return response.json();
        })
        .then(data => {
            if (data.success) {
                showToast('success', '用户角色更新成功', () => location.reload());
            } else {
                throw new Error(data.message || '角色更新失败');
            }
        })
        .catch(error => {
            console.error('Error:', error);
            showToast('error', error.message || '操作失败，请稍后重试');
            button.innerHTML = originalText;
            button.disabled = false;
        });
}

// 显示Toast通知
function showToast(type, message, callback) {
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
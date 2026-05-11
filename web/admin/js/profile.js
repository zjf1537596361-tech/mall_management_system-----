document.addEventListener('DOMContentLoaded', function() {
    // 编辑个人信息
    const editProfileBtn = document.getElementById('editProfileBtn');
    const profileView = document.getElementById('profileView');
    const profileForm = document.getElementById('profileForm');
    const cancelEditBtn = document.getElementById('cancelEditBtn');

    if (editProfileBtn && profileView && profileForm) {
        editProfileBtn.addEventListener('click', function() {
            profileView.classList.add('d-none');
            profileForm.classList.remove('d-none');
            editProfileBtn.classList.add('d-none');
        });

        cancelEditBtn.addEventListener('click', function() {
            profileView.classList.remove('d-none');
            profileForm.classList.add('d-none');
            editProfileBtn.classList.remove('d-none');
        });
    }

    // 修改密码表单验证
    const changePasswordForm = document.getElementById('changePasswordForm');
    if (changePasswordForm) {
        changePasswordForm.addEventListener('submit', function(e) {
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            // 验证密码长度和复杂度
            if (newPassword.length < 8) {
                e.preventDefault();
                alert('密码长度至少需要8位');
                return;
            }

            if (!/[a-zA-Z]/.test(newPassword) || !/[0-9]/.test(newPassword)) {
                e.preventDefault();
                alert('密码必须包含字母和数字');
                return;
            }

            // 验证两次输入是否一致
            if (newPassword !== confirmPassword) {
                e.preventDefault();
                alert('两次输入的密码不一致');
            }
        });
    }
});
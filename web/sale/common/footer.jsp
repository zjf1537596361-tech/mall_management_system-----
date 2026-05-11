<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<footer class="bg-white py-4 mt-5" style="border-top: 1px solid #e8e8e8;">
  <div class="container">
    <div class="row align-items-center">
      <div class="col-md-6 text-center text-md-start mb-2 mb-md-0">
        <span class="fw-bold" style="letter-spacing: 1px;">SALES</span>
        <span class="text-muted ms-3" style="font-size: 0.85rem;">&copy; 2023 商城管理系统. All rights reserved.</span>
      </div>
      <div class="col-md-6 text-center text-md-end">
        <span class="text-muted" style="font-size: 0.85rem;">当前时间: <span id="footerCurrentTime"></span></span>
      </div>
    </div>
  </div>
</footer>

<script>
  function updateFooterTime() {
    const now = new Date();
    document.getElementById('footerCurrentTime').textContent = now.toLocaleString('zh-CN', {
      year: 'numeric', month: '2-digit', day: '2-digit',
      hour: '2-digit', minute: '2-digit', second: '2-digit', hour12: false
    });
  }
  updateFooterTime();
  setInterval(updateFooterTime, 1000);
</script>
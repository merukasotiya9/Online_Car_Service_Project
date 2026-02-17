<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<style>
.admin-footer{
    background:#f8f9fa;
    border-top:2px solid #dee2e6;
    padding:30px 20px;
    margin-top:40px;
}

.admin-footer h6{
    font-weight:600;
    margin-bottom:8px;
}

.admin-footer p{
    margin:0;
    color:#6c757d;
    font-size:14px;
}

.footer-box{
    background:#ffffff;
    border-radius:10px;
    padding:20px;
    box-shadow:0 4px 10px rgba(0,0,0,0.05);
}
</style>

<!-- FOOTER START -->
<div class="admin-footer">
    <div class="container-fluid">
        <div class="footer-box text-center">

            <h6>Admin Dashboard</h6>
            <p>Secure management panel for services & sub-services</p>
            <p class="mt-2">
                © <%= java.time.Year.now() %> All Rights Reserved
            </p>

        </div>
    </div>
</div>
<!-- FOOTER END -->

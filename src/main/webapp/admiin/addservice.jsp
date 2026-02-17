<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Service | Admin</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Bootstrap CSS -->
<link href="css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">

<style>
/* PAGE BACKGROUND */
body{
    background:#f4f6f9;
    font-family:'Segoe UI', sans-serif;
}

/* MAIN CONTENT FIX */
.content{
    margin-left:250px; /* sidebar width */
    padding:30px;
}

/* CARD STYLE */
.service-card{
    background:#ffffff;
    border-radius:14px;
    padding:30px;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
}

/* PAGE TITLE */
.page-title{
    font-weight:600;
    margin-bottom:5px;
}

.page-subtitle{
    color:#6c757d;
    font-size:14px;
}

/* FORM INPUT */
.form-control{
    border-radius:8px;
    padding:10px 14px;
}

/* BUTTON */
.btn-service{
    background:#0d6efd;
    border:none;
    padding:10px 25px;
    border-radius:8px;
    font-weight:500;
}

.btn-service:hover{
    background:#0b5ed7;
}

/* ICON HEADER */
.service-header{
    display:flex;
    align-items:center;
    gap:12px;
    margin-bottom:20px;
}

.service-header i{
    font-size:26px;
    color:#0d6efd;
}
</style>
</head>

<body>

<div class="container-xxl position-relative p-0">

    <!-- SIDEBAR -->
    <%@ include file="sideber.jsp" %>

    <!-- HEADER -->
    <%@ include file="header.jsp" %>

    <!-- CONTENT -->
    <div class="content">

        <!-- PAGE HEADER -->
        <div class="mb-4">
            <h4 class="page-title">Service Management</h4>
            <p class="page-subtitle">Add and manage website services</p>
        </div>

        <!-- FORM CARD -->
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                <div class="service-card">

                    <div class="service-header">
                        <i class="fas fa-briefcase"></i>
                        <h5 class="mb-0">Add New Service</h5>
                    </div>

                    <form method="post" action="../Admincontroller" enctype="multipart/form-data">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Service Name</label>
                            <input type="text" name="servicename" class="form-control"
                                   placeholder="Enter service name" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Service Image</label>
                            <input type="file" name="image" class="form-control" required>
                        </div>

                        <div class="text-end">
                            <button type="submit" name="action" value="addservices"
                                    class="btn btn-service">
                                <i class="fas fa-plus me-1"></i> Add Service
                            </button>
                        </div>

                    </form>

                </div>
            </div>
        </div>

        <!-- FOOTER -->
        <%@ include file="footer.jsp" %>

    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CSS (required for styles) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #dee2e6, #adb5bd);
            min-height: 100vh;
            margin: 0;
            padding: 0;
        }

        .login-card {
            width: 100%;
            max-width: 400px;
            background-color: #fff;
            border-radius: 10px;
        }
    </style>
</head>
<body>
    <%@ include file = "Header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">
    <div class="card shadow-lg p-4 login-card" style="width: 100%; max-width: 450px;">
        <h3 class="text-center mb-4 text-primary">Customer Login</h3>
        <form method="post" action="customercontroller">
            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <div class="input-group">
                    <span class="input-group-text bg-danger text-white"><i class="fas fa-envelope"></i></span>
                    <input type="email" name="email" id="email" class="form-control border-danger" placeholder="Enter your email" required>
                </div>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-danger text-white"><i class="fas fa-lock"></i></span>
                    <input type="password" name="password" id="password" class="form-control border-danger" placeholder="Enter your password" required>
                </div>
            </div>

            <div class="mb-3 text-end">
                <a href="forgotPassword.jsp" class="text-decoration-none">Forgot Password?</a>
            </div>

            <button type="submit" name="action" value="login" class="btn btn-primary w-100">Login</button>
        </form>
    </div>
</div>

<!-- Bootstrap & Font Awesome -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

   <%@ include file="footer.jsp" %>

</body>
</html>

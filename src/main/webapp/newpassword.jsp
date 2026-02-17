<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(to right, #dee2e6, #adb5bd);
	min-height: 100vh;
	margin: 0;
	padding: 0;
}

.forgot-card {
	width: 100%;
	max-width: 400px;
	background-color: #fff;
	border-radius: 10px;
}
</style>
</head>
<body>
	<%@ include file="Header.jsp"%>

	<div class="container d-flex justify-content-center align-items-center"
		style="min-height: 100vh;">
		<div class="card shadow-lg p-4 forgot-card">
			<h3 class="text-center mb-4 text-primary">Password</h3>
			<form method="post" action="ForgotController">
				<div class="mb-3">
					<label for="newpassword" class="form-label">New Password</label>
					<div class="input-group">
						<span class="input-group-text bg-danger text-white"><i
							class="fas fa-envelope"></i></span> <input type="password" name="newpassword"
							id="newpassword" class="form-control border-danger"
							placeholder="Enter your password" required>
					</div>
				</div>
				<div class="mb-3">
					<label for="confirmpassword" class="form-label">Confirm Password</label>
					<div class="input-group">
						<span class="input-group-text bg-danger text-white"><i
							class="fas fa-envelope"></i></span> <input type="password" name="confirmpassword"
							id="confirmpassword" class="form-control border-danger"
							placeholder="confirm your password" required>
					</div>
				</div>

				<button type="submit" name="action" value="Confirm"
					class="btn btn-primary w-100">Change Password</button>
			</form>
			<div class="mt-3 text-center">
				<a href="login.jsp" class="text-decoration-none">Back to Login</a>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<%@ include file="footer.jsp"%>
</body>
</html>

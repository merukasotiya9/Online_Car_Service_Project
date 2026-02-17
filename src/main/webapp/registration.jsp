<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Go-Mechanic</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Barlow:wght@600;700&family=Ubuntu:wght@400;500&display=swap" rel="stylesheet"> 

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="css/style.css" rel="stylesheet">
        <style>
        body {
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
            min-height: 100vh;
        }

        .register-card {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        label {
            font-weight: 500;
        }
    </style>
     <style>
        body {
            background: linear-gradient(to right, #f8f9fa, #e9ecef);
            min-height: 100vh;
        }

        .register-card {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        .form-icon {
            position: absolute;
            top: 50%;
            left: 12px;
            transform: translateY(-50%);
            color: #0d6efd;
        }

        .input-group {
            position: relative;
        }

        .input-group input,
        .input-group textarea {
            padding-left: 2.2rem;
        }

        label {
            font-weight: 500;
        }
    </style>
</head>
<body>
    <%@ include file = "Header.jsp" %>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh;">
    <div class="register-card" style="width: 100%; max-width: 650px;">
        <h3 class="text-center mb-4 text-primary">Customer Registration</h3>
        <form method="post" action="customercontroller">
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label for="fname">First Name</label>
                    <div class="input-group">
                        <span class="input-group-text bg-danger text-white"><i class="fas fa-user"></i></span>
                        <input type="text" name="firstname" id="fname" class="form-control border-danger" placeholder="Enter first name" required>
                    </div>
                </div>
                <div class="col-md-6 mb-3">
                    <label for="lname">Last Name</label>
                    <div class="input-group">
                        <span class="input-group-text bg-danger text-white"><i class="fas fa-user"></i></span>
                        <input type="text" name="lastname" id="lname" class="form-control border-danger" placeholder="Enter last name" required>
                    </div>
                </div>
            </div>

            <div class="mb-3">
                <label for="email">Email</label>
                <div class="input-group">
                    <span class="input-group-text bg-danger text-white"><i class="fas fa-envelope"></i></span>
                    <input type="email" name="email" id="email" class="form-control border-danger" placeholder="Enter your email" required>
                </div>
            </div>

            <div class="mb-3">
                <label for="mobile">Mobile No</label>
                <div class="input-group">
                    <span class="input-group-text bg-danger text-white"><i class="fas fa-phone"></i></span>
                    <input type="text" name="mobileno" id="mobile" class="form-control border-danger" placeholder="Enter your mobile number" required>
                </div>
            </div>

            <div class="mb-3">
                <label for="address">Address</label>
                <div class="input-group">
                    <span class="input-group-text bg-danger text-white"><i class="fas fa-map-marker-alt"></i></span>
                    <textarea name="address" id="address" class="form-control border-danger" rows="2" placeholder="Enter your full address" required></textarea>
                </div>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label for="city">City</label>
                    <div class="input-group">
                        <span class="input-group-text bg-danger text-white"><i class="fas fa-city"></i></span>
                        <input type="text" name="city" id="city" class="form-control border-danger" placeholder="Enter city" required>
                    </div>
                </div>
                <div class="col-md-4 mb-3">
                    <label for="state">State</label>
                    <div class="input-group">
                        <span class="input-group-text bg-danger text-white"><i class="fas fa-flag-usa"></i></span>
                        <input type="text" name="state" id="state" class="form-control border-danger" placeholder="Enter state" required>
                    </div>
                </div>
                <div class="col-md-2 mb-3">
                    <label for="pincode">Pin Code</label>
                    <div class="input-group">
                        <span class="input-group-text bg-danger text-white"><i class="fas fa-location-arrow"></i></span>
                        <input type="text" name="pincode" id="pincode" class="form-control border-danger" placeholder="PIN" required>
                    </div>
                </div>
            </div>

            <!-- Gender -->
            <div class="mb-3">
                <label>Gender</label><br>
                <div class="form-check form-check-inline">
                    <input class="form-check-input border-danger" type="radio" name="gender" id="male" value="Male" required>
                    <label class="form-check-label" for="male"><i class="fas fa-mars text-danger"></i> Male</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input border-danger" type="radio" name="gender" id="female" value="Female">
                    <label class="form-check-label" for="female"><i class="fas fa-venus text-danger"></i> Female</label>
                </div>
            </div>

            <div class="mb-3">
                <label for="password">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-danger text-white"><i class="fas fa-lock"></i></span>
                    <input type="password" name="password" id="password" class="form-control border-danger" placeholder="Create a password" required>
                </div>
            </div>

            <button type="submit" class="btn btn-primary w-100" name="action" value="register">Register</button>
        </form>
    </div>
</div>
<%@ include file="footer.jsp" %>

<!-- Bootstrap & Font Awesome -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

</body>
</html>
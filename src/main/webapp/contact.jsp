<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>Go Mechanic</title>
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
</head>

<body>
    
    <%@ include file = "Header.jsp" %>

  <!-- Page Header Start -->
<div class="container-fluid page-header mb-5 p-0" style="background-color: #3498db;">
    <div class="container-fluid page-header-inner py-5">
        <div class="container text-center">
            <h1 class="display-3 text-white mb-3 animated slideInDown">Contact Us</h1>
        </div>
    </div>
</div>
<!-- Page Header End -->

<!-- Contact Section Start -->
<div class="container-xxl py-5">
    <div class="container">

        <!-- Section Title -->
        <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
            <h1 class="text-primary text-uppercase"> Get in Touch </h1>
            <h4 class="mb-5">Let’s Connect</h4>
        </div>

        <!-- Contact Info -->
        <div class="row g-4">
            <div class="col-md-4">
                <div class="bg-light d-flex flex-column p-4 h-100 justify-content-center">
                    <h5 class="text-uppercase mb-3"> Booking </h5>
                    <p><i class="fa fa-envelope text-primary me-2"></i>book@example.com</p>
                    <p><i class="fa fa-phone text-primary me-2"></i>+91 98765 43210</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="bg-light d-flex flex-column p-4 h-100 justify-content-center">
                    <h5 class="text-uppercase mb-3"> General Inquiry </h5>
                    <p><i class="fa fa-envelope text-primary me-2"></i>info@example.com</p>
                    <p><i class="fa fa-phone text-primary me-2"></i>+91 90123 45678</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="bg-light d-flex flex-column p-4 h-100 justify-content-center">
                    <h5 class="text-uppercase mb-3"> Tech Support </h5>
                    <p><i class="fa fa-envelope text-primary me-2"></i>tech@example.com</p>
                    <p><i class="fa fa-phone text-primary me-2"></i>+91 99887 66554</p>
                </div>
            </div>
        </div>

        <!-- Office Hours & Social Media -->
        <div class="row g-4 mt-4">
            <div class="col-md-6">
                <div class="bg-light p-4 h-100">
                    <h5 class="text-uppercase mb-3"> Office Hours </h5>
                    <p><strong>Monday - Friday:</strong> 9:00 AM to 9:00 PM</p>
                    <p><strong>Saturday:</strong> 10:00 AM to 2:00 PM</p>
                    <p><strong>Sunday:</strong> Closed</p>
                </div>
            </div>

            <div class="col-md-6">
                <div class="bg-light p-4 h-100">
                    <p>
                        <a href="#" class="text-primary me-3"><i class="fab fa-facebook fa-lg"></i></a>
                        <a href="#" class="text-primary me-3"><i class="fab fa-instagram fa-lg"></i></a>
                        <a href="#" class="text-primary"><i class="fab fa-linkedin fa-lg"></i></a>
                    </p>
                    <p>Follow us for latest updates and customer support.</p>
                </div>
            </div>
        </div>

        <!-- Map + Form -->
        <div class="row g-4 mt-4">
            <!-- Ahmedabad Map -->
            <div class="col-md-6 wow fadeIn" data-wow-delay="0.1s">
                <iframe class="rounded w-100 h-100" style="min-height: 350px; border: none;"
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3670.287961292355!2d72.53146591477055!3d23.08044178493309!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x395e84f79bfa4c8f%3A0xd680f9b7a0c18a2a!2sAhmedabad%2C%20Gujarat!5e0!3m2!1sen!2sin!4v1611234567890!5m2!1sen!2sin"
                    allowfullscreen="" loading="lazy"></iframe>
            </div>

            <!-- Request a Call Back Form -->
            <div class="col-md-6 wow fadeInUp" data-wow-delay="0.2s">
                <h5 class="mb-4">Contact Us</h5>
                <p>Fill in your details and our team will reach out to you shortly.</p>
                <form action="requestCallBackHandler.jsp" method="POST">
                    <div class="row g-3">
                        <!-- Full Name -->
                        <div class="col-12">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="fullname" name="fullname" placeholder="Full Name" required>
                                <label for="fullname">Full Name</label>
                            </div>
                        </div>

                        <!-- Mobile Number -->
                        <div class="col-12">
                            <div class="form-floating">
                                <input type="tel" class="form-control" id="mobile" name="mobile" placeholder="Mobile Number" pattern="[0-9]{10}" required>
                                <label for="mobile">Mobile Number</label>
                            </div>
                        </div>

                        <!-- Submit -->
                        <div class="col-12">
                            <button class="btn btn-primary w-100 py-3" type="submit">Request Call Back</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

    </div>
</div>
<!-- Contact Section End -->

	<%@ include file = "footer.jsp" %>

    <!-- Back to Top -->
    <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>


    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/counterup/counterup.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="lib/tempusdominus/js/moment.min.js"></script>
    <script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Template Javascript -->
    <script src="js/main.js"></script>
</body>

</html>
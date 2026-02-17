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
    <%@ include file="Header.jsp" %>
<!-- Page Header Start -->
<div class="container-fluid page-header mb-5 p-0" style="background-color: #3498db;"> <!-- Plain color background -->
    <div class="container-fluid page-header-inner py-5">
        <div class="container text-center">
            <h1 class="display-3 text-white mb-3 animated slideInDown">What Our Clients Say</h1>
            <nav aria-label="breadcrumb">
                <!-- Breadcrumb removed, but can be added back if needed -->
            </nav>
        </div>
    </div>
</div>
<!-- Page Header End -->

<!-- Testimonial Start -->
<div class="container-xxl py-5 wow fadeInUp" data-wow-delay="0.1s">
    <div class="container">
        <div class="text-center">
            <h1 class="mb-5">Client Testimonials</h1>
        </div>
        <div class="owl-carousel testimonial-carousel position-relative">
            <!-- Testimonial 1 -->
            <div class="testimonial-item text-center">
                <img class="bg-light rounded-circle p-2 mx-auto mb-3 testimonial-img" src="img/testimonial-1.jpg" style="width: 100px; height: 100px;">
                <h5 class="mb-0">Purvi Sharma</h5>
                <p>Car Owner - Honda City</p>
                <div class="testimonial-text bg-light text-center p-4 rounded">
                    <p class="mb-0">"Amazing service! The technicians were quick, professional, and really helped me with my car’s engine issue. I highly recommend them!"</p>
                </div>
            </div>

            <!-- Testimonial 2 -->
            <div class="testimonial-item text-center">
                <img class="bg-light rounded-circle p-2 mx-auto mb-3 testimonial-img" src="img/testimonial-2.jpg" style="width: 100px; height: 100px;">
                <h5 class="mb-0">Sanjaya Mehta</h5>
                <p>Car Owner - Maruti Suzuki</p>
                <div class="testimonial-text bg-light text-center p-4 rounded">
                    <p class="mb-0">"I was really impressed with the quality of work. They fixed my brake issue in no time, and now my car runs smoothly again!"</p>
                </div>
            </div>

            <!-- Testimonial 3 -->
            <div class="testimonial-item text-center">
                <img class="bg-light rounded-circle p-2 mx-auto mb-3 testimonial-img" src="img/testimonial-3.jpg" style="width: 100px; height: 100px;">
                <h5 class="mb-0">Rajesh Gupta</h5>
                <p>Car Owner - Toyota Innova</p>
                <div class="testimonial-text bg-light text-center p-4 rounded">
                    <p class="mb-0">"The team was professional and fixed my car’s AC issue quickly. Excellent customer service and very reasonable prices!"</p>
                </div>
            </div>

            <!-- Testimonial 4 -->
            <div class="testimonial-item text-center">
                <img class="bg-light rounded-circle p-2 mx-auto mb-3 testimonial-img" src="img/testimonial-4.jpg" style="width: 100px; height: 100px;">
                <h5 class="mb-0">Priya Reddy</h5>
                <p>Car Owner - Hyundai Verna</p>
                <div class="testimonial-text bg-light text-center p-4 rounded">
                    <p class="mb-0">"Fantastic experience! They fixed my car’s transmission and made sure everything was working perfectly. Highly recommend their services!"</p>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Testimonial End -->

<!-- Custom CSS for "Shake" Animation on Click -->
<style>
    .testimonial-item {
        transition: transform 0.3s ease;
        cursor: pointer;
        margin: 0 auto;
        border-radius: 8px;
        box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1); /* Add shadow to give a card-like appearance */
        padding: 20px;
    }

    .testimonial-item:hover {
        transform: translateY(-10px);
        box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.2); /* Enhance shadow on hover */
    }

    .testimonial-item:active {
        animation: shake 0.5s ease;
    }

    @keyframes shake {
        0% { transform: translateX(0); }
        25% { transform: translateX(-10px); }
        50% { transform: translateX(10px); }
        75% { transform: translateX(-10px); }
        100% { transform: translateX(0); }
    }

    /* Add hover effect to images */
    .testimonial-img:hover {
        transform: scale(1.1);
        transition: transform 0.3s ease;
    }

    /* Optional: Add shadow to text */
    .testimonial-text {
        text-shadow: 1px 1px 5px rgba(0, 0, 0, 0.3); 
    }
</style>

<%@ include file="footer.jsp" %>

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
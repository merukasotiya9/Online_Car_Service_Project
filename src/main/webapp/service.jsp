<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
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
<div class="container-fluid page-header mb-5 p-0" 
     style="background-image: url(https://axleaddict.com/.image/t_share/MTk5NDI5MTk3ODU1MjA1MzI2/shutterstock_2287564617.jpg); 
            background-size: cover; 
            background-position: center; 
            height: 60vh; 
            min-height: 400px; 
            display: flex; 
            align-items: center; 
            justify-content: center;">
    <div class="container text-center">
        <h1 class="display-3 text-white mb-3 animated slideInDown">Services</h1>
        <!-- Optional breadcrumb -->
        <!--
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center text-uppercase">
                <li class="breadcrumb-item"><a href="#">Home</a></li>
                <li class="breadcrumb-item"><a href="#">Pages</a></li>
                <li class="breadcrumb-item text-white active" aria-current="page">Services</li>
            </ol>
        </nav>
        -->
    </div>
</div>
<!-- Page Header End -->

    
<!-- Services Start -->
<div class="container-xxl py-5">
    <div class="container">
        <div class="text-center wow fadeInUp mb-5" data-wow-delay="0.1s">
            <h1 class="mb-4"> Premium Car Services</h1>
        </div>
        <div class="row g-4">
            <!-- 1. Car Wash -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.1s">
                <div class="d-flex py-4 px-3 bg-light rounded">
                    <i class="fa fa-shower fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Fast Car Wash</h5>
                        <p class="mb-0">Eco-friendly interior & exterior cleaning done in minutes.</p>
                         <a href="booking.jsp" class="btn btn-outline-light btn-sm">Book Now</a>
                    </div>
                </div>
            </div>
            <!-- 2. Engine Diagnostics -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.2s">
                <div class="d-flex py-4 px-3 rounded">
                    <i class="fa fa-tachometer-alt fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Engine Diagnostics</h5>
                        <p class="mb-0">Real-time scanning to detect faults & optimize performance.</p>
                    </div>
                </div>
            </div>
            <!-- 3. Tire & Wheel Service -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.3s">
                <div class="d-flex py-4 px-3 bg-light rounded">
                    <i class="fa fa-car-side fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Tire & Wheel Care</h5>
                        <p class="mb-0">Wheel alignment, balancing, rotation & inspection services.</p>
                    </div>
                </div>
            </div>
            <!-- 4. Battery Replacement -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.4s">
                <div class="d-flex py-4 px-3 rounded">
                    <i class="fa fa-car-battery fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Battery Check & Replace</h5>
                        <p class="mb-0">Accurate testing and quality battery replacement at doorstep.</p>
                    </div>
                </div>
            </div>
            <!-- 5. AC Service -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.5s">
                <div class="d-flex py-4 px-3 bg-light rounded">
                    <i class="fa fa-snowflake fa-3x text-primary me-4"></i>
                    <div>
                        <h5>AC Repair & Refill</h5>
                        <p class="mb-0">Full AC service, refrigerant refill, and cooling check.</p>
                    </div>
                </div>
            </div>
            <!-- 6. Oil Change -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.6s">
                <div class="d-flex py-4 px-3 rounded">
                    <i class="fa fa-oil-can fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Oil & Filter Change</h5>
                        <p class="mb-0">Premium engine oil change and filter replacement service.</p>
                    </div>
                </div>
            </div>
            <!-- 7. Brake Service -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.7s">
                <div class="d-flex py-4 px-3 bg-light rounded">
                    <i class="fa fa-car-crash fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Brake Inspection</h5>
                        <p class="mb-0">Brake pad, rotor, and fluid checks for safety assurance.</p>
                    </div>
                </div>
            </div>
            <!-- 8. Suspension Repair -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.8s">
                <div class="d-flex py-4 px-3 rounded">
                    <i class="fa fa-tools fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Suspension Service</h5>
                        <p class="mb-0">Shock absorber and strut inspection with professional repair.</p>
                    </div>
                </div>
            </div>
            <!-- 9. Car Detailing -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.9s">
                <div class="d-flex py-4 px-3 bg-light rounded">
                    <i class="fa fa-spray-can fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Interior Detailing</h5>
                        <p class="mb-0">Steam cleaning, polishing, and seat shampooing packages.</p>
                    </div>
                </div>
            </div>
            <!-- 10. Headlight Restoration -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="1s">
                <div class="d-flex py-4 px-3 rounded">
                    <i class="fa fa-lightbulb fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Headlight Polish</h5>
                        <p class="mb-0">Foggy lights? We polish & restore to like-new condition.</p>
                    </div>
                </div>
            </div>
            <!-- 11. Windshield & Wipers -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="1.1s">
                <div class="d-flex py-4 px-3 bg-light rounded">
                    <i class="fa fa-wind fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Glass & Wiper Care</h5>
                        <p class="mb-0">Wiper blade replacement and windshield chip repair.</p>
                    </div>
                </div>
            </div>
            <!-- 12. Doorstep Car Service -->
            <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="1.2s">
                <div class="d-flex py-4 px-3 rounded">
                    <i class="fa fa-truck-pickup fa-3x text-primary me-4"></i>
                    <div>
                        <h5>Doorstep Service</h5>
                        <p class="mb-0">Convenient booking with home pick-up & drop facilities.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Services End -->

   

   	<%@ include file="footer.jsp"%>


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
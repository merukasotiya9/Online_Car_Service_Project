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
<div class="container-fluid page-header mb-5 p-0" 
     style="background-image: url('https://cdn.pixabay.com/photo/2016/11/29/03/56/teamwork-1867740_960_720.jpg'); background-size: cover; background-position: center; position: relative;">
    
    <!-- Blue overlay -->
    <div style="background-color: rgba(46, 149, 239, 0.8); width: 100%; height: 100%; position: absolute; top: 0; left: 0;"></div>

    <!-- Header Content -->
    <div class="container-fluid page-header-inner py-5 position-relative">
        <div class="container text-center">
            <h1 class="display-4 text-white fw-bold mb-0" style="letter-spacing: 2px;">Our Expert Technicians</h1>
        </div>
    </div>
</div>
<!-- Page Header End -->


   <!-- Custom Styles for Team -->
<style>
    .team-item {
        transition: 0.3s;
        border: 2px solid transparent;
        border-radius: 8px;
    }

    .team-item:hover {
        transform: scale(1.03);
        border-color: #0d6efd; /* Bootstrap primary color */
        box-shadow: 0 0 10px rgba(13, 110, 253, 0.4);
    }

    .team-item img {
        width: 100%;
        height: 300px;
        object-fit: cover;
        transition: 0.3s ease;
        border-radius: 5px 5px 0 0;
    }
</style>

<!-- Team Start -->
<div class="container-xxl py-5">
    <div class="container">
        <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
            <h6 class="text-primary text-uppercase">Technicians of Premium Car Service</h6>
            <h1 class="mb-5">Our Expert Technicians</h1>
        </div>
        <div class="row g-4">
            <!-- Team Member 1 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.1s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://www.autodrome-drummond.com/wp-content/uploads/2021/10/en-quoi-consiste-le-metier-d-expert-automobile.jpg" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Rajesh Kumar</h5>
                        <small>Expert in Engine Diagnostics</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 2 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.3s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://boyceautorepair.com/wp-content/uploads/2021/08/BOY-Blog-5-Signs-Your-Car-Might-Need-Its-Suspension-Repaired.jpg" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Rohit Sharma</h5>
                        <small>Brake & Suspension Specialist</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 3 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.5s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://www.aandjgarage.com/wp-content/uploads/2016/07/mechanic-1-1.jpg?quality=100.3018042807560" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Amit Verma</h5>
                        <small>Car AC & Cooling Expert</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 4 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.7s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://www.allstateautoexperts.com/wp-content/uploads/2021/04/transmission-repair-1024x684.jpeg" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Karan Mehra</h5>
                        <small>Transmission & Gearbox Expert</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 5 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.1s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://elmersautobody.com/wp-content/uploads/2017/09/Full-Auto-Body-Painting.png" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Mohit Joshi</h5>
                        <small>Automotive Paint & Bodywork</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 6 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.3s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://fixedopsdigital.s3.amazonaws.com/oem/volkswagen/service/4-wheel-alignment/VW-four-wheel-alignment-1200x900-min.jpg" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Yash Reddy</h5>
                        <small>Wheel Alignment Specialist</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 7 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.5s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://autorings.lv/wp-content/uploads/2022/11/adobestock_184188729.jpg" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Meet Patel</h5>
                        <small>Car Detailing & Interior Care</small>
                    </div>
                </div>
            </div>

            <!-- Team Member 8 -->
            <div class="col-lg-3 col-md-6 wow fadeInUp" data-wow-delay="0.7s">
                <div class="team-item">
                    <div class="position-relative overflow-hidden">
                        <img class="img-fluid" src="https://www.autotrainingcentre.com/wp-content/uploads/2020/04/become-an-auto-mechanic.jpg" alt="">
                    </div>
                    <div class="bg-light text-center p-4">
                        <h5 class="fw-bold mb-0">Ravi Deshmukh</h5>
                        <small>Battery & Electrical System Expert</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Team End -->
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
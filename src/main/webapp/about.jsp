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
    
<!-- About Us Start -->
<div class="container-xxl py-5 bg-light">
    <div class="container">
        <div class="row g-5 align-items-center">
            <div class="col-lg-6 wow fadeInLeft" data-wow-delay="0.1s">
                <img class="img-fluid rounded shadow" src="https://brightonpanelworks.com.au/wp-content/uploads/2022/05/mechanic-in-overalls-repairing-car-in-auto-repair-2021-08-29-22-51-18-utc-1.jpg" alt="About Us Image">
            </div>
            <div class="col-lg-6 wow fadeInRight" data-wow-delay="0.3s">
<!--                 <h6 class="text-primary text-uppercase">// About Us //</h6> -->
                <h2 class="mb-4">Driven by Passion, Powered by Experience</h2>
                <p class="mb-4">Premium Car Service is your trusted auto partner with years of experience in the automobile industry. Our commitment is to provide reliable, transparent and affordable car services using state-of-the-art technology and expert technicians.</p>
                <ul class="list-unstyled mb-4">
                    <li><i class="fa fa-check text-success me-2"></i> 15+ Years of Automotive Experience</li>
                    <li><i class="fa fa-check text-success me-2"></i> Certified & Skilled Technicians</li>
                    <li><i class="fa fa-check text-success me-2"></i> 100% Customer Satisfaction Guarantee</li>
                </ul>
<!--                 <a href="about.jsp" class="btn btn-primary py-3 px-5">Learn More</a> -->
            </div>
        </div>
    </div>
</div>
<!-- About Us End -->


    <!-- Why Choose Us -->
<section class="py-5 bg-light">
  <div class="container">
    <div class="row text-center">
      <div class="col-lg-12">
        <h3 class="fw-bold text-primary mb-4">Why Choose Us?</h3>
        <p class="lead">
          At <strong>Premium Car Service</strong>, we don’t just fix vehicles – we deliver a hassle-free, high-quality experience that puts your car and your convenience first. Here's what sets us apart:
        </p>

        <!-- First Row -->
        <div class="row mt-5">
          <div class="col-lg-4">
            <h5><i class="fa fa-user-cog text-success me-2"></i> Skilled & Certified Technicians</h5>
            <p>Our team of certified experts brings years of hands-on experience to every job, ensuring your car receives precise care and attention.</p>
          </div>
          <div class="col-lg-4">
            <h5><i class="fa fa-tools text-success me-2"></i> Advanced Diagnostic Tools</h5>
            <p>We use state-of-the-art equipment to accurately identify and resolve issues — fast, efficient, and reliable service every time.</p>
          </div>
          <div class="col-lg-4">
            <h5><i class="fa fa-award text-success me-2"></i> Assured Quality & Warranty</h5>
            <p>Every repair is backed by a service warranty, giving you peace of mind and trust in our work and the parts we use.</p>
          </div>
        </div>

        <!-- Second Row -->
        <div class="row mt-5">
          <div class="col-lg-4">
            <h5><i class="fa fa-wallet text-success me-2"></i> Honest & Transparent Pricing</h5>
            <p>No surprises. We offer upfront quotes and detailed explanations — you pay only for what’s needed, nothing extra.</p>
          </div>
          <div class="col-lg-4">
            <h5><i class="fa fa-stopwatch text-success me-2"></i> On-Time Service Promise</h5>
            <p>We value your time. Our commitment is to deliver every service quickly, without compromising on quality.</p>
          </div>
          <div class="col-lg-4">
            <h5><i class="fa fa-truck-pickup text-success me-2"></i> Free Pickup & Delivery</h5>
            <p>Enjoy true convenience with our complimentary doorstep vehicle pickup and drop service — no extra cost, just extra ease.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

    <!-- About Us Start -->
<section class="py-5 bg-light">
  <div class="container">
    <div class="text-center mb-5">
      <h3 class="fw-bold text-primary">About Premium Car Service</h3>
      <p class="lead mx-auto" style="max-width: 700px;">
        We offer more than just repairs — we deliver trust, transparency, and top-tier automotive care backed by certified professionals and cutting-edge technology.
      </p>
    </div>

    <div class="row g-4 text-center">
      <!-- Feature 1 -->
      <div class="col-md-6 col-lg-3">
        <div class="bg-white border rounded shadow-sm p-4 h-100">
          <img src="https://cdn-icons-png.flaticon.com/512/2721/2721234.png" alt="Certified Technicians" width="60" class="mb-3">
          <h6 class="fw-bold text-dark">Certified Experts</h6>
          <p class="small">Our team includes industry-certified professionals with hands-on experience in all car brands.</p>
        </div>
      </div>

      <!-- Feature 2 -->
      <div class="col-md-6 col-lg-3">
        <div class="bg-white border rounded shadow-sm p-4 h-100">
          <img src="https://cdn-icons-png.flaticon.com/512/747/747376.png" alt="Genuine Parts" width="60" class="mb-3">
          <h6 class="fw-bold text-dark">Genuine Spare Parts</h6>
          <p class="small">We only use 100% genuine OEM-approved spare parts for long-lasting performance and peace of mind.</p>
        </div>
      </div>

      <!-- Feature 3 -->
      <div class="col-md-6 col-lg-3">
        <div class="bg-white border rounded shadow-sm p-4 h-100">
          <img src="https://cdn-icons-png.flaticon.com/512/2991/2991114.png" alt="Fast Turnaround" width="60" class="mb-3">
          <h6 class="fw-bold text-dark">Quick Service</h6>
          <p class="small">Our streamlined processes ensure fast and efficient service without compromising on quality.</p>
        </div>
      </div>

      <!-- Feature 4 -->
      <div class="col-md-6 col-lg-3">
        <div class="bg-white border rounded shadow-sm p-4 h-100">
          <img src="https://cdn-icons-png.flaticon.com/512/684/684908.png" alt="Customer Satisfaction" width="60" class="mb-3">
          <h6 class="fw-bold text-dark">Customer First</h6>
          <p class="small">We believe in total transparency and exceptional customer support that puts you first.</p>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- About Us End -->
    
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
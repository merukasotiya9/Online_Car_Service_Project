<%@page import="java.sql.ResultSet"%>
<%@page import="com.util.DButil"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>Go-Mechanic</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" >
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
<!-- Company Highlights Start -->
<section class="py-5 bg-white">
    <div class="container text-center">
        <h2 class="text-primary fw-bold mb-5">Why Premium Car Service Stands Out</h2>
        <div class="row g-4">
            <!-- Years of Experience -->
            <div class="col-md-4">
                <div class="card border-0 shadow h-100">
                    <img src="https://thumbs.dreamstime.com/b/experiences-human-mind-pictured-as-word-inside-head-to-symbolize-relation-psyche-d-illustration-172336767.jpg" class="card-img-top" alt="Years of Experience">
                    <div class="card-body">
                        <h6 class="fw-bold">20+ Years of Expertise</h6>
                        <p class="text-muted small">Decades of trusted automotive service across India.</p>
                    </div>
                </div>
            </div>
            <!-- Awards -->
            <div class="col-md-4">
                <div class="card border-0 shadow h-100">
                    <img src="https://m.media-amazon.com/images/I/61dxog2p38L._AC_SY879_.jpg" class="card-img-top" alt="Awards">
                    <div class="card-body">
                        <h6 class="fw-bold">National Excellence Award</h6>
                        <p class="text-muted small">Recognized as one of India’s top car service brands in 2024.</p>
                    </div>
                </div>
            </div>
            <!-- Trust & Customer Satisfaction -->
            <div class="col-md-4">
                <div class="card border-0 shadow h-100">
                    <img src="https://d9s1543upwp3n.cloudfront.net/wp-content/uploads/2021/01/customer-1.jpg" class="card-img-top" alt="Trusted by Customers">
                    <div class="card-body">
                        <h6 class="fw-bold">1 Lakh+ Happy Customers</h6>
                        <p class="text-muted small">We’re trusted by car owners across cities for quality and care.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Company Highlights End -->
<%@ include file="Container.jsp" %>

<!-- Car Brands With Logos & Names Start -->
<section class="py-5 bg-white">
  <div class="container text-center">
    <h2 class="text-primary mb-4 fw-bold">We Service All Major Car Brands</h2>
    <div class="row row-cols-2 row-cols-sm-3 row-cols-md-4 row-cols-lg-6 g-4">

      <!-- Example brand card -->
      <div class="col">
        <div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
          <img src="https://www.pngmart.com/files/17/Maruti-Suzuki-Logo-PNG-Photo.png" alt="Maruti Suzuki" class="mb-2 brand-logo">
          <span class="brand-name">Maruti Suzuki</span>
        </div>
      </div>

      <!-- Repeat below blocks for each brand (same structure) -->
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://tse1.mm.bing.net/th?id=OIP.aZvY1KQP28moG8Dr-h2KBQHaEK&pid=Api&P=0&h=220" alt="Hyundai" class="mb-2 brand-logo"><span class="brand-name">Hyundai</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://wallpaperaccess.com/full/6578158.png" alt="Tata" class="mb-2 brand-logo"><span class="brand-name">Tata</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://logodownload.org/wp-content/uploads/2014/09/honda-autos-logo.png" alt="Honda" class="mb-2 brand-logo"><span class="brand-name">Honda</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://www.carlogos.org/logo/Mahindra-logo-2560x1440.png" alt="Mahindra" class="mb-2 brand-logo"><span class="brand-name">Mahindra</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://www.pngarts.com/files/3/Kia-Motors-Logo-PNG-Image.png" alt="Kia" class="mb-2 brand-logo"><span class="brand-name">KIA</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://pngimg.com/uploads/bmw/bmw_PNG99555.png" alt="BMW" class="mb-2 brand-logo"><span class="brand-name">BMW</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://logos-world.net/wp-content/uploads/2021/03/Audi-Logo-1995-2009.png" alt="Audi" class="mb-2 brand-logo"><span class="brand-name">Audi</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://logos-world.net/wp-content/uploads/2020/05/Mercedes-Benz-Logo.png" alt="Mercedes" class="mb-2 brand-logo"><span class="brand-name">Mercedes</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="http://www.pngall.com/wp-content/uploads/2016/04/Toyota-Logo-Free-Download-PNG.png" alt="Toyota" class="mb-2 brand-logo"><span class="brand-name">Toyota</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="https://wallpapers.com/images/hd/ford-logo-png-for-print-materials-xhb-pj2bf7wgqulkfduu.png" alt="Ford" class="mb-2 brand-logo"><span class="brand-name">Ford</span></div></div>
      <div class="col"><div class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100"><img src="http://www.carlogos.org/logo/Peugeot-logo-2010-1920x1080.png" alt="Peugeot" class="mb-2 brand-logo"><span class="brand-name">Peugeot</span></div></div>

    </div>
  </div>
</section>

<style>
  .brand-card {
    transition: all 0.3s ease;
    cursor: pointer;
  }

  .brand-card:hover {
    background-color: #0d6efd;
    transform: scale(1.03);
    color: #fff;
  }

  .brand-card:hover .brand-name {
    color: #fff;
    font-weight: 700;
  }

  .brand-logo {
    max-height: 60px;
    transition: transform 0.3s ease;
  }

  .brand-card:active .brand-logo {
    transform: scale(0.9);
  }

  .brand-name {
    font-weight: 700;
    letter-spacing: 0.5px;
  }
</style>
<!-- Car Brands With Logos & Names End -->



<!-- Stats Start -->
<div class="container-fluid bg-primary bg-gradient text-white py-5">
    <div class="container">
        <div class="row g-5 text-center">
            <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.1s">
                <i class="fa fa-smile fa-3x mb-3 text-white"></i>
                <h2 class="mb-2" data-toggle="counter-up">4500</h2>
                <p class="mb-0">Happy Customers</p>
            </div>
            <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.3s">
                <i class="fa fa-tools fa-3x mb-3 text-white"></i>
                <h2 class="mb-2" data-toggle="counter-up">8200</h2>
                <p class="mb-0">Vehicles Serviced</p>
            </div>
            <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.5s">
                <i class="fa fa-user-tie fa-3x mb-3 text-white"></i>
                <h2 class="mb-2" data-toggle="counter-up">30</h2>
                <p class="mb-0">Expert Technicians</p>
            </div>
            <div class="col-md-6 col-lg-3 wow fadeInUp" data-wow-delay="0.7s">
                <i class="fa fa-calendar-check fa-3x mb-3 text-white"></i>
                <h2 class="mb-2" data-toggle="counter-up">15</h2>
                <p class="mb-0">Years of Excellence</p>
            </div>
        </div>
    </div>
</div>
<!-- Stats End -->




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
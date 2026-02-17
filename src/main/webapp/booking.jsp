<%@page import="com.Dao.CustomerDao"%>
<%@page import="com.model.CdataModel"%>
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
<link
	href="https://fonts.googleapis.com/css2?family=Barlow:wght@600;700&family=Ubuntu:wght@400;500&display=swap"
	rel="stylesheet">

<!-- Icon Font Stylesheet -->
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css"
	rel="stylesheet">

<!-- Libraries Stylesheet -->
<link href="lib/animate/animate.min.css" rel="stylesheet">
<link href="lib/owlcarousel/assets/owl.carousel.min.css"
	rel="stylesheet">
<link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css"
	rel="stylesheet" />

<!-- Customized Bootstrap Stylesheet -->
<link href="css/bootstrap.min.css" rel="stylesheet">

<!-- Template Stylesheet -->
<link href="css/style.css" rel="stylesheet">
</head>

<body>
<%@ include file="Header.jsp"%>

<!-- Page Header Start -->
<div class="container-fluid page-header mb-5 p-0" style="background-color: #2E95EF;">
  <div class="container-fluid page-header-inner py-5 text-center" style="background-color: 3498db;">
    <div class="container">
      <div class="row align-items-center">
        <!-- Car Logo on the left -->
        <div class="col-2 text-start">
          <img src="https://content.wepik.com/statics/26126988/preview-page0.jpg" alt="Car Service Logo" style="max-width: 80px; border: 3px solid #e67e22; padding: 5px;">
        </div>
        <!-- Title in the center with a stylish border -->
        <div class="col-10 d-flex justify-content-center align-items-center">
          <h1 class="display-3 text-white mb-3" style="font-family: 'Arial', sans-serif; border-bottom: 5px solid #e67e22; padding-bottom: 10px;">
            Book Your Car Service
          </h1>
        </div>
      </div>
    </div>
  </div>
</div>
<!-- Page Header End -->

<!-- Include Font Awesome if not already -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

		<%
			int subserviceid = Integer.parseInt(request.getParameter("subserviceid"));
			String price = request.getParameter("price");
			CdataModel model =(CdataModel) session.getAttribute("model");
		%>
    <div class="row justify-content-center">
      <div class="col-lg-8">
        <div class="card shadow-lg border-0">
          <div class="card-body p-5">
            <form action="customercontroller" method="post">
              <div class="row g-4">

                <!-- Full Name -->
                <div class="col-md-6">
                  <label class="form-label fw-semibold">Full Name</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-user"></i></span>
                    <input type="text" class="form-control form-control-lg border-primary" name="firstname" value="<%= model.getFirstname() %>" required>
                  </div>
                </div>

				 <!-- Last Name -->
                <div class="col-md-6">
                  <label class="form-label fw-semibold">Last Name</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-user"></i></span>
                    <input type="text" class="form-control form-control-lg border-primary" name="lastname" value="<%= model.getLastname() %>" required>
                  </div>
                </div>
                <!-- Email -->
                <div class="col-md-6">
                  <label class="form-label fw-semibold">Email Address</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-envelope"></i></span>
                    <input type="email" class="form-control form-control-lg border-primary" name="email" value="<%= model.getEmail()%>" required>
                  </div>
                </div>

                <!-- Phone -->
                <div class="col-md-6">
                  <label class="form-label fw-semibold">Phone Number</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-phone"></i></span>
                    <input type="tel" class="form-control form-control-lg border-primary" name="mobileno" value="<%= model.getMobileno()%>"  required>
                  </div>
                </div>
					
					<!-- SubServiceName -->
                <div class="col-md-6">
                  <label class="form-label fw-semibold">SubService Name</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-phone"></i></span>
                    <input type="text" class="form-control form-control-lg border-primary" readonly="readonly" value="<%= new CustomerDao().getSubServiceName(subserviceid)%>" required>
                  </div>
                </div>
					
                <!-- Price -->
                <div class="col-md-6">
                  <label class="form-label fw-semibold">Price</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-calendar-alt"></i></span>
                    <input type="text" class="form-control form-control-lg border-primary" readonly="readonly" name="price" value="<%= price %>" required>
                  </div>
                </div>

                <!-- Pickup Address -->
                <div class="col-12">
                  <label class="form-label fw-semibold">Address</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-location-dot"></i></span>
                    <input type="text" class="form-control form-control-lg border-primary" value="<%= model.getAddress()%>" required>
                  </div>
                </div>
                
                <!-- city -->
                <div class="col-12">
                  <label class="form-label fw-semibold">City</label>
                  <div class="input-group">
                    <span class="input-group-text bg-primary text-white"><i class="fa fa-location-dot"></i></span>
                    <input type="text" class="form-control form-control-lg border-primary" value="<%= model.getCity()%>" required>
                  </div>
                </div>
				<div>
					<input type="hidden" name="customerid" value="<%= model.getCustomerid() %>">
				</div>
				<div>
					<input type="hidden" name="subserviceid" value="<%= subserviceid %>">
				</div>

                <!-- Submit -->
                <div class="col-12 text-center">
                  <button type="submit" class="btn btn-primary btn-lg px-5 py-2 mt-2" name="action" value="Book">Book</button>
                </div> 

              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
<!-- Book Your Car Service End -->

<!-- Call To Action Start -->
<div class="container-xxl py-5 wow fadeInUp" data-wow-delay="0.1s">
  <div class="container">
    <div class="row g-4">
      <div class="col-lg-8 col-md-6">
        <h6 class="text-primary text-uppercase">// Need Assistance? //</h6>
        <h2 class="mb-4">Got Questions Before You Book?</h2>
        <p class="mb-0">We're here to help. Whether it’s about services, pricing, or pickup – feel free to reach out and speak to our service advisor anytime.</p>
      </div>
      <div class="col-lg-4 col-md-6">
        <div class="bg-primary d-flex flex-column justify-content-center text-center h-100 p-4">
          <h4 class="text-white mb-4">
            <i class="fa fa-phone-alt me-2"></i> +91 98765 43210
          </h4>
          <a href="contact.jsp" class="btn btn-secondary py-3 px-5">Contact Us <i class="fa fa-arrow-right ms-3"></i></a>
        </div>
      </div>
    </div>
  </div>
</div>
<!-- Call To Action End -->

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
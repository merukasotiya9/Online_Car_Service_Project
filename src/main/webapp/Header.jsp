<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Go-Mechanic</title>
<meta content="width=device-width, initial-scale=1.0" name="viewport">

<!-- Fonts & Icons -->
<link href="https://fonts.googleapis.com/css2?family=Barlow:wght@600;700&family=Ubuntu:wght@400;500&display=swap" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

<!-- Stylesheets -->
<link href="lib/animate/animate.min.css" rel="stylesheet">
<link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
<link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />
<link href="css/bootstrap.min.css" rel="stylesheet">
<link href="css/style.css" rel="stylesheet">

<style>
.nav-link.active {
    font-weight: bold;
    color: #0d6efd !important;
}
</style>
</head>

<body>

<!-- Navbar Start -->
<nav class="navbar navbar-expand-lg bg-white navbar-light shadow sticky-top p-0">
    <a href="index.jsp" class="navbar-brand d-flex align-items-center px-4 px-lg-5">
        <h2 class="m-0 text-primary">
            <i class="fa fa-car me-3"></i>Premium Car Services
        </h2>
    </a>
    <button type="button" class="navbar-toggler me-4" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarCollapse">
        <div class="navbar-nav ms-auto p-4 p-lg-0">
            <a href="index.jsp" class="nav-item nav-link <% if(request.getRequestURI().contains("index.jsp")) out.print("active"); %>">Home</a>
            <a href="about.jsp" class="nav-item nav-link <% if(request.getRequestURI().contains("about.jsp")) out.print("active"); %>">About Us</a>
            <a href="service.jsp" class="nav-item nav-link <% if(request.getRequestURI().contains("service.jsp")) out.print("active"); %>">Services</a>

            <div class="nav-item dropdown">
                <a href="#" class="nav-link dropdown-toggle <% if(request.getRequestURI().contains("booking") || request.getRequestURI().contains("team") || request.getRequestURI().contains("testimonial")) out.print("active"); %>" data-bs-toggle="dropdown">Pages</a>
                <div class="dropdown-menu fade-up m-0">
                    <a href="booking.jsp" class="dropdown-item">Booking</a>
                    <a href="team.jsp" class="dropdown-item">Technicians</a>
                    <a href="testimonial.jsp" class="dropdown-item">Testimonial</a>
                </div>
            </div>

            <a href="contact.jsp" class="nav-item nav-link <% if(request.getRequestURI().contains("contact.jsp")) out.print("active"); %>">Contact</a>
        </div>
    </div>

    <%-- Session Check for Login --%>
    <%
        String firstname = (String) session.getAttribute("firstname");
        String lastname = (String) session.getAttribute("lastname");
        boolean isLoggedIn = (firstname != null && lastname != null);
    %>

    <!-- Customer Dropdown -->
    <div class="dropdown me-4">
        <button class="btn btn-danger py-3 px-4 dropdown-toggle" type="button" id="customerDropdownBtn" data-bs-toggle="dropdown">
            <%= isLoggedIn ? firstname + " " + lastname : "Customer" %>
        </button>
        <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="customerDropdownBtn">
            <% if(isLoggedIn) { %>
                <li><a class="dropdown-item" href="profile.jsp">View Profile</a></li>
                <li><a class="dropdown-item" href="LogoutController">Logout</a></li>
            <% } else { %>
                <li><a class="dropdown-item" href="registration.jsp">Register</a></li>
                <li><a class="dropdown-item" href="login.jsp">Login</a></li>
            <% } %>
        </ul>
    </div>

</nav>
<!-- Navbar End -->

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

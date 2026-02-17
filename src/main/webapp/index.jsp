<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Go-Mechanic</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Favicon -->
<link rel="icon" href="img/favicon.ico">

<!-- Google Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com">
<link
	href="https://fonts.googleapis.com/css2?family=Barlow:wght@600;700&family=Ubuntu:wght@400;500&display=swap"
	rel="stylesheet">

<!-- Icon Fonts -->
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css"
	rel="stylesheet">

<!-- Libraries Styles -->
<link href="lib/animate/animate.min.css" rel="stylesheet">
<link href="lib/owlcarousel/assets/owl.carousel.min.css"
	rel="stylesheet">
<link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css"
	rel="stylesheet">

<!-- Bootstrap & Custom Styles -->
<link href="css/bootstrap.min.css" rel="stylesheet">
<link href="css/style.css" rel="stylesheet">
</head>
<body>

	<!-- Header Include -->
	<%@ include file="Header.jsp"%>

	<!-- Carousel Section -->
	<div class="container-fluid p-0 mb-5">
		<div id="header-carousel" class="carousel slide"
			data-bs-ride="carousel">

			<div class="carousel-inner">

				<!-- Slide 1 -->
				<div class="carousel-item active">
					<img class="w-100" src="http://wallpapercave.com/wp/sM9S73C.jpg"
						alt="Slide 1">
					<div class="carousel-caption d-flex align-items-center">
						<div class="container">
							<div class="row justify-content-center justify-content-lg-start">
								<div class="col-10 col-lg-7 text-center text-lg-start">
									<h1 class="text-white display-4 fw-bold animated slideInDown">Premium
										Car Services</h1>
									<!-- <p class="text-white mb-4">Fast, reliable, and affordable solutions for your vehicle.</p> -->
									<a href="service.jsp" class="btn btn-warning px-4 py-2">View
										Services</a>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!-- Slide 2 -->
				<div class="carousel-item">
					<img class="w-100"
						src="https://www.hdwallpapers.in/download/chevrolet_camaro_coupe_muscle_car_red_car_hd_cars-HD.jpg"
						alt="Slide 2">
					<div class="carousel-caption d-flex align-items-center">
						<div class="container">
							<div class="row justify-content-center justify-content-lg-start">
								<div class="col-10 col-lg-7 text-center text-lg-start">
									<h1 class="text-white display-4 fw-bold animated slideInDown"></h1>
									<!-- <p class="text-white mb-4"></p> -->
									<a href="team.jsp" class="btn btn-warning px-4 py-2">View
										Team</a>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

		</div>

		<!-- Carousel Controls -->
		<button class="carousel-control-prev" type="button"
			data-bs-target="#header-carousel" data-bs-slide="prev">
			<span class="carousel-control-prev-icon"></span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#header-carousel" data-bs-slide="next">
			<span class="carousel-control-next-icon"></span>
		</button>

	</div>

	<!-- Company Highlights Section -->
	<section class="py-5 bg-white">
		<div class="container text-center">
			<h2 class="text-primary fw-bold mb-5">Why Premium Car Service
				Stands Out</h2>
			<div class="row g-4">

				<!-- Years of Experience -->
				<div class="col-md-4">
					<div class="card border-0 shadow h-100">
						<img
							src="https://media.licdn.com/dms/image/v2/C5112AQFIl3g8SyTYOg/article-cover_image-shrink_720_1280/article-cover_image-shrink_720_1280/0/1586529571670?e=2147483647&v=beta&t=zMh8jCfx-_WyOxgehO1BO5CPCXMjPrQj2OJRPD4P_dY"
							class="card-img-top" alt="Years of Experience">
						<div class="card-body">
							<h6 class="fw-bold">20+ Years of Expertise</h6>
							<p class="text-muted small">Decades of trusted automotive
								service across India.</p>
						</div>
					</div>
				</div>

				<!-- Awards -->
				<div class="col-md-4">
					<div class="card border-0 shadow h-100">
						<img
							src="https://m.media-amazon.com/images/I/61dxog2p38L._AC_SY879_.jpg"
							class="card-img-top" alt="Awards">
						<div class="card-body">
							<h6 class="fw-bold">National Excellence Award</h6>
							<p class="text-muted small">Recognized as one of India’s top
								car service brands in 2024.</p>
						</div>
					</div>
				</div>

				<!-- Trust & Customer Satisfaction -->
				<div class="col-md-4">
					<div class="card border-0 shadow h-100">
						<img
							src="https://intelligentcontacts.com/wp-content/uploads/2020/01/intelligentcontacts-10-Ways-To-Make-Customers-Happy.jpg"
							class="card-img-top" alt="Trusted by Customers">
						<div class="card-body">
							<h6 class="fw-bold">1 Lakh+ Happy Customers</h6>
							<p class="text-muted small">We’re trusted by car owners
								across cities for quality and care.</p>
						</div>
					</div>
				</div>

			</div>
		</div>
	</section>

	<!-- Car Brands Section -->
	<section class="py-5 bg-white">
		<div class="container text-center">
			<h2 class="text-primary mb-4 fw-bold">We Service All Major Car
				Brands</h2>
			<div
				class="row row-cols-2 row-cols-sm-3 row-cols-md-4 row-cols-lg-6 g-4">

				<!-- Brand Example -->
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://www.pngmart.com/files/17/Maruti-Suzuki-Logo-PNG-Photo.png"
							alt="Maruti Suzuki" class="mb-2 brand-logo"> <span
							class="brand-name">Maruti Suzuki</span>
					</div>
				</div>

				<!-- Repeat for other brands -->
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://tse1.mm.bing.net/th?id=OIP.aZvY1KQP28moG8Dr-h2KBQHaEK&pid=Api&P=0&h=220"
							alt="Hyundai" class="mb-2 brand-logo"><span
							class="brand-name">Hyundai</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img src="https://wallpaperaccess.com/full/6578158.png" alt="Tata"
							class="mb-2 brand-logo"><span class="brand-name">Tata</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://logodownload.org/wp-content/uploads/2014/09/honda-autos-logo.png"
							alt="Honda" class="mb-2 brand-logo"><span
							class="brand-name">Honda</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://www.carlogos.org/logo/Mahindra-logo-2560x1440.png"
							alt="Mahindra" class="mb-2 brand-logo"><span
							class="brand-name">Mahindra</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://www.pngarts.com/files/3/Kia-Motors-Logo-PNG-Image.png"
							alt="Kia" class="mb-2 brand-logo"><span class="brand-name">KIA</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img src="https://pngimg.com/uploads/bmw/bmw_PNG99555.png"
							alt="BMW" class="mb-2 brand-logo"><span class="brand-name">BMW</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://logos-world.net/wp-content/uploads/2021/03/Audi-Logo-1995-2009.png"
							alt="Audi" class="mb-2 brand-logo"><span class="brand-name">Audi</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://logos-world.net/wp-content/uploads/2020/05/Mercedes-Benz-Logo.png"
							alt="Mercedes" class="mb-2 brand-logo"><span
							class="brand-name">Mercedes</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="http://www.pngall.com/wp-content/uploads/2016/04/Toyota-Logo-Free-Download-PNG.png"
							alt="Toyota" class="mb-2 brand-logo"><span
							class="brand-name">Toyota</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="https://wallpapers.com/images/hd/ford-logo-png-for-print-materials-xhb-pj2bf7wgqulkfduu.png"
							alt="Ford" class="mb-2 brand-logo"><span class="brand-name">Ford</span>
					</div>
				</div>
				<div class="col">
					<div
						class="brand-card border rounded p-3 shadow-sm bg-light d-flex flex-column align-items-center justify-content-center h-100">
						<img
							src="http://www.carlogos.org/logo/Peugeot-logo-2010-1920x1080.png"
							alt="Peugeot" class="mb-2 brand-logo"><span
							class="brand-name">Peugeot</span>
					</div>
				</div>
				<!-- Add more brands similarly -->
			</div>
		</div>

		<!-- Brand Card Hover Effect -->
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
	</section>

	<!-- Stats Section -->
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

	<!-- Footer Include -->
	<%@ include file="footer.jsp"%>

	<!-- Back to Top Button -->
	<a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top">
		<i class="bi bi-arrow-up"></i>
	</a>

	<!-- JS Libraries -->
	<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
	<script src="lib/wow/wow.min.js"></script>
	<script src="lib/easing/easing.min.js"></script>
	<script src="lib/waypoints/waypoints.min.js"></script>
	<script src="lib/counterup/counterup.min.js"></script>
	<script src="lib/owlcarousel/owl.carousel.min.js"></script>
	<script src="lib/tempusdominus/js/moment.min.js"></script>
	<script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
	<script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

	<!-- Custom JS -->
	<script src="js/main.js"></script>

</body>
</html>

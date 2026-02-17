<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
        }
        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            min-height: 100vh;
            background-color: #343a40;
            color: #fff;
            position: fixed;
        }
        .sidebar .sidebar-header {
            padding: 20px;
            background-color: #23272b;
            text-align: center;
            font-size: 1.3rem;
            font-weight: bold;
        }
        .sidebar .nav-link {
            color: #adb5bd;
        }
        .sidebar .nav-link:hover {
            background-color: #495057;
            color: #fff;
        }
        .sidebar .nav-link i {
            margin-right: 10px;
        }
        .sidebar .nav-link.active {
            background-color: #007bff;
            color: #fff;
        }

        /* Content Styles */
        .content {
            margin-left: 250px;
            padding: 20px;
            flex-grow: 1;
        }

        /* Collapsible submenu */
        .submenu {
            padding-left: 20px;
            display: none;
        }
        .submenu.show {
            display: block;
        }

        /* User Profile */
        .user-profile {
            text-align: center;
            padding: 15px 0;
        }
        .user-profile img {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            margin-bottom: 10px;
        }
        .user-profile h6 {
            margin: 0;
            font-weight: 600;
        }
        .user-profile span {
            font-size: 0.85rem;
            color: #ced4da;
        }
    </style>
</head>
<body>

<!-- Sidebar Start -->
<div class="sidebar d-flex flex-column">
    <div class="sidebar-header">
        <i class="fas fa-cogs me-2"></i>Admin Panel
    </div>

    <nav class="nav flex-column">
        <a class="nav-link active" href="dashboard.jsp"><i class="fas fa-tachometer-alt"></i>Dashboard</a>
        <a class="nav-link" href="Users.jsp"><i class="fas fa-users"></i>Users</a>

        <a class="nav-link" data-bs-toggle="collapse" href="#servicesMenu" role="button" aria-expanded="false" aria-controls="servicesMenu">
            <i class="fas fa-briefcase"></i>Services <i class="fas fa-chevron-down float-end"></i>
        </a>
        <div class="collapse submenu" id="servicesMenu">
            <a class="nav-link" href="addservice.jsp">Add Service</a>
            <a class="nav-link" href="addsubservice.jsp">Add Sub Services</a>
        </div>

        <a class="nav-link" href="Reports.jsp"><i class="fas fa-chart-line"></i>Reports</a>
        <a class="nav-link" href="Settings.jsp"><i class="fas fa-cog"></i>Settings</a>
        <a class="nav-link" href="Logout.jsp"><i class="fas fa-sign-out-alt"></i>Logout</a>
    </nav>
</div>
<!-- Sidebar End -->



<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

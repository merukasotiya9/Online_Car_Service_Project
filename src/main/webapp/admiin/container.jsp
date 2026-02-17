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
        .content {
            margin-left: 260px; /* assuming sidebar width */
            padding: 20px;
        }
        .card-icon {
            font-size: 2.5rem;
        }
        .widget {
            background-color: #fff;
            border-radius: 8px;
            padding: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
    </style>
</head>
<body>

<div class="content">

    <!-- Overview Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-3">
            <div class="widget d-flex align-items-center justify-content-between p-4">
                <i class="fas fa-shopping-cart text-primary card-icon"></i>
                <div class="ms-3">
                    <p class="mb-1">New Orders</p>
                    <h5 class="mb-0">1,245</h5>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="widget d-flex align-items-center justify-content-between p-4">
                <i class="fas fa-users text-success card-icon"></i>
                <div class="ms-3">
                    <p class="mb-1">New Users</p>
                    <h5 class="mb-0">532</h5>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="widget d-flex align-items-center justify-content-between p-4">
                <i class="fas fa-dollar-sign text-warning card-icon"></i>
                <div class="ms-3">
                    <p class="mb-1">Revenue Today</p>
                    <h5 class="mb-0">$4,321</h5>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="widget d-flex align-items-center justify-content-between p-4">
                <i class="fas fa-chart-line text-danger card-icon"></i>
                <div class="ms-3">
                    <p class="mb-1">Total Sales</p>
                    <h5 class="mb-0">12,450</h5>
                </div>
            </div>
        </div>
    </div>

    <!-- Charts Section -->
    <div class="row g-4 mb-4">
        <div class="col-lg-6">
            <div class="widget p-4">
                <div class="d-flex justify-content-between mb-3">
                    <h6 class="mb-0">Monthly Revenue</h6>
                    <a href="#">View All</a>
                </div>
                <canvas id="monthlyRevenueChart" height="200"></canvas>
            </div>
        </div>
        <div class="col-lg-6">
            <div class="widget p-4">
                <div class="d-flex justify-content-between mb-3">
                    <h6 class="mb-0">User Growth</h6>
                    <a href="#">View All</a>
                </div>
                <canvas id="userGrowthChart" height="200"></canvas>
            </div>
        </div>
    </div>

    <!-- Recent Activity Table -->
    <div class="row g-4 mb-4">
        <div class="col-12">
            <div class="widget p-4">
                <div class="d-flex justify-content-between mb-3">
                    <h6 class="mb-0">Recent Activities</h6>
                    <a href="#">See All</a>
                </div>
                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Activity</th>
                                <th>User</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Jan 21, 2026</td>
                                <td>Added a new product</td>
                                <td>Jane Doe</td>
                                <td><span class="badge bg-success">Completed</span></td>
                            </tr>
                            <tr>
                                <td>Jan 20, 2026</td>
                                <td>User registration</td>
                                <td>John Smith</td>
                                <td><span class="badge bg-primary">Pending</span></td>
                            </tr>
                            <tr>
                                <td>Jan 19, 2026</td>
                                <td>Order processed</td>
                                <td>Alex Johnson</td>
                                <td><span class="badge bg-success">Completed</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Widgets Section -->
    <div class="row g-4">
        <div class="col-md-4">
            <div class="widget">
                <h6 class="mb-3">Messages</h6>
                <div class="d-flex mb-2">
                    <img src="img/user.jpg" class="rounded-circle" style="width:40px;height:40px;">
                    <div class="ms-2">
                        <p class="mb-0"><strong>Jane Doe</strong></p>
                        <small>Hello! Can we meet today?</small>
                    </div>
                </div>
                <div class="d-flex mb-2">
                    <img src="img/user.jpg" class="rounded-circle" style="width:40px;height:40px;">
                    <div class="ms-2">
                        <p class="mb-0"><strong>Alex Smith</strong></p>
                        <small>Your report has been approved</small>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="widget">
                <h6 class="mb-3">Calendar</h6>
                <div id="calendar" style="height:250px; border:1px solid #ddd; border-radius:8px;"></div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="widget">
                <h6 class="mb-3">To-Do List</h6>
                <div class="d-flex mb-2">
                    <input class="form-control" type="text" placeholder="Add task">
                    <button class="btn btn-primary ms-2">Add</button>
                </div>
                <ul class="list-group mt-2">
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Finish monthly report
                        <button class="btn btn-sm btn-outline-danger"><i class="fa fa-times"></i></button>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Schedule team meeting
                        <button class="btn btn-sm btn-outline-danger"><i class="fa fa-times"></i></button>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Review new users
                        <button class="btn btn-sm btn-outline-danger"><i class="fa fa-times"></i></button>
                    </li>
                </ul>
            </div>
        </div>
    </div>

</div>

<!-- JS Libraries -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    // Sample Charts
    const monthlyRevenueCtx = document.getElementById('monthlyRevenueChart').getContext('2d');
    new Chart(monthlyRevenueCtx, {
        type: 'line',
        data: {
            labels: ['Jan','Feb','Mar','Apr','May','Jun','Jul'],
            datasets: [{
                label: 'Revenue',
                data: [1200, 1900, 3000, 5000, 2300, 4000, 4500],
                borderColor: '#007bff',
                backgroundColor: 'rgba(0,123,255,0.1)',
                fill: true,
                tension: 0.3
            }]
        }
    });

    const userGrowthCtx = document.getElementById('userGrowthChart').getContext('2d');
    new Chart(userGrowthCtx, {
        type: 'bar',
        data: {
            labels: ['Jan','Feb','Mar','Apr','May','Jun','Jul'],
            datasets: [{
                label: 'Users',
                data: [50, 100, 200, 250, 300, 350, 400],
                backgroundColor: '#28a745'
            }]
        }
    });
</script>

</body>
</html>

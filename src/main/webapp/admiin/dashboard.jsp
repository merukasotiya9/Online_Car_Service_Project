<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Home</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

<!-- FullCalendar -->
<link href="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.10/index.global.min.css" rel="stylesheet">

<style>
body{
    background:#f4f6f9;
    font-family:'Segoe UI', sans-serif;
}
.main-wrapper{
    display:flex;
    min-height:100vh;
}
.content{
    flex-grow:1;
    margin-left:250px;
    padding:20px;
}
.card-box{
    background:#fff;
    border-radius:12px;
    padding:20px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
}
.stat-card i{
    font-size:28px;
}
</style>
</head>

<body>

<div class="main-wrapper">

    <%@ include file="sideber.jsp" %>

    <div class="content">

        <%@ include file="header.jsp" %>

        <div class="container-fluid mt-4">

            <!-- WELCOME -->
            <div class="mb-4">
                <h3 class="fw-bold">Welcome Meru 👋</h3>
            </div>

            <!-- STATS -->
            <div class="row g-4 mb-4">
                <div class="col-md-3">
                    <div class="card-box stat-card d-flex justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Users</p>
                            <h4>120</h4>
                        </div>
                        <i class="fas fa-users text-primary"></i>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card-box stat-card d-flex justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Services</p>
                            <h4>18</h4>
                        </div>
                        <i class="fas fa-briefcase text-success"></i>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card-box stat-card d-flex justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Sub Services</p>
                            <h4>52</h4>
                        </div>
                        <i class="fas fa-layer-group text-warning"></i>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card-box stat-card d-flex justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Pending</p>
                            <h4>6</h4>
                        </div>
                        <i class="fas fa-clock text-danger"></i>
                    </div>
                </div>
            </div>

            <!-- CHARTS -->
            <div class="row g-4 mb-4">
                <div class="col-md-6">
                    <div class="card-box">
                        <h5 class="mb-3">Service Growth</h5>
                        <canvas id="serviceChart"></canvas>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card-box">
                        <h5 class="mb-3">Monthly Requests</h5>
                        <canvas id="requestChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- CALENDAR + QUICK -->
            <div class="row g-4">
                <div class="col-md-8">
                    <div class="card-box">
                        <h5 class="mb-3">Admin Calendar</h5>
                        <div id="calendar"></div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card-box mb-4">
                        <h5 class="mb-3">Quick Actions</h5>
                        <a href="addService.jsp" class="btn btn-primary w-100 mb-2">
                            <i class="fas fa-plus"></i> Add Service
                        </a>
                        <a href="addSubService.jsp" class="btn btn-success w-100 mb-2">
                            <i class="fas fa-layer-group"></i> Add Sub Service
                        </a>
                        <a href="users.jsp" class="btn btn-dark w-100">
                            <i class="fas fa-users"></i> Manage Users
                        </a>
                    </div>
                </div>
            </div>

        </div>

        <%@ include file="footer.jsp" %>

    </div>
</div>

<!-- JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.10/index.global.min.js"></script>

<script>
// CHARTS
new Chart(document.getElementById('serviceChart'), {
    type: 'line',
    data: {
        labels: ['Jan','Feb','Mar','Apr','May','Jun'],
        datasets: [{
            label: 'Services',
            data: [5,8,12,14,16,18],
            borderColor: '#0d6efd',
            tension: 0.4
        }]
    }
});

new Chart(document.getElementById('requestChart'), {
    type: 'bar',
    data: {
        labels: ['Jan','Feb','Mar','Apr','May','Jun'],
        datasets: [{
            label: 'Requests',
            data: [20,30,25,40,45,50],
            backgroundColor: '#198754'
        }]
    }
});

// CALENDAR
document.addEventListener('DOMContentLoaded', function() {
    var calendar = new FullCalendar.Calendar(
        document.getElementById('calendar'), {
        initialView: 'dayGridMonth',
        height: 450,
        events: [
            { title: 'Service Review', date: '2026-01-10' },
            { title: 'Client Meeting', date: '2026-01-18' }
        ]
    });
    calendar.render();
});
</script>

</body>
</html>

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
<title>Go-Mechanic - Sub Services</title>
<meta content="width=device-width, initial-scale=1.0" name="viewport">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
body {
    font-family: 'Arial', sans-serif;
    background: #f8f9fa;
}

/* ===== Sub-Service Cards ===== */
.subservice-card {
    border-radius: 15px;
    overflow: hidden;
    transition: transform 0.3s, box-shadow 0.3s;
    background: #fff;
}

.subservice-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

.subservice-card img {
    height: 250px;
    object-fit: cover;
    transition: transform 0.3s;
    width: 100%;
}

.subservice-card img:hover {
    transform: scale(1.05);
}

.subservice-card .card-title {
    font-size: 22px;
    font-weight: 700;
    color: #dc3545;
}

.subservice-card .card-body p {
    font-size: 14px;
    color: #6c757d;
}

.subservice-card .price {
    font-size: 18px;
    font-weight: 600;
    color: #0d6efd;
    margin-bottom: 15px;
}

.subservice-card .btn {
    border-radius: 8px;
    padding: 8px 20px;
    font-weight: 500;
    transition: background 0.3s;
}

.subservice-card .btn:hover {
    background-color: #084298;
    color: #fff;
}

/* Section Title */
.feature_part h2 {
    font-size: 32px;
    font-weight: 700;
}

.feature_part p {
    font-size: 16px;
    color: #6c757d;
}

@media (max-width:768px) {
    .subservice-card img {
        height: 200px;
    }
}
</style>

</head>
<body>

<%@ include file="Header.jsp"%>

<section class="feature_part py-5">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Our Sub-Services</h2>
            <p class="text-muted">Select a sub-service and book instantly</p>
        </div>

        <div class="row g-4">
        <%
            int serviceid = Integer.parseInt(request.getParameter("serviceid"));
            Connection con = new DButil().getConnectionData();
            String qry = "select * from subservice where serviceid=?";
            PreparedStatement pstmt = con.prepareStatement(qry);
            pstmt.setInt(1, serviceid);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
        %>
            <div class="col-lg-6 col-md-12">
                <div class="card subservice-card h-100 shadow-sm border-0">
                    <img src="<%=request.getContextPath()%>serviceimage/<%=rs.getString(6)%>" alt="Service Image">
                    <div class="card-body text-center">
                        <h5 class="card-title"><%= rs.getString(3) %></h5>
                        <p><%= rs.getString(4) %></p>
                        <div class="price">RS : <%= rs.getInt(5) %></div>
                        <a href="booking.jsp?subserviceid=<%=rs.getInt(1)%>&price=<%=rs.getString(5)%>" class="btn btn-primary">
                            BOOK NOW <i class="fas fa-play ms-1"></i>
                        </a>
                    </div>
                </div>
            </div>
        <%
            }
            con.close();
        %>
        </div>
    </div>
</section>

<%@ include file="footer.jsp"%>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

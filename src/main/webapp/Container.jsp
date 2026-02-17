<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.util.DButil"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Car Service Center</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: #f4f6f9;
    color: #333;
}

h2 {
    font-weight: 700;
}

.feature_part {
    padding: 60px 0;
}

.single_feature_post_text {
    background: #fff;
    padding: 25px;
    border-radius: 15px;
    margin-bottom: 30px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
    text-align: center;
}

.single_feature_post_text:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
}

.single_feature_post_text h3 {
    font-size: 24px;
    color: #dc3545;
    margin: 15px 0 10px 0;
}

.single_feature_post_text p {
    font-size: 14px;
    color: #6c757d;
}

.feature_btn {
    display: inline-block;
    margin-top: 10px;
    padding: 10px 22px;
    background: #0d6efd;
    color: #fff;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 500;
    transition: background 0.3s;
}

.feature_btn i {
    margin-left: 6px;
}

.feature_btn:hover {
    background: #084298;
    color: #fff;
}

.single_feature_post_text img {
    width: 100%;
    height: 250px;
    object-fit: cover;
    border-radius: 12px;
    margin-top: 15px;
}

/* Responsive */
@media (max-width: 768px) {
    .single_feature_post_text img {
        height: 200px;
    }
}

</style>

</head>
<body>

<section class="feature_part">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Featured Car Services</h2>
            <p class="text-muted">Choose the best service for your car</p>
        </div>

        <div class="row g-4">
        <%
            Connection con = new DButil().getConnectionData();
            String qry = "select * from service";
            PreparedStatement pstmt = con.prepareStatement(qry);
            ResultSet rs = pstmt.executeQuery();
            while(rs.next())
            {
        %>
            <div class="col-lg-6 col-md-12">
                <div class="single_feature_post_text">
                    <p>Expert Mechanics</p>
                    <h3><%= rs.getString(2) %></h3>
                    <img src="<%= request.getContextPath() %>/serviceimage/<%= rs.getString(3) %>" alt="Service Image">
                    <br>
                    <a href="viewsubservice.jsp?serviceid=<%=rs.getInt(1) %>" class="feature_btn">
                        Book Service <i class="fa fa-tools"></i>
                    </a>
                </div>
            </div>
        <%
            }
            con.close();
        %>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

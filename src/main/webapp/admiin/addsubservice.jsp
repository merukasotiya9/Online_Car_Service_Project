<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.util.DButil"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>DASHMIN - Bootstrap Admin Template</title>
<meta content="width=device-width, initial-scale=1.0" name="viewport">

<!-- Favicon -->
<link href="img/favicon.ico" rel="icon">

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600;700&display=swap" rel="stylesheet">

<!-- Icon Font -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

<!-- Bootstrap -->
<link href="css/bootstrap.min.css" rel="stylesheet">

<!-- Custom CSS -->
<style>
    body {
        font-family: 'Heebo', sans-serif;
        background-color: #f4f6f9;
    }
    .bg-light {
        background-color: #ffffff !important;
    }
    .card-form {
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        padding: 30px;
    }
    .card-form h3 {
        font-weight: 600;
        color: #2E95EF;
        text-align: center;
        margin-bottom: 30px;
    }
    .form-label {
        font-weight: 500;
        color: #333;
    }
    .form-control {
        border-radius: 8px;
        border: 1px solid #ccc;
        transition: 0.3s;
    }
    .form-control:focus {
        border-color: #2E95EF;
        box-shadow: 0 0 8px rgba(46,149,239,0.2);
    }
    .btn-primary {
        background-color: #2E95EF;
        border-color: #2E95EF;
        border-radius: 8px;
        font-weight: 500;
        padding: 10px 30px;
        transition: 0.3s;
    }
    .btn-primary:hover {
        background-color: #2380d6;
        border-color: #2380d6;
    }
</style>
</head>
<body>

<div class="container-xxl position-relative bg-white d-flex p-0">
    <%@ include file="sideber.jsp" %>
</div>

<div class="content">
    <%@ include file="header.jsp" %>

    <!-- Form Start -->
    <div class="container-fluid pt-4 px-4">
        <div class="row g-4 justify-content-center">
            <div class="col-sm-12 col-xl-6">
                <div class="bg-light card-form">
                    <h3>Add Sub Services</h3>
                    <form method="post" action="../Admincontroller" enctype="multipart/form-data">
                        <!-- Service Name -->
                        <div class="mb-3">
                            <label class="form-label">Service Name</label>
                            <select class="form-control" name="serviceid">
                                <option value="0">--Select Service--</option>
                                <%
                                    Connection cn=new DButil().getConnectionData();
                                    String qry="select * from service";
                                    PreparedStatement ps=cn.prepareStatement(qry);
                                    ResultSet rs=ps.executeQuery();
                                    while(rs.next()) {
                                %>
                                <option value="<%=rs.getInt(1) %>"> <%=rs.getString(2) %></option> 
                                <%
                                    }
                                    cn.close();
                                %>
                            </select>
                        </div>

                        <!-- Sub Service Name -->
                        <div class="mb-3">
                            <label class="form-label">Sub Service Name</label>
                            <input type="text" name="subservicename" class="form-control">
                        </div>

                        <!-- Features -->
                        <div class="mb-3">
                            <label class="form-label">Features</label>
                            <input type="text" name="features" class="form-control">
                        </div>

                        <!-- Price -->
                        <div class="mb-3">
                            <label class="form-label">Price</label>
                            <input type="text" name="price" class="form-control">
                        </div>

                        <!-- Image -->
                        <div class="mb-3">
                            <label class="form-label">Image</label>
                            <input type="file" name="image" class="form-control">
                        </div>

                        <!-- Submit Button -->
                        <div class="text-center">
                            <button type="submit" name="action" value="addsubservices" class="btn btn-primary">
                                Add Sub Services
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- Form End -->

    <%@ include file="footer.jsp" %>
</div>

<!-- JS Libraries -->
<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="js/bootstrap.bundle.min.js"></script>
<script src="js/main.js"></script>

</body>
</html>

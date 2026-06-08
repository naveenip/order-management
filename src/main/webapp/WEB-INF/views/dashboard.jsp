<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="ISO-8859-1">
	<title>Order Management</title>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	
	<link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
	
</head>

<body>
   <%@ include file="/WEB-INF/includes/header.jsp" %>
 
    <div class="container mt-5">
    <div class="row">
    	<sec:authorize access="hasRole('ADMIN')">
	    	<div class="col-md-3 mb-3">
	            <a href="${pageContext.request.contextPath}/admin/users" 
	               class="btn btn-warning btn-block rounded-pill text-dark w-100">User Management</a>
	        </div>
        </sec:authorize>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/orders/orderManagement" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">Order Management</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/workStatus/${sessionScope.username}" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">My Work Status</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/myLogs" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">My Logs</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/admin/login-history" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">Login Audit</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/notificationHistory"
               class="btn btn-warning btn-block rounded-pill text-dark w-100">Notification History</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/calendar" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">Calendar</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/hrDesk" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">HR Desk</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/myProfile" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">My Profile</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/common-links"
               class="btn btn-warning btn-block rounded-pill text-dark w-100">Additional Info</a>
        </div>
        <div class="col-md-3 mb-3">
            <a href="${pageContext.request.contextPath}/contactDetails" 
               class="btn btn-warning btn-block rounded-pill text-dark w-100">Contact Details</a>
        </div>
        <div class="col-md-3 mb-3">
           <sec:authorize access="hasRole('ADMIN')">
	           <a href="${pageContext.request.contextPath}/state-county" 
	               class="btn btn-warning btn-block rounded-pill text-dark w-100">State and Counties</a>
           </sec:authorize>
          
        </div>
    </div>
</div>


</body>
</html>
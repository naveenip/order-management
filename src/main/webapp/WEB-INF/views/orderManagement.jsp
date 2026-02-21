<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec"%>    
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
</head>

<body>
	<%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>
    <!-- Main Container -->
    <div class="container mt-5">
    	<%-- <div class="d-flex justify-content-end mb-1">
			<a href="${pageContext.request.contextPath}/orders/dashboard" class="btn btn-warning btn-xs me-2">Order Main</a>
		</div> --%>
		<a href="${pageContext.request.contextPath}/orders/dashboard" class="btn btn-warning btn-xs me-2">Home</a>
        <h1 class="text-center mb-4">Order Management</h1>
        <div class="row">
            <!-- Panel 1: Orders -->
            <div class="col-md-4 mb-4">
                <div class="card">
                    <div class="card-header bg-primary">
                        Orders
                    </div>
                    <div class="list-group list-group-flush">
                    	<sec:authorize access="hasRole('MANAGER')">
	                        <a href="${pageContext.request.contextPath}/orders/create"
	                        	class="list-group-item list-group-item-action">Create Order</a>
                        </sec:authorize>
                        <a href="${pageContext.request.contextPath}/orders/search"
                        	class="list-group-item list-group-item-action">Orders Search</a>
                        <a href="${pageContext.request.contextPath}/orders/statusTab" 
                           class="list-group-item list-group-item-action">
                        	Order Process/Judgment/Tax/Abstract</a>
                    </div>
                </div>
            </div>

            <!-- Panel 2: Assign/Track/Work -->
            <div class="col-md-4 mb-4">
                <div class="card">
                    <div class="card-header bg-primary">
                        Assign/Track/Work
                    </div>
                    <div class="list-group list-group-flush">
                    	<a href="${pageContext.request.contextPath}/orders/list" 
                           class="list-group-item list-group-item-action">Orders</a>
                        <a href="${pageContext.request.contextPath}/orders/rush" 
                           class="list-group-item list-group-item-action">Order (List-Rush)</a>
                        <a href="#" 
                           class="list-group-item list-group-item-action">Order (List Assigned)</a> <%--  ${pageContext.request.contextPath}/orders/assigned --%>
                    </div>
                </div>
            </div>

            <!-- Panel 3: Others -->
            <div class="col-md-4 mb-4">
                <div class="card">
                    <div class="card-header bg-primary">
                        Others
                    </div>
                    <div class="list-group list-group-flush">
                        <a href="${pageContext.request.contextPath}/comments" 
                           class="list-group-item list-group-item-action">Comments View</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
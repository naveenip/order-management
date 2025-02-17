<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
</head>

<body>
	<%@ include file="/WEB-INF/includes/header.jsp" %>
    <!-- Main Container -->
    <div class="container mt-5">
    	<a href="${pageContext.request.contextPath}/orders/dashboard" class="text-dark">Home</a>
        <h1 class="text-center mb-4">Order Management</h1>

        <div class="row">
            <!-- Panel 1: Orders -->
            <div class="col-md-4 mb-4">
                <div class="card">
                    <div class="card-header bg-warning">
                        Orders
                    </div>
                    <div class="list-group list-group-flush">
                        <a href="${pageContext.request.contextPath}/orders/create"
                        	class="list-group-item list-group-item-action">Create Order</a>
                        <a href="${pageContext.request.contextPath}/orders/search"
                        	class="list-group-item list-group-item-action">Orders Search</a>
                        <a href="#" class="list-group-item list-group-item-action">
                        	Order Process/Judgment/Tax/Abstract</a>
                    </div>
                </div>
            </div>

            <!-- Panel 2: Assign/Track/Work -->
            <div class="col-md-4 mb-4">
                <div class="card">
                    <div class="card-header bg-warning">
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
                    <div class="card-header bg-warning">
                        Others
                    </div>
                    <div class="list-group list-group-flush">
                        <a href="#" class="list-group-item list-group-item-action">GTD List View</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
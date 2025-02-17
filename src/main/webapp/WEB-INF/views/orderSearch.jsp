<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>     

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    
    <style>
        
        .table-bordered th, .table-bordered td, .table-bordered tr {
            border: 3px solid black; /* Change the thickness and color as needed */
        }
        
    </style>
</head>

<body>
	<%@ include file="/WEB-INF/includes/header.jsp" %>
	
    <div class="container border border-dark bg-warning bg-opacity-25 p-2 mt-5">
    	<form:form action="searchOrder" method="post" modelAttribute="order">
        	<div class="mb-5">
                <div class="row">
                    <div class="col-sm-3">
                        <label class="form-label">Order Ref No</label>
                        <form:input type="text" class="form-control" path="orderRefNo"/>
                    </div>
                    <div class="col-sm-3">
                        <label class="form-label">Customer Ref No</label>
                        <form:input type="text" class="form-control" path="custRefNo"/>
                    </div>
                    <div class="col-sm-3">
                        <label class="form-label">Address</label>
                        <form:input type="text" class="form-control" path="address"/>
                    </div>
                    <div class="col-sm-3">
                        <label class="form-label">State</label>
                        <form:input type="text" class="form-control" path="state"/>
                    </div>
                </div>   
                <div class="row"> 
                 	<div class="col-sm-3">
                        <label class="form-label">County</label>
                        <form:input type="text" class="form-control" path="county"/>
                    </div>
                    <div class="col-sm-3">
                        <label for="borrower-name" class="form-label">Borrower Name</label>
                        <form:input type="text" class="form-control" path="borrowerName" />
                    </div>
                    <div class="col-sm-3">
                        <label class="form-label">Parcel ID</label>
                        <form:input type="text" class="form-control" path="parcelId" />
                    </div>
                    <div class="col-sm-3">
                        <label class="form-label">Buyer Name</label>
                        <form:input type="text" class="form-control" path="buyerName" />
                    </div>
                 </div>   
                <div class="d-flex justify-content-end">
                	<button type="submit" class="btn btn-primary my-2">Search</button>
                </div>
	        </div>
            </form:form>    
        </div>

</body>
</html>
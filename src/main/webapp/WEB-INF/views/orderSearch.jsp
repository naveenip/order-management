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
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
   
</head>

<body>
	<%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>

	<div class="container-fluid mt-2">	
		<div class="d-flex justify-content-end mb-1">
			<a href="${pageContext.request.contextPath}/orders/orderManagement" class="btn btn-warning btn-xs me-2">Order Main</a>
		</div>
		<div class="card mt-1">
			<form:form action="searchOrder" method="post" modelAttribute="order">
				<div class="card-header bg-primary text-white text-center">
					 Orders Search
				 </div>
				<div class="card-body">
					<div class="row">
			            <div class="col-sm-3">
			                <label >Our Ref No:</label>
			                <form:input type="text" class="form-control" path="orderRefNo"/>
			            </div>
			            <div class="col-sm-3">
			                <label >Customer Ref No:</label>
			                <form:input type="text" class="form-control" path="custRefNo"/>
			            </div>
			         </div>
			         <div class="row mt-1"> 
			            <div class="col-sm-6">
			                <label >Address:</label>
			                <form:input type="textarea" class="form-control" path="address"/>
			            </div>
			            <div class="col-sm-3">
			                <label >State:</label>
			                <form:select id="state" class="form-select form-select-sm" path="state">
								<form:option value="">Select a State</form:option>
								<form:options items="${states}" />
							</form:select>
			            </div>
			            <div class="col-sm-3">
			                <label >County:</label>
			                <form:select id="county" class="form-select form-select-sm" path="county">
								<form:option value="">Select a County</form:option>
								<!-- Counties will be populated based on state selection -->
							</form:select>
			            </div>
			        </div>   
			        <div class="row mt-1"> 
			            <div class="col-sm-3">
			                <label for="borrower-name" >Borrower Name:</label>
			                <form:input type="text" class="form-control" path="borrowerName" />
			            </div>
			            <div class="col-sm-3">
			                <label >Buyer Name:</label>
			                <form:input type="text" class="form-control" path="buyerName" />
			            </div>
			             <div class="col-sm-3">
			                <label >Parcel ID:</label>
			                <form:input type="text" class="form-control" path="parcelId" />
			            </div>
			         </div>
			         <div class="row mt-1"> 
			            <div class="col-sm-3">
			            	<label >Received From:</label>
			                <form:input type="date" class="form-control" path="createdTs" />
			            </div>
			             <div class="col-sm-3">
			            	<label >To:</label>
			                <form:input type="date" class="form-control" path="toDt" />
			            </div>
			         </div>   
				</div>
				<div class="card-footer">
					<div class="d-flex justify-content-end">
		            	<button type="submit" class="btn btn-sm btn-success my-2">Search</button>
		            </div>
				</div>
			</form:form>
		</div>
	</div>
	
	
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

    $('#state').change(function() {
        var selectedState = $(this).val();
        var counties = ${stateCountyMap};
        
        $('#county').empty();
        if (selectedState in counties) {
            var countyList = counties[selectedState];
            $.each(countyList, function(index, county) {
                $('#county').append('<option value="' + county + '">' + county + '</option>');
            });
        }
    });
	
</script>
	
</body>
</html>
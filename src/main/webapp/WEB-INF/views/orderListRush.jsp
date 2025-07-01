<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>   
    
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
<div class="container-fluid mt-3">
	<div class="d-flex justify-content-end mb-1">
		<a href="${pageContext.request.contextPath}/orders/orderManagement" class="btn btn-warning btn-xs me-2">Order Main</a>
	</div>
	<div class="card mb-3">
        <div class="card-header bg-primary text-white text-center">Search Rush Orders</div>
        <div class="card-body">
        	<form:form action="searchRushOrder" method="post" modelAttribute="order">
	            <div class="row">
	                <div class="col-md-2">
	                   <label for="stateFilter">State</label>
	                   <form:select id="state" class="form-select form-select-sm" path="state">
	                        <form:option value="">Select</form:option>
	                        <form:options items="${states}" />
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    <label for="countyFilter">County</label>
	                    <form:select id="county" class="form-select form-select-sm" path="county">
	                        <form:option value="">Select</form:option>
            				<!-- Counties will be populated based on state selection -->
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    <label for="statusFilter">Status</label>
	                   	<form:select class="form-select form-select-sm" path="status">
	                    	<form:option value="">Select</form:option>
	                        <form:option value="PROCESS">Process</form:option>
	                        <form:option value="TO_BE_PROOF">To be proof</form:option>
	                        <form:option value="WAIT_JUDGMENT">Wait Judgment</form:option>
	                        <form:option value="COPIES">Copies</form:option>
	                        <form:option value="TAXES">Taxes</form:option>
	                        <form:option value="JUDGMENT_ORDERED">Judgment Ordered</form:option>
	                        <form:option value="JUDG_RCVD">Judgment Received</form:option>
	                        <form:option value="MOVE_TO_CE">Move to CE</form:option>
	                        <form:option value="COMPLETED">Completed</form:option>
	                        <form:option value="SENT">SENT</form:option>
	                        <form:option value="RCVD">Received</form:option>
	                    </form:select>
	                </div>
	                 <div class="col-md-2">
		            	<label for="startDt">Received From:</label>
		                <form:input type="date" class="form-control" path="createdTs" />
		            </div>
		             <div class="col-md-2">
		            	<label for="endDt">To:</label>
		                <form:input type="date" class="form-control" path="toDt" />
		            </div>
	                <div class="col-md-2 d-flex align-items-end">
	                    <button id="searchBtn" class="btn btn-xs btn-success">Search</button>
	                </div>
	            </div>
        	</form:form>
        </div>
    </div>


    <!-- Panel: Assigned Order List -->
    <div class="card">
        <div class="card-header bg-primary text-white text-center">
            Rush Order List
        </div>
        <div class="card-body">
            <table class="table table-sm table-responsive table-striped table-bordered">
                <thead>
                    <tr>
                        <th>Sl. No</th>
                        <th>Cust ID</th>
                        <th>Cust Ref No</th>
                        <th>Received Date</th>
                        <th>Order Type</th>
                        <th>XYZ</th>
                        <th>State</th>
                        <th>Country</th>
                        <th>Send Date</th>
                        <th>Status</th>
                        <th>Due Date</th>
                        <th>Q-Time</th>
                    </tr>
                </thead>
                <tbody id="assigned-orders">
                   <c:forEach var="rushOrder" items="${rushOrders}" varStatus="status">
                      <tr>
                    	<td>${status.index + 1}</td>
				        <td>${rushOrder.custId}</td>
				        <td> <a href="${pageContext.request.contextPath}/orders/${rushOrder.id}">
				        	${rushOrder.custRefNo} </a>
				        </td>
				        <td>${rushOrder.receivedDt}</td>
				        <td>${rushOrder.orderType}</td>
				        <td>XYZ</td>
				        <td>${rushOrder.state}</td>
				        <td>${rushOrder.county}</td>
				        <td>${rushOrder.sentDt}</td>
				        <td>${rushOrder.status}</td>
				        <td>${rushOrder.dueDt}</td>
				        <td>
				        	<c:forEach var="history" items="${rushOrder.orderStatusHistory}">
						        <c:if test="${history.toStatus == rushOrder.status}">
						        	${history.qTime}
						        </c:if>
						    </c:forEach>
				        </td>
	       			  </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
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
            $('#county').append('<option value="">Select</option>');
        }
    });
	
</script>

</body>
</html>


<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
  <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %> 
 <%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@ page import="com.fasterxml.jackson.databind.ObjectMapper" %>    
 <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>  
 <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %> 
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>



<title>Order Management</title>
<!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    
 <style>
 </style>
</head>

<body>
<%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>

	<div class="container-fluid mt-2">
		<!-- Section 1: Main Details -->
		<div class="container-fluid">
			<form:form action="saveOrder" method="post" modelAttribute="order">
				<div class="d-flex justify-content-end mb-1">
					<a href="${pageContext.request.contextPath}/orders/orderManagement"
						class="btn btn-success btn-xs me-2">Order Main</a>
					<button class="btn btn-xs btn-success btn-sm float-end">Save</button>
				</div>
				<div class="card">
					<div class="card-header bg-primary text-white">Intranet Site - Order Main</div>
					<div class="card-body">

						<div class="row mb-1">
							<div class="col-md-2"> Our Ref No<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm" path="orderRefNo" 
											value="${orderRefNoPrefix}" required="true"/>
							</div>
							<div class="col-md-2"> Client ID<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="clientId" required="true" />
							</div>
							<div class="col-md-2"> Client Email:
								<form:input type="text" class="form-control form-control-sm"
									path="clientEmailId" />
							</div>
							<%-- <div class="col-md-2">
								Cust ID<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="custId" required="true" />
							</div> --%>
							<div class="col-md-2">
								Cust Ref No<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="custRefNo" required="true" />
							</div>
							<div class="col-md-2">
								Cust Order Type<span class="text-danger">*</span>:
								<form:select class="form-select form-select-sm" path="orderType">
									<form:option value="">Select</form:option>
									<form:option value="Closing Update">Closing Update</form:option>
									<form:option value="Current Owner Search">Current Owner Search</form:option>
									<form:option value="Two Owner Search">Two Owner Search</form:option>
									<form:option value="20 year Search">20 year Search</form:option>
									<form:option value="40 year Search">40 year Search</form:option>
									<form:option value="Foreclosure Search">Foreclosure Search</form:option>
									<form:option value="Full Search">Full Search</form:option>
									<form:option value="Document Retrieval">Document Retrieval</form:option>
									<form:option value="Judgment Lean Search">Judgment Lean Search</form:option>
								</form:select>
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-2">
								Property Type<span class="text-danger">*</span>:
								<form:select class="form-select form-select-sm"
									path="propertyType" required="true">
									<form:option value="">Select</form:option>
									<form:option value="Residential">Residential</form:option>
									<form:option value="Commercial">Commercial</form:option>
									<form:option value="Condominium">Condominium</form:option>
									<form:option value="Others">Others</form:option>
								</form:select>
							</div>
							<div class="col-md-2">
								Order Category<span class="text-danger">*</span>:
								<form:select class="form-select form-select-sm" path="orderCategory" required="true">
									<form:option value="">Select</form:option>
									<form:option value="RUSH">Rush Order</form:option>
									<form:option value="CLUP">Closing Update Order</form:option>
									<form:option value="GEN">General Order</form:option>
								</form:select>
							</div>
							<div class="col-md-2">
								Buyer Name<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm" path="buyerName" />
							</div>
							<div class="col-md-2">
								Borrower Name:
								<form:input type="text" class="form-control form-control-sm"
									path="borrowerName" />
							</div>
							<div class="col-md-2">
								Parcel ID<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm" path="parcelId" />
							</div>
							<div class="col-md-2">
								Received Date<span class="text-danger">*</span>:
								<form:input type="date" class="form-control form-control-sm" path="receivedDt" />
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-2">
								Received Mode:
								<form:input type="text" class="form-control form-control-sm"
									path="receivedMode" />
							</div>
							<div class="col-md-2">
								Desired Effect Date:
								<form:input type="date" class="form-control form-control-sm" path="desiredEffDt" />
							</div>
							<div class="col-md-2">
								Sent Date:
								<form:input type="date" class="form-control form-control-sm"
									path="sentDt" />
							</div>
							<div class="col-md-2">
								Sent Mode:
								<form:select class="form-select form-select-sm" path="sentMode">
									<form:option value="">Select</form:option>
									<form:option value="Push">Push</form:option>
									<form:option value="Email">Email</form:option>
								</form:select>
							</div>
							<div class="col-md-2">
								Due Date:
								<form:input type="date" class="form-control form-control-sm"
									path="dueDt" />
							</div>
							<div class="col-md-2">
								City:
								<form:input type="text" class="form-control form-control-sm"
									path="city" />
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-2">
								Zip Code:
								<form:input type="text" class="form-control form-control-sm"
									path="zipCode" />
							</div>
							<div class="col-md-2">
								State<span class="text-danger">*</span>:
								<%-- <form:select id="state" class="form-select form-select-sm"
									path="state">
									<form:option value="">Select a State</form:option>
									<form:options items="${states}" />
								</form:select> --%>
			                    
			                    <form:select id="state" class="form-select form-select-sm" path="state">
								    <form:option value="">Select</form:option>
								    <c:forEach items="${states}" var="state">
								        <form:option value="${state.id}" data-name="${state.name}">
								            ${state.name}
								        </form:option>
								    </c:forEach>
								</form:select>
							</div>
							<div class="col-md-2">
								County<span class="text-danger">*</span>:
								<form:select id="county" class="form-select form-select-sm" path="county" disabled="true">
									<option value="">Select</option>
									<!-- Counties will be populated based on state selection -->
								</form:select>
							</div>
							<div class="col-md-6">
								Address<span class="text-danger">*</span>:
								<form:textarea class="form-control form-control-sm"
									path="address" rows="3" />
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-3">
								Current Status:
								<form:select class="form-select form-select-sm" path="status">
									<form:option value="">Select</form:option>
									<form:option value="Open">Open</form:option>
									<form:option value="Process">Process</form:option>
									<form:option value="To be proof">To be proof</form:option>
									<form:option value="Wait Judgment">Wait Judgment</form:option>
									<form:option value="Abstract">Abstract</form:option>
									<form:option value="Abstract Proof">Abstract Proof</form:option>
									<form:option value="Copies">Copies</form:option>
									<form:option value="Taxes">Taxes</form:option>
									<form:option value="Judgment Ordered">Judgment Ordered</form:option>
									<form:option value="Judgment Received">Judgment Received</form:option>
									<form:option value="Move to CE">Move to CE</form:option>
									<form:option value="Completed">Completed</form:option>
									<form:option value="Sent">Sent</form:option>
									<form:option value="Received">Received</form:option>
								</form:select>
							</div>
						</div>
					</div>

				</div>
			</form:form>
		</div>

		
	</div>

	<%@ include file="/WEB-INF/includes/footer.jsp" %>
 
 
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

/* var selectedState = $(this).val();
var counties = ${stateCountyMap};

$('#county').empty();
if (selectedState in counties) {
    var countyList = counties[selectedState];
    $.each(countyList, function(index, county) {
        $('#county').append('<option value="' + county + '">' + county + '</option>');
    });
} */

   $('#state').change(function() {
       
	   selectedStateId   = $(this).val();
       selectedStateName = $(this).find('option:selected').data('name') || '';
       selectedCountyId  = null;
       selectedCountyName = '';
       var baseUrl = '${pageContext.request.contextPath}';

       // Reset county
       $('#county')
           .html('<option value="">Select</option>')
           .prop('disabled', true);

       if (selectedStateId) {
           // Load counties via AJAX
           $.ajax({
               url: baseUrl + '/state-county/counties/' + selectedStateId,
               type: 'GET',
               success: function (counties) {
                   $('#county').prop('disabled', false);
                   $.each(counties, function (i, c) {
                       $('#county').append(
                           $('<option></option>').val(c.id).text(c.name)
                       );
                   });
               },
               error: function () {
                   alert('Failed to load counties. Please try again.');
               }
           });
       }
    });
	
</script>
	
</body>
</html>
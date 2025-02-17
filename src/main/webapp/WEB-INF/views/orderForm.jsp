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
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    
 <style>
     body {
         background-color: #e7f3ff;
         /* Light blue background */
     }

     .btn-xs {
         padding: 1px 4px;
         font-size: 6px;
     }

     .form-control-sm,
     .form-select-sm {
         font-size: 12px;
         height: auto;
         padding: 5px 10px;
     }

     .table-bordered th, .table-bordered td, .table-bordered tr {
         border: 3px solid black; /* Change the thickness and color as needed */
     }


 </style>
</head>

<body>
<%@ include file="/WEB-INF/includes/header.jsp" %>

<div class="container mt-2 border border-dark p-3">
 <form:form  action="saveOrder" method="post" modelAttribute="order">
     
	<!-- Section 1: Main Details -->
	<div class="container">
	    <div class="d-flex justify-content-end mb-1">
	        <button class="btn btn-warning btn-xs float-end">Save</button>
	    </div>
	    <div class="card">
	        <div class="card-header bg-primary text-white">
	            Intranet Site - Order Main
	        </div>
	        <div class="card-body">
	            <div class="row mb-1">
	                <div class="col-md-2">
	                    Our Ref No<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="orderRefNo" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Client ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="clientId" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="custId" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust Ref No<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="custRefNo" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust Order Type<span class="text-danger">*</span>:
	                    <form:select class="form-select form-select-sm" path="orderType">
	                        <option>Received</option>
	                        <option>Closing Update</option>
	                        <option>Current Owner Search</option>
	                        <option>Two Owner Search</option>
	                        <option>Twenty year Search</option>
	                        <option>Forty year Search</option>
	                        <option>For Closure Search</option>
	                        <option>Full Search</option>
	                        <option>Document Retrieval</option>
	                        <option>Judgment Lean Search</option>
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Property Type<span class="text-danger">*</span>:
	                    <form:select class="form-select form-select-sm" path="propertyType" required="true">
	                        <option>Residential</option>
	                        <option>Commercial</option>
	                        <option>Condominium</option>
	                    </form:select>
	                </div>
	            </div>
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    Order Category<span class="text-danger">*</span>:
	                    <form:select class="form-select form-select-sm" path="orderCategory">
	                        <option value="GEN">General</option>
	                        <option value="CLUP">Closing Update</option>
	                        <option value="RUSH">Rush</option>
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Buyer Name<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="buyerName" />
	                </div>
	                <div class="col-md-2">
	                    Parcel ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="parcelId" />
	                </div>
	                <div class="col-md-2">
	                    Received Date<span class="text-danger">*</span>:
	                    <form:input type="date" class="form-control form-control-sm" path="receivedDt" />
	                </div>
	                <div class="col-md-2">
	                    Borrower Name:
	                    <form:input type="text" class="form-control form-control-sm" path="borrowerName" />
	                </div>
	                <div class="col-md-2">
	                    Desired Effect Date:
	                    <form:input type="date" class="form-control form-control-sm" path="desiredEffDt" />
	                </div>
	            </div>
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    Received Mode:
	                    <form:input type="text" class="form-control form-control-sm" path="receivedMode" />
	                </div>
	                <div class="col-md-2">
	                    Sent Date:
	                    <form:input type="date" class="form-control form-control-sm" path="sentDt" />
	                </div>
	                <div class="col-md-2">
	                    Sent Mode:
	                    <form:input type="text" class="form-control form-control-sm" path="sentMode" />
	                </div>
	                <div class="col-md-2">
	                    Due Date:
	                    <form:input type="date" class="form-control form-control-sm" path="dueDt" />
	                </div>
	                <div class="col-md-2">
	                    City:
	                    <form:input type="text" class="form-control form-control-sm" path="city" />
	                </div>
	                <div class="col-md-2">
	                    Zip Code:
	                    <form:input type="text" class="form-control form-control-sm" path="zipCode" />
	                </div>
	            </div>    
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    State<span class="text-danger">*</span>:
	                    <form:select id="state" class="form-select form-select-sm" path="state">
	                        <form:option value="">Select a State</form:option>
	                        <form:options items="${states}" />
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    County<span class="text-danger">*</span>:
	                    <form:select id="county" class="form-select form-select-sm" path="county">
	                        <form:option value="">Select a County</form:option>
            				<!-- Counties will be populated based on state selection -->
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Address<span class="text-danger">*</span>:
	                    <form:textarea class="form-control form-control-sm" path="address" />
	                </div>
	                <div class="col-md-2">
	                    Special Requirement:
	                    <form:textarea class="form-control form-control-sm" path="splReq" />
	                </div>
	                <div class="col-md-2">
	                    Move to Status:
	                    <form:select class="form-select form-select-sm" path="status">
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
	                    </form:select>
	                </div>
	            </div>
	        </div>    
	    </div>
	</div>
	
 </form:form>

</div>
<%@ include file="/WEB-INF/includes/footer.jsp" %>
 
 
 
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
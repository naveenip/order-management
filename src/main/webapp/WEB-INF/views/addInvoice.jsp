<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>   

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="ISO-8859-1">
	<title>Order Management</title>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>


<body>
 <%@ include file="/WEB-INF/includes/header.jsp" %>
 <div class="container my-2">
 	<a href="javascript:history.back()">Back</a>
 </div>

<div class="container my-3 border border-dark p-2">
	<div class="border border-dark p-1">
	    <h4 class="mb-4">Order Details</h4>
	    <div class="row mb-3">
	        <div class="col-md-3">
	            <p><strong>Client ID:</strong> ${order.clientId}</p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Client Email ID:</strong> ${order.clientId}</p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Our Reference No:</strong> ${order.orderRefNo}</p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Cust Ref No:</strong> ${orderDate.custRefNo}</p>
	        </div>
	    </div>
	    <div class="row mb-3">
	        <div class="col-md-3">
	            <p><strong>Received Date:</strong> ${order.receivedDt}</p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Due Date:</strong> ${order.dueDt}</p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Sent Date:</strong> ${order.sentDt}</p>
	        </div>
	        <div class="col-md-3">
	        	<p><strong>Order Status:</strong> ${order.status}</p>
	        </div>
	    </div>
	</div>
	
	<div class="border border-dark p-1 my-2">
	<form:form action="saveOrderInvoice" method="post" modelAttribute="order">
		<form:hidden path="id" />
		<div class="row mb-1">
			<div class="col-md-2">
	            <label class="form-label">Invoice Attached</label>
	            <form:select class="form-select form-select-sm" path="orderInvoice.invAttached">
	                <form:option value="1">Yes</form:option>
	                <form:option value="0">No</form:option>
	            </form:select>
	        </div>
	        <div class="col-md-2">
	            <label class="form-label">Exemptions (if any)</label>
	            <form:select class="form-select form-select-sm" path="orderInvoice.exemptions">
	                <form:option value="1">Yes</form:option>
	                <form:option value="0">No</form:option>
	            </form:select>
	        </div>
	        <div class="col-md-2">
	            <label class="form-label">Payment Status</label>
	            <form:select class="form-select form-select-sm"  path="orderInvoice.payStatus">
	                <form:option value="PEND">Pending</form:option>
	                <form:option value="RCVD">Received</form:option>
	                <form:option value="HOLD">Hold</form:option>
	                <form:option value="OTHER">Other</form:option>
	            </form:select>
	        </div>
	        <div class="col-md-2">
	            <label class="form-label">Total Additional Cost</label>
	            <form:input class="form-control form-control-sm" path="orderInvoice.totAddlCost" type="number" step="1"/>
	        </div>
	        <div class="col-md-2">
	            <label class="form-label">Fee Approval from Client</label>
	            <form:input class="form-control form-control-sm" path="orderInvoice.feeApproval" type="number" step="1"/>
	        </div>
	        <div class="col-md-2">
	            <label class="form-label">Search Cost</label>
	            <form:input class="form-control form-control-sm" path="orderInvoice.searchCost" type="number" step="1"/>
	        </div>
		</div>
		<div class="row mb-1">
			<div class="col-md-2">
	            <label class="form-label">Other Cost</label>
	            <form:input class="form-control form-control-sm" path="orderInvoice.otherCost" type="number" step="1"/>
	        </div>
	        <div class="col-md-2">
	            <label class="form-label">Total Charges</label>
	            <form:input class="form-control form-control-sm" path="orderInvoice.totChg" type="number" step="1"/>
	        </div>
		</div>

        <div class="d-flex justify-content-end mb-1">
	        <button class="btn btn-sm btn-warning me-2  float-end">Update Invoice</button>
	    </div>
	</form:form>
	</div>
   

</div>

</body>
</html>

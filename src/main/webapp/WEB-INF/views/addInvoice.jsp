<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>   
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="ISO-8859-1">
	<title>Order Management</title>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
</head>


<body>
 <%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>
 
 
 <div class="container my-2">
 	<a href="/order-management/orders/${order.id}">Back</a>
 </div>

<div class="container my-3 border border-dark p-2">
	<div class="border border-dark p-1">
		<%-- <div>
			<c:if test="${not empty order.orderInvoice}">
	       		<c:if test="${order.orderInvoice.verified}">
		            <span  class="text-success mx-auto">Verified by: <b>${order.orderInvoice.verifiedBy}</b></span>
				</c:if>	
				<span  class="text-success mx-auto">Last Saved By:
				 <b>${order.orderInvoice.modifiedBy} |
				 	<fmt:formatDate value="${order.orderInvoice.modifiedTs}" pattern="MM/dd/yyyy"/>
				 </b>
				</span>
            </c:if>
		</div> --%>
		<div class="d-flex justify-content-between align-items-center border border-dark p-1 bg-secondary bg-opacity-25">
            <div>
            	<c:if test="${not empty order.orderInvoice}">
	                Created By: <b>${order.orderInvoice.createBy}</b> Date: <b><fmt:formatDate value="${order.orderInvoice.createdTs}"  pattern="MM/dd/yyyy HH:mm:ss"/> </b>
	                <span>, Last Modified By: <b>${order.orderInvoice.modifiedBy}</b> Date: <b><fmt:formatDate value="${order.orderInvoice.modifiedTs}"  pattern="MM/dd/yyyy HH:mm:ss"/></b></span>
                </c:if>
            </div>
        </div>
		
	    <!-- <h5 class="mb-1">Order Information</h5> -->
	    <div class="row mt-1">
	        <div class="col-3">
	            <p><strong>Client ID:</strong> ${order.clientId}</p>
	        </div>
	        <div class="col-3">
	            <p><strong>Client Email ID:</strong> ${order.clientEmailId}</p>
	        </div>
	        <div class="col-3">
	            <p><strong>Our Reference No:</strong> ${order.orderRefNo}</p>
	        </div>
	        <div class="col-3">
	            <p><strong>Cust Ref No:</strong> ${order.custRefNo}</p>
	        </div>
	    </div>
	    <div class="row">
	        <div class="col-md-3">
	            <p><strong>Received Date:</strong><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/></p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Due Date:</strong> <fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/></p>
	        </div>
	        <div class="col-md-3">
	            <p><strong>Sent Date:</strong><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/></p>
	        </div>
	        <div class="col-md-3">
	        	<p><strong>Order Status:</strong> ${order.status}</p>
	        </div>
	    </div>
	</div>
	 
	<c:if test="${order.orderInvoice.verified != true}">
		<div class="border border-dark p-1 my-2">
			<form:form action="saveOrderInvoice" method="post" modelAttribute="order">
				<form:hidden path="id" />
				<div class="row mb-1">
					<div class="col-md-2">
			            <label class="form-label">Invoice No</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.invNo"/>
			        </div>
					<div class="col-md-2">
			            <label class="form-label">Invoice Attached</label>
			            <form:select class="form-select form-select-sm" path="orderInvoice.invAttached">
			                <form:option value="1">Yes</form:option>
			                <form:option value="0">No</form:option>
			            </form:select>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Exemption's (if any)</label>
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
			            <form:input class="form-control form-control-sm" path="orderInvoice.totAddlCost" value="${totAddlCost}" readonly="true"/>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Fee Approval from Client</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.feeApproval" type="number" step="1"/>
			        </div>
				</div>
				<div class="row mb-1">
					<div class="col-md-2">
			            <label class="form-label">Search Cost</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.searchCost" type="number" step="1"/>
			        </div>
					<div class="col-md-2">
			            <label class="form-label">Copies Cost</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.otherCost" type="number" step="1"/>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Total Charges</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.totChg" type="number" step="1"/>
			        </div>
				</div>
		
		        <div class="container-fluid d-flex justify-content-end align-items-center mt-2 gap-2">
				    <button type="button" class="btn btn-xs btn-warning"
				        data-bs-toggle="modal"
				        data-bs-target="#verfInvModal"
				        data-verified="${order.orderInvoice.verified}">Verify</button>
				
				    <button class="btn btn-xs btn-warning">Update Invoice</button>
				</div>
			</form:form>
		</div>
	</c:if>
	<c:if test="${order.orderInvoice.verified == true}">
		<div class="border border-dark p-1 my-2">
			<form:form action="saveOrderInvoice" method="post" modelAttribute="order">
				<form:hidden path="id" />
				<div class="row mb-1">
					<div class="col-md-2">
			            <label class="form-label">Invoice No</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.invNo" readonly="true"/>
			        </div>
					<div class="col-md-2">
			            <label class="form-label">Invoice Attached</label>
			            <form:select class="form-select form-select-sm" path="orderInvoice.invAttached" 
			            			 style="pointer-events: none; background-color: #e9ecef;">
			                <form:option value="1">Yes</form:option>
			                <form:option value="0">No</form:option>
			            </form:select>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Exemption's (if any)</label>
			            <form:select class="form-select form-select-sm" path="orderInvoice.exemptions"
			            			 style="pointer-events: none; background-color: #e9ecef;">
			                <form:option value="1">Yes</form:option>
			                <form:option value="0">No</form:option>
			            </form:select>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Payment Status</label>
			            <form:select class="form-select form-select-sm"  path="orderInvoice.payStatus"
			                         style="pointer-events: none; background-color: #e9ecef;">
			                <form:option value="PEND">Pending</form:option>
			                <form:option value="RCVD">Received</form:option>
			                <form:option value="HOLD">Hold</form:option>
			                <form:option value="OTHER">Other</form:option>
			            </form:select>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Total Additional Cost</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.totAddlCost" value="${totAddlCost}" readonly="true"/>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Fee Approval from Client</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.feeApproval" type="number" step="1" readonly="true"/>
			        </div>
				</div>
				<div class="row mb-1">
					<div class="col-md-2">
			            <label class="form-label">Search Cost</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.searchCost" type="number" step="1" readonly="true"/>
			        </div>
					<div class="col-md-2">
			            <label class="form-label">Copies Cost</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.otherCost" type="number" step="1" readonly="true"/>
			        </div>
			        <div class="col-md-2">
			            <label class="form-label">Total Charges</label>
			            <form:input class="form-control form-control-sm" path="orderInvoice.totChg" type="number" step="1" readonly="true" />
			        </div>
				</div>
		
		        <div class="container-fluid d-flex justify-content-end align-items-center mt-2 gap-2">
				    <button type="button" class="btn btn-xs btn-warning"
				        data-bs-toggle="modal"
				        data-bs-target="#verfInvModal"
				        data-verified="${order.orderInvoice.verified}">Verify</button>
				
				    <!-- <button class="btn btn-xs btn-warning">Update Invoice</button> -->
				</div>
			</form:form>
		</div>
	</c:if>
	
	     <!-- Verification Confirmation Modal -->
		<div class="modal fade" id="verfInvModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/invoice/verify" method="post" modelAttribute="order">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							<div class="col-md-4 mb-3">
								<form:hidden path="id" />
								<form:checkbox id="verifyInvId" class="form-check-input" path="orderInvoice.verified" />
								<label> Verify</label>
							</div>
							<strong>Are you sure you want to verify/Non-verify the Invoice!</strong>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Save</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>


	</div>
	
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

	document.addEventListener("DOMContentLoaded", function() {
		
		 $('#verfInvModal').on('show.bs.modal', function(event) {
	           var button = $(event.relatedTarget);
	           $('#verifyInvId').prop('checked', button.data('verified') === true);
	     }); 
		
	});
	
</script>	

</body>
</html>

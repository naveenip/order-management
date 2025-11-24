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
<meta>
<title>Order Management</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">

</head>
<body>
   <%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>
   
   <div class="container-fluid mt-1 mb-5">
       	<a href="/order-management/orders/dashboard">Back</a>
       	
        <ul class="nav nav-tabs bg-light mt-3 small" id="statusTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="open-tab" data-bs-toggle="tab" data-bs-target="#open"
                    type="button" role="tab" aria-controls="open" aria-selected="true">Open</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="process-tab" data-bs-toggle="tab" data-bs-target="#process"
                    type="button" role="tab" aria-controls="process" aria-selected="false">Process</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="to-be-proof-tab" data-bs-toggle="tab" data-bs-target="#to-be-proof"
                    type="button" role="tab" aria-controls="to-be-proof" aria-selected="false">To be proof</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="judgment-tab" data-bs-toggle="tab" data-bs-target="#judgment"
                    type="button" role="tab" aria-controls="judgment" aria-selected="false">Wait Judgment</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="abstract-tab" data-bs-toggle="tab" data-bs-target="#abstract"
                 type="button" role="tab" aria-controls="abstract" aria-selected="false">Abstract</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="abstract-proof-tab" data-bs-toggle="tab" data-bs-target="#abstract-proof"
                    type="button" role="tab" aria-controls="abstract-proof" aria-selected="false">Abstract proof</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="copies-tab" data-bs-toggle="tab" data-bs-target="#copies"
                    type="button" role="tab" aria-controls="copies" aria-selected="false">Copies</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="tax-tab" data-bs-toggle="tab" data-bs-target="#tax"
                    type="button" role="tab" aria-controls="tax" aria-selected="false">TAX</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="judg-ordered-tab" data-bs-toggle="tab" data-bs-target="#judgOrderd"
                    type="button" role="tab" aria-controls="judgOrderd" aria-selected="false">Judgment Ordered</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="judg-received-tab" data-bs-toggle="tab" data-bs-target="#judgReceived"
                    type="button" role="tab" aria-controls="judgReceived" aria-selected="false">Judgment Received</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="move-to-ce-tab" data-bs-toggle="tab" data-bs-target="#moveToCe"
                    type="button" role="tab" aria-controls="moveToCe" aria-selected="false">Move to CE</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="completed-tab" data-bs-toggle="tab" data-bs-target="#completed"
                    type="button" role="tab" aria-controls="completed" aria-selected="false">Completed</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="sent-tab" data-bs-toggle="tab" data-bs-target="#sent"
                    type="button" role="tab" aria-controls="sent" aria-selected="false">Sent</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="received-tab" data-bs-toggle="tab" data-bs-target="#received"
                    type="button" role="tab" aria-controls="received" aria-selected="true">Received</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="addl-info-tab" data-bs-toggle="tab" data-bs-target="#addlInfo"
                    type="button" role="tab" aria-controls="addlInfo" aria-selected="false">Addl Info</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="fee-approval-tab" data-bs-toggle="tab" data-bs-target="#feeApproval"
                    type="button" role="tab" aria-controls="feeApproval" aria-selected="false">Fee Approval</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="cancelled-tab" data-bs-toggle="tab" data-bs-target="#cancelled"
                    type="button" role="tab" aria-controls="cancelled" aria-selected="false">Cancelled</button>
            </li>
        </ul>

        <!-- Tab Contents -->
        <div class="tab-content mt-4" id="statusTabContent">
        	
        	<!-- Open Tab -->
			<div class="border border-dark p-1 tab-pane fade show active" id="open" role="tabpanel">
			  	<div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               Open Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                       <c:forEach var="order" items="${OPEN}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
			</div>
			
           
            	    

            <!-- Process Tab -->
            <div class="border border-dark p-1 tab-pane fade" id="process" role="tabpanel" aria-labelledby="process-tab">
        		<div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               Processed Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <!-- <th>Cust ID</th> -->
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                       <c:forEach var="order" items="${PROCESS}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <%-- <td>${order.custId}</td> --%>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
            </div>

            <!-- To be proof Tab -->
           <div class="border border-dark p-1 tab-pane fade" id="to-be-proof" role="tabpanel">
              <div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               To Be Proof Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <!-- <th>Cust ID</th> -->
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                       <c:forEach var="order" items="${TO_BE_PROOF}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							       <%--  <td>${order.custId}</td> --%>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
           </div>
            
		   <!-- Judgment orders Tab -->
           <div class="border border-dark p-1 tab-pane fade" id="judgment" role="tabpanel">
              <div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               Judgment Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <!-- <th>Cust ID</th> -->
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                       <c:forEach var="order" items="${JUDGMENT_ORDERED}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <%-- <td>${order.custId}</td> --%>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
           </div>
         
           <!-- Tax Tab -->
           <div class="border border-dark p-1 tab-pane fade" id="tax" role="tabpanel">
              <div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               TAX Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <!-- <th>Cust ID</th> -->
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                       <c:forEach var="order" items="${TAX}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <%-- <td>${order.custId}</td> --%>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
           </div>
           
           <!-- Abstract orders Tab -->
           <div class="border border-dark p-1 tab-pane fade" id="abstract" role="tabpanel">
              <div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               Abstract Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                      <c:forEach var="order" items="${ABSTRACT}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
           </div>
           
           <!-- Abstract Proof orders Tab -->
           <div class="border border-dark p-1 tab-pane fade" id="abstract_proof" role="tabpanel">
           		<div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               Abstract Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                      <c:forEach var="order" items="${ABSTRACT_PROOF}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
           </div>
           
           <!-- Abstract orders Tab -->
           <div class="border border-dark p-1 tab-pane fade" id="abstract" role="tabpanel">
              <div class="card mt-1">
		           <div class="card-header bg-primary text-white text-center">
		               Abstract Orders
		           </div>
		           <div class="card-body">
		               <table class="table table-sm table-responsive table-striped table-bordered">
		                   <thead class="table-primary">
		                       <tr>
		                           <th>Sl. No</th>
		                           <th>Client ID</th>
		                           <th>Our Ref No</th>
		                           <th>Cust Ref No</th>
		                           <th>Received Date</th>
		                           <th>Order Type</th>
		                           <th>State</th>
		                           <th>Country</th>
		                           <th>Send Date</th>
		                           <th>Status</th>
		                           <th>Due Date</th>
		                           <th>Q-Time</th>
		                       </tr>
		                   </thead>
		                   <tbody>
		                      <c:forEach var="order" items="${ABSTRACT}" varStatus="status">
		                          <tr>
		                        	<td>${status.index + 1 }</td>
		                        	<td>${order.clientId}</td>
							        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
							        <td> ${order.custRefNo}</td>
							        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.orderType}</td>
							        <td>${order.state}</td>
							        <td>${order.county}</td>
							        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
							        <td>${order.status}</td>
							        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
							        <td></td>
							       </tr>
		                        </c:forEach>
		                    </tbody>
		                </table>
		            </div>
		        </div>
           </div>
         
         
         
        </div> <!-- end of all tabs div -->
    </div> <!-- end of container div -->
    
    
   
<%@ include file="/WEB-INF/includes/footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
  
   
</script>    
    
</body>
</html>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>   
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="fn" %>
    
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
	
	<%--  <div class="container my-2">
	 	<a href="${pageContext.request.contextPath}/orders/orderManagement">Back</a>
	 </div> --%>
	<div class="container-fluid mt-3">
		<div class="d-flex justify-content-end mt-2">
			<div class="btn-group">
				<a href="${pageContext.request.contextPath}/orders/search" class="btn btn-warning btn-xs me-2">Order Search</a>
				<a href="${pageContext.request.contextPath}/orders/orderManagement" class="btn btn-warning btn-xs me-2">Order Main</a>
			</div>
		</div>
       <div class="card mt-1">
           <div class="card-header bg-primary text-white text-center">
               Rush Orders
           </div>
           <div class="card-body">
               <table class="table table-sm table-responsive table-striped table-bordered text-center">
                   <thead>
                       <tr>
                           <th>Sl. No</th>
                           <th>Client ID</th>
                           <!-- <th>Cust ID</th> -->
                           <th>Our Ref No</th>
                           <th>Cust Ref No</th>
                           <th>Received Date</th>
                           <th>Order Type</th>
                           <th>Borrower</th>
                           <th>Address</th>
                           <th>State</th>
                           <th>Country</th>
                           <th>Send Date</th>
                           <th>Status</th>
                           <th>Due Date</th>
                           <th>Q-Time</th>
                       </tr>
                   </thead>
                   <tbody id="rush-orders">
                       <c:forEach var="order" items="${rushOrders}" varStatus="status">
                          <tr>
                        	<td>${status.index + 1}</td>
                        	<td>${order.clientId}</td>
					        <%-- <td>${order.custId}</td> --%>
					        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
					        <td> ${order.custRefNo}</td>
					        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
					        <td>${order.orderType}</td>
					        <td>${order.borrowerName}</td>
					        <td>${order.address}</td>
					        <td>${order.state}</td>
					        <td>${order.county}</td>
					        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
					        <td> <a href="${pageContext.request.contextPath}/orders/${order.id}">${order.status} </a></td>
					        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
					        <td>
					        	<c:forEach var="history" items="${order.orderStatusHistory}">
							        <c:if test="${history.toStatus == order.status}">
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
	<!-- Panel 2: Closing Update Orders -->
   <div class="container-fluid">
       <div class="card">
           <div class="card-header bg-primary text-white text-center">
               Closing Update Orders
           </div>
           <div class="card-body">
               <table class="table table-striped table-sm table-responsive table-bordered text-center">
                   <thead>
                       <tr>
                           <th>Sl. No</th>
                           <th>Client ID</th>
                          <!--  <th>Cust ID</th> -->
                           <th>Our Ref No</th>
                           <th>Cust Ref No</th>
                           <th>Received Date</th>
                           <th>Order Type</th>
                           <th>Borrower</th>
                           <th>Address</th>
                           <th>State</th>
                           <th>Country</th>
                           <th>Send Date</th>
                           <th>Status</th>
                           <th>Due Date</th>
                           <th>Q-Time</th>
                       </tr>
                   </thead>
                   <tbody id="closing-update-orders">
                   	   <c:set var="counter" value="1" />
                       <c:forEach var="order" items="${closingUpdateOrders}">
                          <tr>
                        	<td>${counter}</td>
					        <td>${order.clientId}</td>
					       <%--  <td>${order.custId}</td> --%>
					        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
					        <td> ${order.custRefNo}</td>
					        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
					        <td>${order.orderType}</td>
					         <td>${order.borrowerName}</td>
					        <td>${order.address}</td>
					        <td>${order.state}</td>
					        <td>${order.county}</td>
					        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
					        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.status} </a></td>
					        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
					        <td>
					        	<c:forEach var="history" items="${order.orderStatusHistory}">
							        <c:if test="${history.toStatus == order.status}">
							        	${history.qTime}
							        </c:if>
							    </c:forEach>
					        </td>
					       </tr>
					       <c:set var="counter" value="${counter + 1}" />
                        </c:forEach>
                   </tbody>
               </table>
           </div>
       </div>
   </div>

    <!-- Panel 3: General Orders -->
   <div class="container-fluid">
       <div class="card">
           <div class="card-header bg-primary text-white text-center">
               General Orders
           </div>
           <div class="card-body">
               <table class="table table-striped table-sm table-responsive table-bordered text-center">
                   <thead>
                       <tr>
                           <th>Sl. No</th>
                           <th>Client ID</th>
                          <!--  <th>Cust ID</th> -->
                           <th>Our Ref No</th>
                           <th>Cust Ref No</th>
                           <th>Received Date</th>
                           <th>Order Type</th>
                           <th>Borrower</th>
                           <th>Address</th>
                           <th>State</th>
                           <th>Country</th>
                           <th>Send Date</th>
                           <th>Status</th>
                           <th>Due Date</th>
                           <th>Q-Time</th>
                       </tr>
                   </thead>
                   <tbody id="general-orders">
                   	   <c:set var="counter" value="1" />
                       <c:forEach var="order" items="${generalOrders}">
                          <tr>
                        	<td>${counter}</td>
					        <td>${order.clientId}</td>
					        <%-- <td>${order.custId}</td> --%>
					        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.orderRefNo} </a></td>
					        <td> ${order.custRefNo}</td>
					        <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
					        <td>${order.orderType}</td>
					        <td>${order.borrowerName}</td>
					        <td>${order.address}</td>
					        <td>${order.state}</td>
					        <td>${order.county}</td>
					        <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
					        <td><a href="${pageContext.request.contextPath}/orders/${order.id}">${order.status} </a></td>
					        <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
					        <td>
					        	<c:forEach var="history" items="${order.orderStatusHistory}">
							        <c:if test="${history.toStatus == order.status}">
							        	${history.qTime}
							        </c:if>
							    </c:forEach>
					        </td>
					       </tr>
					       <c:set var="counter" value="${counter + 1}" />
                        </c:forEach>
                   </tbody>
               </table>
           </div>
       </div>
   </div>
</body>

<%@ include file="/WEB-INF/includes/footer.jsp" %>
</html>
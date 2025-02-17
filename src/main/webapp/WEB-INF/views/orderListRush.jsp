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
    <!-- Panel: Assigned Order List -->
    <div class="card">
        <div class="card-header bg-success text-white">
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
                    <c:set var="counter" value="1" />
                   <c:forEach var="order" items="${rushOrders}">
                      <tr>
                    	<td>${counter}</td>
				        <td>${order.custId}</td>
				        <td> <a href="${pageContext.request.contextPath}/orders/${order.orderRefNo}">
				        	${order.custRefNo} </a>
				        </td>
				        <td>${order.receivedDt}</td>
				        <td>${order.orderType}</td>
				        <td>XYZ</td>
				        <td>${order.state}</td>
				        <td>${order.county}</td>
				        <td>${order.sentDt}</td>
				        <td>${order.status}</td>
				        <td>${order.dueDt}</td>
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
</html>
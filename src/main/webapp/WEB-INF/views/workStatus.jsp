<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
<style type="text/css">
 .table-bordered th, .table-bordered td, .table-bordered tr {
           border: 3px solid black;
       }
</style>
</head>
<body>
	<%@ include file="/WEB-INF/includes/header.jsp" %>
	
	<div class="container mt-2">
		<a href="${pageContext.request.contextPath}/orders/dashboard">Home</a>
		<br></br>
		
		<div class="d-flex justify-content-middle bg-secondary bg-opacity-25">
			<h3 class="text-center">Work Status</h3>
		</div>
		<div class="responsive">
			<table class="table table-striped table-bordered">
				<thead>
					<tr>
						<th>Sl.No</th>
						<th>Ref. No</th>
						<th>Search Rcvd Dt</th>
						<th>State</th>
						<th>County</th>
						<th>Search Type</th>
						<th>Process Type</th>
						<th>Status</th>
						<th>Date</th>
						<!-- <th>Current Status</th> -->
					</tr>
				</thead>
				<tbody>
					<c:forEach var="item" items="${userActions}" varStatus="status">
			          <tr>
			         	<td>${status.index + 1}</td>
			         	<td>${item.orderRefNo}</td>
			         	<td><fmt:formatDate value="${item.receivedDt}" pattern="MM/dd/yyyy"/>  </td>
			         	<td>${item.state}</td>
			         	<td>${item.county}</td>
			         	<td>${item.orderType}</td>
			         	<td>
						    <c:forEach var="action" items="${item.orderUserActions}">
						        <c:if test="${action.createdBy == sessionScope.username}">
						            ${action.type}
						        </c:if>
						    </c:forEach>
						</td>
			         	<td>${item.status}</td>
			         	<td>
						    <c:forEach var="history" items="${item.orderStatusHistory}">
						        <c:if test="${history.toStatus == item.status}">
						           <fmt:formatDate value="${history.createdTs}" pattern="MM/dd/yyyy"/> 
						        </c:if>
						    </c:forEach>
						</td>
					  </tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</div>
</body>
</html>
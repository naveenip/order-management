<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %> 

<%-- <h5 class="mb-3">${param.title}</h5> --%>

<%-- <form class="filter-form mb-3" method="get" action="${pageContext.request.contextPath}/orders/statusTab">
    <input type="hidden" name="status" value="${status}" />
    <div class="row g-2">
        <div class="col-md-4">
            <input type="text" name="state" class="form-control" placeholder="Filter by State" value="${param.state}" />
        </div>
        <div class="col-md-4">
            <input type="text" name="county" class="form-control" placeholder="Filter by County" value="${param.county}" />
        </div>
        <div class="col-md-4">
            <button type="submit" class="btn btn-primary">Search</button>
        </div>
    </div>
</form> --%>

<form:form class="filter-form mb-3" method="get" modelAttribute="order" action="${pageContext.request.contextPath}/orders/statusTab" >
    <input type="hidden" name="status" value="${status}" />
	<div class="row">
	    <div class="col-md-2">
	       <label for="stateFilter">State</label>
	       <form:select class="state-select form-select form-select-sm" path="state">
	            <form:option value="">Select</form:option>
	            <form:options items="${states}" />
	        </form:select>
	    </div>
	    <div class="col-md-2">
	        <label for="countyFilter">County</label>
	        <form:select class="county-select form-select form-select-sm" path="county">
	            <form:option value="">Select</form:option>
				<!-- Counties will be populated based on state selection -->
	        </form:select>
	    </div>
	    <%-- <div class="col-md-2">
		 	 <label for="startDt">Received From:</label>
		     <form:input type="date" class="form-control" path="createdTs" />
		</div>
		<div class="col-md-2">
		 	<label for="endDt">To:</label>
		     <form:input type="date" class="form-control" path="toDt" />
		 </div> --%>
		 
	    <div class="col-md-2 d-flex align-items-end">
	        <button id="searchBtn" class="btn btn-xs btn-success">Search</button>
	    </div>
	</div>
    
</form:form>


<div class="card mt-1">
  <div class="card-header bg-primary text-white text-center">
      ${title}
  </div>
  <div class="card-body">
      <table class="table table-sm table-striped table-bordered text-center">
	    <thead class="table-primary">
	        <tr>
	            <th>Sl. No</th>
	            <th>Client ID</th>
	            <th>Our Ref No</th>
	            <th>Cust Ref No</th>
	            <th>Received Date</th>
	            <th>Order Type</th>
	            <th>State</th>
	            <th>County</th>
	            <th>Send Date</th>
	            <th>Status</th>
	            <th>Due Date</th>
	            <th>Q-Time</th>
	        </tr>
	    </thead>
	    <tbody>
	        <c:forEach var="order" items="${orders}" varStatus="loop">
	            <tr>
	                <td>${loop.index + 1}</td>
	                <td>${order.clientId}</td>
	                <td>${order.orderRefNo}</td>
	                <td>${order.custRefNo}</td>
	                <td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/></td>
	                <td>${order.orderType}</td>
	                <td>${order.state}</td>
	                <td>${order.county}</td>
	                <td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/></td>
	                <td>${order.status}</td>
	                <td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/></td>
	                <td>
			        	<c:forEach var="history" items="${order.orderStatusHistory}">
					        <c:if test="${history.toStatus == order.status}">
					        	${history.qTime}
					        </c:if>
					    </c:forEach>
			        </td>
	            </tr>
	        </c:forEach>
	        <c:if test="${empty orders}">
	           <tr>
	               <td colspan="12" class="text-center text-muted">No records found</td>
	           </tr>
	        </c:if>
	    </tbody>
	</table>
  </div>
</div>




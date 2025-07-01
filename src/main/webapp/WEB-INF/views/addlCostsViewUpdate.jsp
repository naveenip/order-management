<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>   
 <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>   
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="fn" %>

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
		<a href="javascript:history.back()">Back</a>
	</div>
	
	
	<div class="container my-3">
		<button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditAddlCostModal">
            Add New Additional Cost
        </button>
		<div class="card mt-1">
           <div class="card-header bg-primary text-white text-center">
               Additional Costs
           </div>
           <div class="card-body">
               <table class="table table-sm table-responsive table-striped table-bordered">
                   <thead>
                       <tr>
                           <th>Sl. No</th>
                           <th>Cost Description</th>
                           <th>Cost</th>
                           <th>Copies</th>
                           <th>Created By</th>
                           <th>Last Update By</th>
                           <th>Edit</th>
						   <th>Del</th>
                       </tr>
                   </thead>
                   <tbody id="addl-costs-body">
                       <c:forEach var="cost" items="${order.orderAddlCosts}" varStatus="status">
                          <tr>
                        	<td> ${status.index + 1} </td>
					        <td>${cost.costDesc} </td>
					        <td>$${cost.cost} </td>
					        <td>${cost.copies}</td>
					        <td>${cost.createdBy} (<fmt:formatDate value="${cost.createdTs}" pattern="MM/dd/yyyy"/>) </td>
					        <td>${cost.modifiedBy} (<fmt:formatDate value="${cost.modifiedTs}" pattern="MM/dd/yyyy"/>) </td>
					      	<td>
                                <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#addEditAddlCostModal" 
                                    data-id="${cost.id}" 
                                    data-costdesc="${cost.costDesc}" 
                                    data-cost="${cost.cost}" 
                                    data-copies="${cost.copies}">
                                    <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" width="12" height="12">
                                </button>
                            </td>
                            <td>
                                <button type="button" class="btn btn-xs btn-danger" data-bs-toggle="modal" data-bs-target="#addlCostDelConfModal"
                                    data-id="${cost.id}">
                                    <img src="${pageContext.request.contextPath}/resources/images/delete.svg" width="14" height="14">
                                </button>
                            </td>
					      </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <div class="modal modal-xl fade" id="addEditAddlCostModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	    <div class="modal-dialog">
	        <div class="modal-content">
	            <div class="modal-header">
	                <h5 class="modal-title">Add/Update Additional Costs</h5>
	                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	            </div>
	            <form:form action="/order-management/orders/additionalCosts/update/${order.id}" method="post" modelAttribute="addlCost">
		            <div class="modal-body">
	                    <form:input type="hidden" id="addlCostId" path="id" />
	                    <div class="row">
						    <div class="col-md-4">
						        <label class="form-label">Cost Description*</label>
						        <form:input type="text" class="form-control" id="costDesc" path="costDesc" required="true" />
						    </div>
						    <div class="col-md-4">
						        <label class="form-label">Cost*</label>
						        <form:input type="number" class="form-control" id="cost" path="cost" steps="1" required="true" />
						    </div>
						    <div class="col-md-4">
						        <label class="form-label">Copies</label>
						        <form:input type="text" class="form-control" id="copies" path="copies"  />
						    </div>
						</div>
		            </div>
		            <div class="modal-footer">
		                <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Cancel</button>
		                <button class="btn btn-sm btn-primary">Save</button>
		            </div>
	            </form:form>
	        </div>
	    </div>
	</div>
	
	 <!-- Delete Confirmation Modal -->
	<div class="modal fade" id="addlCostDelConfModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	  <div class="modal-dialog">
	     <form:form action="/order-management/orders/additionalCosts/delete/${order.id}" method="post" modelAttribute="addlCost">
		    <div class="modal-content">
		      <div class="modal-header">
		        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Deletion</h5>
		        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
		      </div>
		      <div class="modal-body">
		        Are you sure you want to delete this item? This action cannot be undone.
		        <form:hidden id="addlCostIdInput"  path="id"/>
		      </div>
		      <div class="modal-footer">
		        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
		        <button class="btn btn-xs btn-danger">Delete</button>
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
	   document.addEventListener("DOMContentLoaded", function() {
		   
	        $('#addEditAddlCostModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            var addlCostId = button.data('id') !== undefined ? button.data('id') : 0;
	            console.log('addlCostId:'+addlCostId);
	
	            $('#addlCostId').val(addlCostId);
	            $('#costDesc').val(button.data('costdesc') || '');
	            $('#cost').val(button.data('cost') || '');
	            $('#copies').val(button.data('copies') || '');
	        });
	        
	        $('#addlCostDelConfModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	
	        	var addlCostDelId = button.data('id') !== undefined ? button.data('id') : 0;
	        	console.log('addlCostDelId:'+addlCostDelId);
	        	$('#addlCostIdInput').val(addlCostDelId);
	        });
	   });
	</script>
	
</body>
</html>
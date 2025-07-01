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
		<button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditSearchLinkModal">
            Add New Search Link
        </button>
		<div class="card mt-1">
           <div class="card-header bg-primary text-white text-center">
               Search Links
           </div>
           <div class="card-body">
               <table class="table table-sm table-responsive table-striped table-bordered">
                   <thead>
                       <tr>
                           <th>Sl. No</th>
                           <th>Search URL</th>
                           <th>Search Options</th>
                           <th>URL Notes</th>
                           <th>User Name</th>
                           <th>Password</th>
                           <th>Created By</th>
                           <th>Last Update By</th>
                           <th></th>
                           <th></th>
                       </tr>
                   </thead>
                   <tbody id="search-links-body">
                       <c:forEach var="link" items="${order.orderSearchLinks}" varStatus="status">
                          <tr>
                        	<td> ${status.index + 1} </td>
					        <td>${link.url} </td>
					        <td>${link.options} </td>
					        <td>${link.notes}</td>
					        <td>${link.username}</td>
					        <td>${link.password}</td>
					        <td>${link.createdBy} (<fmt:formatDate value="${link.createdTs}" pattern="MM/dd/yyyy"/>) </td>
					        <td>${link.modifiedBy} (<fmt:formatDate value="${link.modifiedTs}" pattern="MM/dd/yyyy"/>) </td>
					      	<td>
                                <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#addEditSearchLinkModal" 
                                    data-id="${link.id}" 
                                    data-url="${link.url}" 
                                    data-options="${link.options}" 
                                    data-notes="${link.notes}" 
                                    data-username="${link.username}" 
                                    data-category="${link.category}"
                                    data-password="${link.password}">
                                    <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" width="12" height="12">
                                </button>
                            </td>
                            <td>
                                <button type="button" class="btn btn-xs btn-danger" data-bs-toggle="modal" data-bs-target="#searchLinkDelConfModal"
                                    data-id="${link.id}"
                                    data-index="${status.index}">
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
    
    <div class="modal modal-xl fade" id="addEditSearchLinkModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	    <div class="modal-dialog">
	        <div class="modal-content">
	            <div class="modal-header">
	                <h5 class="modal-title">Add/Update Search Link</h5>
	                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	            </div>
	            <form:form action="/order-management/orders/updateOrderSearchLinks/${order.id}" method="post" modelAttribute="orderSearchLink">
		            <div class="modal-body">
	                    <form:input type="hidden" id="searchLinkId" path="id" />
	                    <div class="row">
						    <div class="col-md-6 mb-3">
						        <label for="searchUrl" class="form-label">Search URL*</label>
						        <form:input type="text" class="form-control" id="searchUrl" path="url" required="true" />
						    </div>
						    <div class="col-md-6 mb-3">
						        <label for="searchOption" class="form-label">Search Option</label>
						        <form:input type="text" class="form-control" id="searchOption" path="options" />
						    </div>
						</div>
						<div class="row">
						    <div class="col-md-6 mb-3">
						        <label for="searchLink" class="form-label">URL Note*</label>
						        <form:input type="text" class="form-control" id="searchNote" path="notes" required="true" />
						    </div>
						    <div class="col-md-6 mb-3">
						        <label for="userName" class="form-label">User Name</label>
						        <form:input type="text" class="form-control" path="username" id="userName" />
						    </div>
						</div>
						<div class="row">
						    <div class="col-md-6 mb-3">
						        <label for="password" class="form-label">Password</label>
						        <form:input type="text" class="form-control" path="password" id="password" />
						    </div>
						    <div class="col-md-6 mb-3">
						        <label for="password" class="form-label">Password</label>
						        <form:select id="category" class="form-select form-select-sm" path="category" required="true">
									<form:option value="">Select</form:option>
									<form:option value="ACCESSORS & MAPS">ACCESSORS & MAPS</form:option>
									<form:option value="TAX">TAX</form:option>
									<form:option value="LINE RECORDS">LINE RECORDS</form:option>
									<form:option value="CASE/COURT SEARCH">CASE/COURT SEARCH</form:option>
									<form:option value="PROBATE/ESTATE RECORDS">PROBATE/ESTATE RECORDS</form:option>
								</form:select>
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
	<div class="modal fade" id="searchLinkDelConfModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	  <div class="modal-dialog">
	     <form:form action="/order-management/orders/deleteSearchLinks/${order.id}" method="post" modelAttribute="orderSearchLink">
		    <div class="modal-content">
		      <div class="modal-header">
		        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Deletion</h5>
		        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
		      </div>
		      <div class="modal-body">
		        Are you sure you want to delete this item? This action cannot be undone.
		        <form:hidden id="searchLinkIdInput"  path="id"/>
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
	        $('#addEditSearchLinkModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            var searchLinkId = button.data('id') !== undefined ? button.data('id') : 0;
	            console.log('searchLinkId:'+searchLinkId);
	
	            $('#searchUrl').val(button.data('url') || '');
	            $('#searchOption').val(button.data('options') || '');
	            $('#searchNote').val(button.data('notes') || '');
	            $('#userName').val(button.data('username') || '');
	            $('#password').val(button.data('password') || '');
	            $('#category').val(button.data('category') || '');
	            $('#searchLinkId').val(searchLinkId);
	        });
	        
	        $('#searchLinkDelConfModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	
	        	var searchLinkId = button.data('id') !== undefined ? button.data('id') : 0;
	        	$('#searchLinkIdInput').val(searchLinkId);
	        });
	   });
	</script>
	
</body>
</html>
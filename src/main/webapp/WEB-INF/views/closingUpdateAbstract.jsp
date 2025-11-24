<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %> 
 <%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@ page import="com.fasterxml.jackson.databind.ObjectMapper" %>    
 <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>  
 <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
 <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%-- <%@ taglib prefix="fn" uri="http://www.springframework.org/security/tags"%> --%>
    
<!DOCTYPE html>
<html>
<head>
<meta>
	<title>Order Management</title>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
	<link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>

<body>
   <div class="container-fluid mt-1">
       	<a href="/order-management/orders/${order.id}">Back</a>
        
        <ul class="nav nav-tabs bg-light mt-3 small" id="abstractTabs" role="tablist">
        
		    <!-- Run Sheet -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${order.orderRunSheet.size() > 0 && order.orderRunSheet[0].verified}">
		                <button class="nav-link active tab-verified" id="run-sheet-tab"
		                    data-bs-toggle="tab" data-bs-target="#run-sheet"
		                    type="button" role="tab" aria-controls="run-sheet" aria-selected="true">
		                    Run Sheet <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link active" id="run-sheet-tab"
		                    data-bs-toggle="tab" data-bs-target="#run-sheet"
		                    type="button" role="tab" aria-controls="run-sheet" aria-selected="true">
		                    Run Sheet
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Work Sheet -->
		    <li class="nav-item" role="presentation">
		        <button class="nav-link tab-verified" id="work-sheet-tab"
		                    data-bs-toggle="tab" data-bs-target="#work-sheet"
		                    type="button" role="tab" aria-controls="work-sheet" aria-selected="false">
		                    Work Sheet <i class="bi bi-check-circle-fill text-success ms-1"></i>
		        </button>
		    </li>
		
		    <!-- Closing Update -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${not empty order.closingUpdate && order.closingUpdate.verified}">
		                <button class="nav-link tab-verified" id="closing-update-tab"
		                    data-bs-toggle="tab" data-bs-target="#closing-update"
		                    type="button" role="tab" aria-controls="closing-update" aria-selected="false">
		                    Closing Update <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="closing-update-tab"
		                    data-bs-toggle="tab" data-bs-target="#closing-update"
		                    type="button" role="tab" aria-controls="closing-update" aria-selected="false">
		                    Closing Update
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Tax Details -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${not empty order.taxDtls && order.taxDtls.verified}">
		                <button class="nav-link tab-verified" id="tax-dtls-tab"
		                    data-bs-toggle="tab" data-bs-target="#tax-dtls"
		                    type="button" role="tab" aria-controls="tax-dtls" aria-selected="false">
		                    Tax Details <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="tax-dtls-tab"
		                    data-bs-toggle="tab" data-bs-target="#tax-dtls"
		                    type="button" role="tab" aria-controls="tax-dtls" aria-selected="false">
		                    Tax Details
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Download -->
		    <li class="nav-item" role="presentation">
		        <button class="nav-link" id="abstract-download-tab"
		            data-bs-toggle="tab" data-bs-target="#clud-download-data"
		            type="button" role="tab" aria-controls="download" aria-selected="false">
		            Download
		        </button>
		    </li>
		</ul>
        

        <!-- Tab Contents -->
        <div class="tab-content mt-4" id="abstractTabContent">
        
            <!-- Run Sheet Tab -->
			<div class="border border-dark p-3 tab-pane fade" id="run-sheet" role="tabpanel" aria-labelledby="run-sheet-tab">
			       <div class="d-flex justify-content-between align-items-center border border-dark p-1 bg-secondary bg-opacity-25">
			       		<strong>Run Sheet</strong>
			       		
					    <span>Created By: <b>${order.createdBy}</b>  
					    	  Date: <b><fmt:formatDate value="${order.createdTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </b>
					    </span>    
					        
					    <span> Last Modified By: <b>${order.modifiedBy}</b>
					          Date: <b><fmt:formatDate value="${order.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/></b>
					    </span>
					    
					    <input type="hidden" id="orderId" value="${order.id}">
					</div>
			        <div class="border border-dark mt-1">
			            <div class="row mb-1">
					      <div class="col-md-6">
							Our Ref No: <b>${order.orderRefNo}</b>
					      </div>
					    </div>
					
					    <div class="row mb-1">
					      <div class="col-md-6">
					        Owner Name:<b>${order.borrowerName}</b>
					      </div>
						  <div class="col-md-6">
					         Order Type:<b>${order.orderType}</b>
					      </div>
					    </div>
					
						 <div class="row mb-1">
							<div class="col-md-6">
							   Buyer Name: <b>${order.buyerName}</b>
							</div>
							<div class="col-md-6">
								State:<b>${order.state}</b>
								<span class="ms-3">County:<b>${order.county}</b></span>
							</div>
						</div>
					
					    <div class="mb-2">
					      Address Given: <b>${order.address}</b>
					    </div>
			        </div>
			        <div class="border border-dark p-2 mt-1">
			            <c:if test="${order.orderRunSheet.size()> 0}">
			        		<div class="border border-dark p-2 mt-1">
					        	<form:form action="/order-management/orders/closingUpdate/${order.id}/updateOrderRunSheet?isAddrChanged=true" method="post" modelAttribute="orderRunSheet1">
						            Address Changed: 
						            <form:checkbox class="form-check-input" id="addrChanged" path="addrChanged" 
						            style="transform: scale(1.4);" onchange="this.form.submit()"/>
						            <form:hidden path="id"/>
					            </form:form>
					        </div>
					    </c:if>
			        </div>
			        
			        <div class="card mt-2">
			            <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1">
			                <strong>NAMES RUN</strong>
			                <c:if test="${order.orderRunSheet.size()> 0}">
				                <c:if test="${order.orderRunSheet[0].verified}">
						            <span>(Verified by: <b>${order.orderRunSheet[0].verifiedBy}</b>)</span>
								</c:if>
								<span>Last Saved By: <b>${order.orderRunSheet[0].modifiedBy}</b></span>
							</c:if>
			                <div>
				                <c:if test="${order.orderRunSheet.size()> 0}">
				                	<button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfRunSheetModal"
				                	   data-verified="${order.orderRunSheet[0].verified}" id="verifyRunSheet">Verify</button>
				                </c:if>
				                <button type="button" class="btn btn-xs btn-success" id="addRunSheet" data-bs-toggle="modal" data-bs-target="#editRunSheetModal"
				                	   data-size="${order.orderRunSheet.size()}">Add</button>
			                </div>
			            </div>
			            <c:if test="${not empty order.orderRunSheet.isEmpty()}">
			            	 <div class="card-body">
				                <table class="table table-striped table-bordered text-center">
				                    <thead class="thead-dark">
				                        <tr>
				                            <th>Sl.No</th>
				                            <th>LAST NAME</th>
				                            <th>MIDDLE NAME</th>
				                            <th>FIRST NAME</th>
				                            <th>Occupy Year</th>
				                            <th>Estate</th>
				                            <th>JDG</th>
				                            <th>PI</th>
				                            <th>Verify</th>
				                            <th>Edit</th>
				                            <th>Delete</th>
				                        </tr>
				                    </thead>
				                    <tbody>
				                        <c:forEach var="runSheet" items="${order.orderRunSheet}" varStatus="status">
				                            <tr>
				                                <td>${status.index + 1}</td>
				                                <td>${runSheet.lastName}</td>
				                                <td>${runSheet.middleName}</td>
				                                <td>${runSheet.firstName}</td>
				                                <td>${runSheet.year}</td>
				                                <td>${runSheet.estate}</td>
				                                <td>${runSheet.judg ? 'Y' : 'N'}</td>
				                                <td>${runSheet.pi ? 'Y' : 'N'}</td>
				                                <td>${runSheet.verified ? 'Yes' : 'No'}</td>
				                                <td>
				                                    <button type="button" id="editRunSheet" class="btn edit-del-btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#editRunSheetModal" 
				                                        data-lastname="${runSheet.lastName}" 
				                                        data-middlename="${runSheet.middleName}" 
				                                        data-firstname="${runSheet.firstName}" 
				                                        data-year="${runSheet.year}" 
				                                        data-judg="${runSheet.judg}" 
				                                        data-verified="${runSheet.verified}"
				                                        data-id="${runSheet.id}"
				                                        data-estate="${runSheet.estate}"
				                                        data-pi="${runSheet.pi}"
				                                        data-index="${status.index}">
				                                        <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
				                                    </button>
				                                </td>
				                                <td>
				                                    <button type="button" id="delRunSheetEntry" class="btn edit-del-btn-xs btn-danger" data-bs-toggle="modal" data-bs-target="#runSheetDelConfModal"
				                                        data-id="${runSheet.id}"
				                                        data-index="${status.index}">
				                                        <img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
				                                    </button>
				                                </td>
				                            </tr>
				                        </c:forEach>
				                    </tbody>
				                </table>
				            </div>
			            </c:if>
					</div>
					
					 <!-- Verification Confirmation Modal -->
					 <div class="modal fade" id="verfRunSheetModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
					  <div class="modal-dialog">
					     <form:form action="/order-management/orders/closingUpdate/${order.id}/verifyOrderRunSheet" method="post" modelAttribute="orderRunSheet">
						    <div class="modal-content">
						      <div class="modal-header">
						        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
						        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						      </div>
						      <div class="modal-body">
						      	 	<div class="col-md-4 mb-3">
										<form:checkbox id="verifyRunSheetId" class="form-check-input" path="verified"/>
										<label> Verify</label>
									</div>
						       		<strong>Are you sure you want to verify/Non-verify the RunSheet!</strong> 
						      </div>
						      <div class="modal-footer">
						        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
						        <button class="btn btn-xs btn-danger">Save</button>
						      </div>
						    </div>
					      </form:form>
					  </div>
					 </div>
			
			        <!-- Run Sheet Modal - for editing -->
			        <div class="modal modal-xl fade" id="editRunSheetModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			            <div class="modal-dialog">
			               <form:form action="/order-management/orders/closingUpdate/${order.id}/updateOrderRunSheet" method="post" modelAttribute="orderRunSheet">
			                <div class="modal-content">
			                    <div class="modal-header">
			                        <h5 class="modal-title" id="editModalLabel">Add Names</h5>
			                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			                    </div>
			                    <div class="modal-body">
			                        <div class="row mb-1">
			                            <div class="col-3">
			                                <label class="form-label">Last Name*</label>
			                                <form:input id="lastNameInput" class="form-control form-control-sm" path="lastName" required="true"/>
			                                <form:hidden id="runSheetIdInput"  path="id"/>
			                            </div>
			                            <div class="col-3">
			                                <label class="form-label">Middle Name</label>
			                                <form:input type="text" id="middleNameInput" class="form-control form-control-sm" path="middleName"/>
			                            </div>
			                            <div class="col-3">
			                                <label class="form-label">First Name*</label>
			                                <form:input type="text" id="firstNameInput" class="form-control form-control-sm" path="firstName" required="true"/>
			                            </div>
			                            <div class="col-3">
			                                <label class="form-label">Occupy Year*</label>
				                           <%--  <form:select class="form-select form-select-sm" path="year" required="true">
											    <option value="2024">2024</option>
											    <c:forEach var="y" begin="2000" end="2100">
											        <option value="${y}">${y}</option>
											    </c:forEach>
											</form:select> --%>
											<form:input type="text" id="yearInput" class="form-control form-control-sm" path="year" required="true"/>
			                            </div>
			                        </div>
			                        <div class="row">
			                            <div class="col-3">
			                                <label class="form-label">Judgment</label>
			                                <form:select class="form-select form-select-sm" id="judgInput" path="judg">
			                                    <option value="0">No</option>
			                                    <option value="1">Yes</option>
			                                </form:select>
			                            </div>
			                            <div class="col-3">
			                                <label class="form-label">PI</label>
			                                <form:select class="form-select form-select-sm" id="piInput" path="pi">
			                                    <option value="0">No</option>
			                                    <option value="1">Yes</option>
			                                </form:select>
			                            </div>
			                            <div class="col-3">
			                                <label class="form-label">Estate</label>
			                                <form:input type="text" id="estateInput" class="form-control form-control-sm" path="estate"/>
			                            </div>
			                        </div>
			                    </div>
			                    <div class="modal-footer">
			                        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
			                        <button class="btn btn-xs btn-primary" id="runSheetSave">Save</button>
			                    </div>
			                </div>
			            </form:form>
			         </div>
			    </div>
			     
			    <!-- Delete Confirmation Modal -->
				<div class="modal fade" id="runSheetDelConfModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/closingUpdate/${order.id}/deleteOrderRunSheet" method="post" modelAttribute="orderRunSheet">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Deletion</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					        Are you sure you want to delete this item? This action cannot be undone.
					        <form:hidden id="delRunSheetIdInput"  path="id"/>
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Delete</button>
					      </div>
					    </div>
				      </form:form>
				  </div>
				</div>
		
			</div>
            	    

             <!-- Work Sheet Tab -->
            <div class="tab-pane fade" id="work-sheet" role="tabpanel" aria-labelledby="work-sheet-tab">
            	<div class="text-center">
            		<span>Last Modified By: <b>${order.modifiedBy}</b> </span>
                    <span>Date <b><fmt:formatDate value="${order.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss" /></b></span>
            	</div>
                <div class="">
                  <form:form action="updateOrderWorkSheet" method="post" modelAttribute="order">
			        <form:hidden path="id" />
                    <table class="table table-sm table-bordered">
                        <tbody>
                        	<tr class="table-secondary table-opacity-25">
                            	<td colspan="3">
				                	<p class="fw-bold text-primary text-center">Below Questionnaire to be filled by PROCESSORS</p>
				            	</td>	
                            </tr>
                            <tr>
                                <td>1.</td>
                                <td>
                                    <b>Previously Done</b>
                                    <p>Enter previous file numbers</p>
                                    <form:textarea class="form-control-sm table-sm" path="orderWorkSheet.prevFileNo" rows="2" />
                                </td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.prevDone"/>
                                        <label class="form-check-label" for="previousFileYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td><b>New Deed of Record/Property changed hands to that of old order</b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                         <form:checkbox class="form-check-input" path="orderWorkSheet.deedOfRecord"/>
                                        <label class="form-check-label" for="propertyChangedYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td><b>If the property has changed hands, Has previously reported Lien Releases checked </b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.lienRelease"/>
                                        <label class="form-check-label" for="lienReleasesCheckedYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>2.</td>
                                <td><b>Mortgage Found</b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.mortgageFound"/>
                                        <label class="form-check-label" for="openMortgageYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td><b>Did the search return with full value DOT/Mort/ForeColosure DOTs</b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.fullVal"/>
                                        <label class="form-check-label" for="mortgageYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td></td>
                                <td><b>Have you merged the copies of the open Mortgages/DOTs</b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.mergedCopies"/>
                                        <label class="form-check-label" for="mortgageDotsYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>3.</td>
                                <td>Plat Map Provided</td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.platMap"/>
                                        <label class="form-check-label" for="platMapProvidedYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>4.</td>
                                <td>The legal description is to be typed from Current Deed</td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.legalDesc"/>
                                        <label class="form-check-label" for="legalDescYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>5.</td>
                                <td><b>Judgment/Lien/UCC Search Done (By Processors)</b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.searchByProcessor"/>
                                        <label class="form-check-label" for="searchDoneYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>6.</td>
                                <td><b>I'VE VERIFIED THE FOLDER/SEARCH NOTEPAD  <br>
                                    AND DID NOT FIND ANY J/L OR MTG/DOT OR ASSOCIATED DOCUMENTS<br>
                                    LEFT ALONE IN THE FOLDER AND NOT MERGED OR REPORTED
                                </b></td>
                                <td>
                                    <div class="form-check form-check-inline">
                                        <form:checkbox class="form-check-input" path="orderWorkSheet.searchVerified"/>
                                        <label class="form-check-label" for="searchDoneYes">Yes/No</label>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                            	<td colspan="3" class="text-end">
				                	<button class="btn btn-xs btn-success">Save</button>
				            	</td>	
                            </tr>
                        </tbody>
                    </table>
                  </form:form>  
                </div>
            </div>

             <!-- CLosing Update Info Tab -->
            <div class="tab-pane fade border border-dark p-1" id="closing-update" role="tabpanel">
			    
			    <!-- Special Requirement -->
			    <div class="border border-dark p-2 mb-1">
			   		<form:form  action="/order-management/orders/closingUpdate/${orderId}/updateClosingUpdateInfo?isSplReq=true" method="post" modelAttribute="closingUpdate">
				    	<form:hidden path="id" value="${closingUpdate.id}" />
				    	<sec:authorize access="hasRole('MANAGER')">
				    		<c:if test="${order.closingUpdate.verified != true}">
						    	<div class="row">
						    		<div class="col-md-12">
			                            <label class="fw-bold text-center d-block">Special Requirements:</label>
			                            <form:textarea  path="splReq" class="form-control form-control-sm fw-bold text-danger"
										    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" />
		                            </div>
		                        </div>
		                        <div class="d-flex align-items-end mt-1">
							        <div class="ms-auto">
							            <button class="btn btn-xs btn-success">Save</button>
							        </div>
							    </div>
						    </c:if>
						    <c:if test="${order.closingUpdate.verified == true}">
	                        	<div class="col-md-12 mb-1">
		                            <label class="fw-bold text-center d-block">Special Requirements:</label>
		                            <form:textarea class="form-control form-control-sm fw-bold text-danger" id="splReq" path="splReq"
		                            			   cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true"/>
		                        </div>
	                        </c:if>
                        </sec:authorize>
                        
                        <sec:authorize access="!hasRole('MANAGER')">
                        	<div class="col-md-12 mb-1">
	                            <label class="fw-bold text-center d-block">Special Requirements:</label>
	                            <form:textarea class="form-control form-control-sm fw-bold text-danger" id="splReq" path="splReq"
	                            			   cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true"/>
	                        </div>
                        </sec:authorize>
                     </form:form>
                 </div>
			    
			    <c:if test="${not empty order.closingUpdate}">
	                <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1 mb-1">
	                	<strong>Closing Update</strong>
	                	
	                	<c:if test="${order.closingUpdate.verified}">
					        <span>
					            <span>(Verified by: <b>${order.closingUpdate.verifiedBy}</b>)</span>
					        </span>
				        </c:if>
				        
				        <span>Last Saved: <b> ${order.closingUpdate.modifiedBy} 
				        				<fmt:formatDate value="${order.closingUpdate.modifiedTs}" pattern="MM/dd/yyyy"/> </b>
				        </span>
				        
				        <div>
				            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfClosingUpdateModal">Verify</button>
				            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#addClosingUpdateModal">Edit</button>
				        </div>
				    </div>
			    </c:if>
			    <c:if test="${empty order.closingUpdate}">
	                <div class="bg-secondary bg-secondary bg-opacity-25">
					    <div class="d-flex justify-content-end">
					        <button type="button" class="btn btn-xs btn-success m-2" 
					        					  data-bs-toggle="modal" data-bs-target="#addClosingUpdateModal">Add/Update Closing Update</button>
					    </div>
					</div>
			    </c:if>
			    
			    <!-- Customer Info -->
           		<div class="border border-dark p-1 mb-1">
           			<div class="row">
					    <div class="col-md-3">
					        Customer Name: <strong>${order.buyerName}</strong>
					    </div>
					    <div class="col-md-3">
					        Customer Ref No: <strong>${order.clientId}</strong>
					    </div>
					    <div class="col-md-3">
					        Search Date: <strong><fmt:formatDate value="${closingUpdate.searchDt}" pattern="MM/dd/yyyy" /></strong>
					    </div>
					    <div class="col-md-3">
					        Order Ref No: <strong>${order.orderRefNo}</strong>
					    </div>
					</div>
           		</div>
           		
           		<table class="table table-sm mb-1 table-responsive table-bordered text-center">
			        <thead class="table-primary">
			            <tr style="background-color: #add8e6;">
			                <td></td>
			                <td>Prior Good Thru Date</td>
			                <td>Current Good Thru Date</td>
			                <td>Unverified Recording Date</td>
			            </tr>
			        </thead>
			        <tbody>
			            <tr>
			            	<td>Land Records Effective Date</td>
			                <td><strong><fmt:formatDate value="${closingUpdate.landRecordEffPriorDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.landRecordEffCurrDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.landRecordEffUnverifiedDt}" pattern="MM/dd/yyyy"/></strong></td>
			            </tr>
			            <tr>
			                <td>Judgments/Liens Date</td>
			                <td><strong><fmt:formatDate value="${closingUpdate.judgLienPriorDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.judgLienCurrDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.judgLienUnverifiedDt}" pattern="MM/dd/yyyy"/></strong></td>
			            </tr>
			            <tr>
			                <td>Will and Fiduciaries/Probates Date</td>
			                <td><strong><fmt:formatDate value="${closingUpdate.probatesPriorDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.probatesCurrDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td></td>
			            </tr>
			            <tr>
			                <td>Financing Statements/UCC Date</td>
			                <td><strong><fmt:formatDate value="${closingUpdate.uccPriorDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.uccCurrDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td></td>
			            </tr>
			            <tr>
			                <td>Other: <strong>${closingUpdate.otherType}</strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.otherTypePriorDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td><strong><fmt:formatDate value="${closingUpdate.otherTypeCurrDt}" pattern="MM/dd/yyyy"/></strong></td>
			                <td></td>
			            </tr>
			        </tbody>
			    </table>
           		
			    <!-- Order Information -->
			    <table class="table table-responsive mb-1 table-sm table-bordered">
			      <thead class="table-light">
			        <tr>
			          <th colspan="4" class="text-center tex-fw">Order Information</th>
			        </tr>
			      </thead>
			      <tbody>
			        <tr>
			          <td colspan="2">Owner Name: <b>${order.borrowerName}</b></td>
			          <td>State: <strong>${order.state}</strong></td>
				      <td>County: <strong>${order.county}</strong></td>
			        </tr>
			        <tr>
			          <td colspan="4">Buyer Name: <b>${order.buyerName}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Address Given:<b>${order.address}</b></td>
			        </tr>
			      </tbody>
			    </table>
			    <c:if test="${not empty order.closingUpdate}">
           			<div class="text-center">
           				<button type="button" class="btn btn-xs btn-success m-1" 
					        				  data-bs-toggle="modal" data-bs-target="#addInstrDtlsModal">Add Instrument Detail</button>
					</div>
           		</c:if>
			    
			    <!-- Instrument Details -->
			    <c:forEach var="inst" items="${closingUpdate.instrDtls}" varStatus="status">
				    <!-- <div class="card">
					    <div class="card-body"> -->
					    	<table class="table table-sm mb-1 table-responsive table-bordered">
					    		<thead>
									<tr>
						        		<td colspan="3">
										  <div class="d-flex align-items-center">
										    <!-- Centered text -->
										    <div class="flex-grow-1 text-center">
										        <strong>Details (${status.index + 1})</strong>
										    </div>
										
										    <!-- Right-aligned Edit button -->
										    <button type="button" id="editInstDtls" class="btn edit-del-btn-xs btn-success" 
										            data-bs-toggle="modal"
										            data-bs-target="#addInstrDtlsModal" 
										            data-id="${inst.id}"
										            data-insttype="${inst.instType}"
										            data-instno="${inst.instNo}"
										            data-recordeddt="${inst.recDt}" 
										            data-plaintiff="${inst.plaintiff}"
										            data-dependant="${inst.dependant}"
										            data-comments="${inst.comments}"
										            data-highlighted="${inst.highlighted}">
										        <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
										    </button>
										  </div>
										</td>
						        	</tr>
								</thead>
							    <tbody>
						            <tr>
						                <td>
						                    <span class="me-4">Instrument Type:<strong>${inst.instType}</strong></span>
						                </td>
						                <td>
						                    <span>Instrument No, (Book/Page)/Case No's #: <strong>${inst.instNo}</strong></span>
						                </td>
						                <td> 
						                	<span>Recorded Date: 
						                        <strong><fmt:formatDate value="${inst.recDt}" pattern="MM/dd/yyyy" /></strong>
						                    </span>
						                </td>
						            </tr>
						            <tr>
						                <td>Plaintiff: <strong>${inst.plaintiff}</strong></td>
						                <td colspan="2">Defendant: <strong>${inst.dependant}</strong></td>
						            </tr>
						            <tr>
						            	<c:if test="${inst.highlighted != true}">
						            		<td colspan="3">Comments: <strong>${inst.comments}</strong></td>
						            	</c:if>
						            	<c:if test="${inst.highlighted == true}">
						            		<td style="white-space: normal; background-color: #FFFF00;" colspan="3">Comments: <strong>${inst.comments}</strong></td>
						            	</c:if>
						            </tr>
							    </tbody>
							</table>
					    <!-- </div>
					</div> -->
				</c:forEach>
			    
			    <!--  General Comments -->
			    <div class="border border-dark p-2 mt-1">
			   		<form:form  action="/order-management/orders/closingUpdate/${orderId}/updateClosingUpdateInfo?isComments=true" method="post" modelAttribute="closingUpdate">
				    	<form:hidden path="id" value="${closingUpdate.id}" />
				    	<c:if test="${order.closingUpdate.verified != true}">
					    	<div class="row">
						    	<div class="col-md-12">
		                            <label class="text-center fw-bold d-block">General Comments:</label>
		                            <%-- <form:textarea class="form-control form-control-sm" id="generalComments" path="generalComments" /> --%>
		                            <form:textarea  path="generalComments" class="form-control form-control-sm"
									    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" />
		                        </div>
		                    </div>
		                    <div class="d-flex align-items-end mt-1">
						        <div class="ms-auto">
						            <button class="btn btn-xs btn-success">Save Comments</button>
						        </div>
						    </div>
					    </c:if>
					    <c:if test="${order.closingUpdate.verified == true}">
					    	<div class="row">
						    	<div class="col-md-12">
		                            <label class="text-center fw-bold d-block">General Comments:</label>
		                            <form:textarea  path="generalComments" class="form-control form-control-sm"
									    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true" />
		                        </div>
		                    </div>
					    </c:if>
                     </form:form>
                 </div>
			    
			     <!-- Closing Update : Add/Update Modal -->
				<div class="modal modal-xl fade" id="addClosingUpdateModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog">
				        <div class="modal-content">
			                <div class="modal-header">
			                    <h5 class="modal-title w-100 text-center">Closing Update Details</h5>
			                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			                </div>
			                <form:form action="/order-management/orders/closingUpdate/${order.id}/updateClosingUpdateInfo" method="post" modelAttribute="closingUpdate">
			                	<form:hidden path="id" value="${closingUpdate.id}" />
			                	<div class="modal-body">
			                		<div class="col-md-3 d-flex">
									    <label class="me-2">Search Date:</label>
									    <form:input type="date" class="form-control form-control-sm" id="searchDt" path="searchDt"/>
									</div>
									
				                    <div class="row text-center fw-bold mb-2">
				                    	<div class="col-md-3"></div>
								        <div class="col-md-3">Prior Good Thru Date</div>
								        <div class="col-md-3">Current Good Thru Date</div>
								        <div class="col-md-3">Unverified Record Date</div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-3">Land Records Effective Date:</div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="landRecordEffPriorDt" path="landRecordEffPriorDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="landRecordEffCurrDt" path="landRecordEffCurrDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="landRecordEffUnverifiedDt" path="landRecordEffUnverifiedDt"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-3">Judgments/Liens Date:</div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="judgLienPriorDt" path="judgLienPriorDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="judgLienCurrDt" path="judgLienCurrDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="judgLienUnverifiedDt" path="judgLienUnverifiedDt"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-3">Probates Date:</div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="probatesPriorDt" path="probatesPriorDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="probatesCurrDt" path="probatesCurrDt"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-3">Financing Statements/UCC Date:</div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="uccPriorDt" path="uccPriorDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="uccCurrDt" path="uccCurrDt"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-3 d-flex">
										    <label class="me-2">Others:</label>
										    <form:input type="text" class="form-control form-control-sm" id="otherType" path="otherType"/>
										</div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="otherTypePriorDt" path="otherTypePriorDt"/>
								        </div>
								        <div class="col-md-3">
								            <form:input type="date" class="form-control form-control-sm" id="otherTypeCurrDt" path="otherTypeCurrDt"/>
								        </div>
								    </div>
			                	</div>
				                <div class="modal-footer">
				                    <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
				                    <button class="btn btn-xs btn-primary" data-bs-dismiss="modal">Save</button>
				                </div>
			                </form:form>
				        </div>
				    </div>
				</div>	
				
				 <!-- Add Instrument Details Modal -->
				<div class="modal modal-xl fade" id="addInstrDtlsModal" tabindex="-1"
					aria-hidden="true" data-bs-backdrop="static"
					data-bs-keyboard="false">
					<div class="modal-dialog">
						<form:form action="/order-management/orders/closingUpdate/${order.id}/addInstrumentDtls" method="post" modelAttribute="instDtl">
							<form:hidden path="closingUpdate.id" value="${closingUpdate.id}" />
							<form:hidden id="instId" path="id" />
							<div class="modal-content">
								<div class="modal-header">
									<h5 class="modal-title text-danger" id="deleteModalLabel">Instrument Detail</h5>
									<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
								</div>
								<div class="modal-body">
									<div class="row mb-2">
										<div class="col-md-4">
											Instrument Type:
											<form:select class="form-select form-select-sm" id="instType" path="instType" required="true">
												<option value="" selected>Select</option>
												<option value="DEED">DEED</option>
												<option value="TRUSTEE DEED">TRUSTEE DEED</option>
												<option value="MORTGAGE">MORTGAGE</option>
												<option value="APPOINTMENT OF SUBSTITUTE TRUSTEE">APPOINTMENT OF SUBSTITUTE TRUSTEE</option>
												<option value="ASSIGNMENT OF MORTGAGE">ASSIGNMENT OF MORTGAGE</option>
												<option value="JUDGMENT">JUDGMENT</option>
												<option value="FORECLOSURE CASE">FORECLOSURE CASE</option>
												<option value="LIEN">LIEN</option>
												<option value="FEDERAL TAX LIEN">FEDERAL TAX LIEN</option>
												<option value="STATE TAX LIEN">STATE TAX LIEN</option>
												<option value="STATEMENT OF LIEN">STATEMENT OF LIEN</option>
												<option value="LIS PENDENS">LIS PENDENS</option>
												<option value="RELEASE">RELEASE</option>
												<option value="OTHERS">OTHERS</option>
									        </form:select>
										</div>
								        <div class="col-md-3">
								            Instrument No:<form:input type="text" class="form-control form-control-sm" id="instNo" path="instNo"/>
								        </div>
								        <div class="col-md-3">
								            Recorded Date:<form:input type="date" class="form-control form-control-sm" id="recDt" path="recDt"/>
								        </div>
								        <div class="col-md-2 mt-3">
								            <form:checkbox class="form-check-input" path="deleted"/>
											<label class="text-danger"> Delete</label>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-6">
								            Plaintiff:<form:textarea class="form-control form-control-sm" id="plaintiff" path="plaintiff"/>
								        </div>
								        <div class="col-md-6">
								            Defendant:<form:textarea class="form-control form-control-sm" id="dependant" path="dependant"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-10">
								            Comments:<form:textarea class="form-control form-control-sm" id="comments" path="comments"/>
								        </div>
								       <div class="col-md-2 mt-4">
											<form:checkbox class="form-check-input" path="highlighted" id="highlighted"/>
											<label> Highlight</label>
										</div>
								    </div>
								</div>
								<div class="modal-footer">
									<button type="button" class="btn btn-xs btn-secondary"
										data-bs-dismiss="modal">Close</button>
									<button class="btn btn-xs btn-primary" data-bs-dismiss="modal">Save</button>
								</div>
							</div>
						</form:form>
					</div>
				</div>

				<!-- Closing Update Verification Confirmation Modal -->
				<div class="modal fade" id="verfClosingUpdateModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/closingUpdate/${order.id}/updateClosingUpdateInfo?isVerification=true" method="post" modelAttribute="closingUpdate">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					        <div class="col-md-4 mb-3">
								<form:checkbox id="verifyClud" class="form-check-input" path="verified"/>
								<label> Verify</label>
							</div>
				       		<strong>Are you sure you want to verify/Non-verify the Property Information!</strong> 
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Verify</button>
					      </div>
					    </div>
				      </form:form>
				   </div>
				 </div>
			 
          	</div>  <!-- end of closing update section -->
            
            
             <!-- Taxes Tab -->
	        <div class="tab-pane fade border border-dark p-2" id="tax-dtls" role="tabpanel">
	          
	          	<!-- Special Requirement -->
			    <div class="border border-dark p-2 mb-1">
			   		<form:form  action="/order-management/orders/closingUpdate/${orderId}/updateTaxDtls?isSplReq=true" method="post" modelAttribute="taxDtls">
				    	<form:hidden path="id" value="${order.taxDtls.id}" />
				    	<sec:authorize access="hasRole('MANAGER')">
				    		<c:if test="${order.taxDtls.verified != true}">
						    	<div class="row">
						    		<div class="col-md-12">
			                            <label class="fw-bold text-center d-block">Special Requirements:</label>
			                            <form:textarea  path="splReq" class="form-control form-control-sm fw-bold text-danger"
										    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" />
		                            </div>
		                        </div>
		                        <div class="d-flex align-items-end mt-1">
							        <div class="ms-auto">
							            <button class="btn btn-xs btn-success">Save</button>
							        </div>
							    </div>
						    </c:if>
						    <c:if test="${order.taxDtls.verified == true}">
						    	<div class="col-md-12 mb-1">
		                            <label class="fw-bold text-center d-block">Special Requirements:</label>
		                            <form:textarea class="form-control form-control-sm fw-bold text-danger" id="splReq" path="splReq"
		                            			   cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true"/>
		                        </div>
						    </c:if>
                        </sec:authorize>
                        
                        <sec:authorize access="!hasRole('MANAGER')">
                        	<div class="col-md-12 mb-1">
	                            <label class="fw-bold text-center d-block">Special Requirements:</label>
	                            <form:textarea class="form-control form-control-sm fw-bold text-danger" id="splReq" path="splReq"
	                            			   cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true"/>
	                        </div>
                        </sec:authorize>
                     </form:form>
                 </div>
	            
				    <div class="card">
					    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center mt-1 p-1">
					    	 <div>
					    		<strong>Closing Update Details - TAX</strong>
					    	</div>
					    	<c:if test="${not empty order.taxDtls}">
						        <span>
						            <strong><c:if test="${order.taxDtls.verified}">(Verified by: ${order.taxDtls.verifiedBy })</c:if></strong>
						        </span>
						        <span>Last Saved: ${order.taxDtls.modifiedBy} | 
						        				<b><fmt:formatDate value="${order.taxDtls.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </b></span>
					        </c:if>
					        <div>
					        	<c:if test="${not empty order.taxDtls}">
						        	<button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfTaxModal"
						                data-verified="${order.taxDtls.verified}">Verify</button>
					        	</c:if>
						        <button type="button" id="editTaxDtls" class="btn edit-del-btn-xs btn-success" data-bs-toggle="modal"
			                           data-bs-target="#addTaxModal"
							           data-id="${order.taxDtls.id}"
							           data-taxdue="${order.taxDtls.totTaxDue}"
							           data-taxpaid="${order.taxDtls.totTaxPaid}"
							           data-verified="${order.taxDtls.verified}">
			                           <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
		                       </button>
	                       </div>
					    </div>
					    <div class="card-body">
					    	<!-- Customer Info -->
			           		<div class="border border-dark p-1">
			           			<div class="row">
								    <div class="col-md-3">
								        Customer Name: <strong>${order.buyerName}</strong>
								    </div>
								    <div class="col-md-3">
								        Customer Ref No: <strong>${order.clientId}</strong>
								    </div>
								    <div class="col-md-3">
								        Order Ref No: <strong>${order.orderRefNo}</strong>
								    </div>
								    <%-- <div class="col-md-3">
								        Search Date: <strong><fmt:formatDate value="${order.taxDtls.searchDt}" pattern="MM/dd/yyyy" /></strong>
								    </div> --%>
								</div>
			           		</div>
           		
						    <!-- Order Information -->
						    <table class="table table-responsive table-sm table-bordered mt-1">
						      <thead class="table-light">
						        <tr>
						          <th colspan="4" class="text-center tex-fw">Order Information</th>
						        </tr>
						      </thead>
						      <tbody>
						        <tr>
						          <td colspan="2">Owner Name: <b>${order.borrowerName}</b></td>
						          <td>State: <strong>${order.state}</strong></td>
							      <td>County: <strong>${order.county}</strong></td>
						        </tr>
						        <tr>
						          <td colspan="4">Buyer Name: <b>${order.buyerName}</b></td>
						        </tr>
						        <tr>
						          <td colspan="4">Address Given:<b>${order.address}</b></td>
						        </tr>
						      </tbody>
						    </table>
						    
						    <div class="border border-dark p-1">
			                	<div class="row">
			                		<div class="col-md-3">
			                			Total Tax Details: 
			                		</div>
			                		<div class="col-md-3">
			                			Total Tax Due: <strong>$${order.taxDtls.totTaxDue}</strong>
			                		</div>
			                		<div class="col-md-3">
			                			Total Tax Paid: <strong>$${order.taxDtls.totTaxPaid}</strong>
			                		</div>
			                	</div>
						    </div>
		                </div>
                	</div>
                	<!--  General Comments -->
				    <div class="border border-dark p-2 mt-1">
				   		<form:form  action="/order-management/orders/closingUpdate/${order.id}/updateTaxDtls?isComments=true" method="post" modelAttribute="taxDtls">
					    	<form:hidden path="id" value="${order.taxDtls.id}" />
					    	<c:if test="${order.taxDtls.verified != true}">
						    	<div class="row">
							    	<div class="col-md-12">
			                            <label class="text-center fw-bold d-block">General Comments:</label>
			                            <form:textarea  path="genComments" class="form-control form-control-sm"
										    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" />
			                        </div>
			                    </div>
			                    <div class="d-flex align-items-end mt-1">
							        <div class="ms-auto">
							            <button class="btn btn-xs btn-success">Save Comments</button>
							        </div>
							    </div>
						    </c:if>
						    <c:if test="${order.taxDtls.verified == true}">
						    	<div class="row">
							    	<div class="col-md-12">
			                            <label class="text-center fw-bold d-block">General Comments:</label>
			                            <form:textarea  path="genComments" class="form-control form-control-sm"
										    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true" />
			                        </div>
			                    </div>
						    </c:if>
	                     </form:form>
	                 </div>
	                
	                <!--  Modal to add/edit Tax/Assessments -->
				    <div class="modal modal-dialog-scrollable modal-xl fade" id="addTaxModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
					    <div class="modal-dialog">
					      <form:form  action="/order-management/orders/closingUpdate/${order.id}/updateTaxDtls" method="post" modelAttribute="taxDtls">
					        <div class="modal-content">
					            <div class="modal-header">
					                <h5 class="modal-title">Tax Details</h5>
					                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					                <form:hidden id="taxDtlsId" path="id" />
					            </div>
					            <div class="modal-body">
				                    <div class="row mb-2">
				                    	<%-- <div class="col-md-2">
										    <label>Search Date:</label>
										    <form:input type="date" class="form-control form-control-sm" id="searchDt" path="searchDt"/>
										</div> --%>
										<div class="col-md-2">
				                            <label>Total Tax Due:</label>
				                            <form:input type="number" class="form-control form-control-sm" id="totTaxDue" step="1" path="totTaxDue" />
				                        </div>
										<div class="col-md-2">
				                            <label>Total Tax Paid:</label>
				                            <form:input type="number" class="form-control form-control-sm" id="totTaxPaid" step="1" path="totTaxPaid" />
				                        </div>
				                    </div>
					            </div>
					            <div class="modal-footer">
					                <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
					                <button class="btn btn-xs btn-primary">Save</button>
					            </div>
					        </div>
					     </form:form>
					  </div>
					</div>  <!-- end of modal -->
					
					<!-- Verify Confirmation Modal -->
					<div class="modal fade" id="verfTaxModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
					  <div class="modal-dialog">
					     <form:form action="/order-management/orders/closingUpdate/${order.id}/updateTaxDtls?isVerification=true" method="post" modelAttribute="taxDtls">
						    <div class="modal-content">
						      <div class="modal-header">
						        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
						        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						      </div>
						      <div class="modal-body">
						      		<div class="col-md-4 mb-3">
										<form:checkbox id="verifyTax" class="form-check-input" path="verified"/>
										<label> Verify</label>
									</div>
					       			<strong>Are you sure you want to verify/Non-verify the TAX Assessment!</strong>
						      </div>
						      <div class="modal-footer">
						        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
						        <button class="btn btn-xs btn-danger">Save</button>
						      </div>
						    </div>
					      </form:form>
					  </div>
					</div>
					
	        </div> <!--  end of taxes tab -->
	            
	         <!-- Download tab -->   
            <div class="tab-pane fade border border-dark p-2" id="clud-download-data" role="tabpanel">
            	<c:if test="${isAbstractDownload}">
            		<a href="${pageContext.request.contextPath}/orders/closingUpdate/${orderId}/download" class="btn btn-xs btn-success m-1">Download</a>
            	</c:if>
            </div>
	         
	    </div> <!-- end of all tabs -->
	    
	</div>
        
    
    
<%@ include file="/WEB-INF/includes/footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

	document.addEventListener("DOMContentLoaded", function() {

		
		$('#editRunSheetModal').on(
				'show.bs.modal',
				function(event) {
					var button = $(event.relatedTarget);

					var lastName = button.data('lastname') || '';
					var middleName = button.data('middlename') || '';
					var firstName = button.data('firstname') || '';
					var year = button.data('year') || '';
					var verified = button.data('verified') || 'N';
					var runSheetId = button.data('id') !== undefined ? button
							.data('id') : 0; // Default to 0 if undefined

					$('#lastNameInput').val(lastName);
					$('#middleNameInput').val(middleName);
					$('#firstNameInput').val(firstName);
					$('#yearInput').val(year);
					$('#judgInput').val(
							button.data('judg') === true ? '1' : '0');
					$('#piInput').val(button.data('pi') === true ? '1' : '0');
					$('#verifiedInput').val(verified);
					$('#runSheetIdInput').val(runSheetId);
					$('#estateInput').val(button.data('estate') || '');

				});

		$('#runSheetDelConfModal').on(
				'show.bs.modal',
				function(event) {
					var button = $(event.relatedTarget);

					var runSheetId = button.data('id') !== undefined ? button
							.data('id') : 0;
					$('#delRunSheetIdInput').val(runSheetId);
				});

		$('#verfRunSheetModal').on(
				'show.bs.modal',
				function(event) {
					var button = $(event.relatedTarget);
					$('#verifyRunSheetId').prop('checked',
							button.data('verified') === true);
				});
		
		$('#addTaxModal').on(
				'show.bs.modal',
				function(event) {
					var button = $(event.relatedTarget);
					var taxId = button.data('id') !== undefined ? button.data('id') : 0;
					$('#searchDt').val('');
					$('#taxDtlsId').val(taxId);
					$('#totTaxDue').val(button.data('taxdue'));
					$('#totTaxPaid').val(button.data('taxpaid'));
					$('#searchDt').val(button.data('seachdt'));
					const searchDt = button.data('seachdt') || '';
					if (searchDt) {
						$('#searchDt').val(searchDt.split(' ')[0]);
					}
				});

		$('#verfTaxModal').on(
				'show.bs.modal',
				function(event) {
					var button = $(event.relatedTarget);
					$('#verifyTax').prop('checked',button.data('verified') === true);
				});

		
		$('#addInstrDtlsModal').on(
				'show.bs.modal',
				function(event) {
					var button = $(event.relatedTarget);

					$('#recDt').val('');
					$('#instId').val(button.data('id') !== undefined ? button.data('id') : 0);
					$('#instType').val(button.data('insttype'));
					$('#instNo').val(button.data('instno'));
					$('#plaintiff').val(button.data('plaintiff'));
					$('#dependant').val(button.data('dependant'));
					$('#comments').val(button.data('comments'));
					$('#highlighted').prop('checked',button.data('highlighted') === true);
					const recDt = button.data('recordeddt') || '';
					if (recDt) {
						$('#recDt').val(recDt.split(' ')[0]);
					}
				});

	});

	//const loggedInUser = document.getElementById('loggedInUser').value;
	$(document).ready(function() {
		const urlParams = new URLSearchParams(window.location.search);
		const tab = urlParams.get('tab');

		if (tab) {
			const tabId = "#" + tab;
			if ($(tabId).length) {
				const tabElement = new bootstrap.Tab(tabId);
				tabElement.show();
				var target = $(tabId).attr('data-bs-target');
				$(target).addClass('show active');
			}
		}
	});
	
	
</script>    
    
</body>
</html>
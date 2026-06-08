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
   <%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>
   
   <div class="container-fluid mt-1">
       	<!-- <a href="javascript:history.back()">Back</a> -->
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
		
		    <!-- Property Info -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${not empty order.orderPropertyInfo && order.orderPropertyInfo.verified}">
		                <button class="nav-link tab-verified" id="property-info-tab"
		                    data-bs-toggle="tab" data-bs-target="#property-info"
		                    type="button" role="tab" aria-controls="property-info" aria-selected="false">
		                    Property Info <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="property-info-tab"
		                    data-bs-toggle="tab" data-bs-target="#property-info"
		                    type="button" role="tab" aria-controls="property-info" aria-selected="false">
		                    Property Info
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Deed/Mortgage/Legal -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${order.orderDeedInfo.size() > 0 && order.orderDeedInfo[0].verified}">
		                <button class="nav-link tab-verified" id="dead-mortgage-legal-tab"
		                    data-bs-toggle="tab" data-bs-target="#dead-mortgage-legal"
		                    type="button" role="tab" aria-controls="dead-mortgage-legal" aria-selected="false">
		                    Deed/Mortgage/Legal <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="dead-mortgage-legal-tab"
		                    data-bs-toggle="tab" data-bs-target="#dead-mortgage-legal"
		                    type="button" role="tab" aria-controls="dead-mortgage-legal" aria-selected="false">
		                    Deed/Mortgage/Legal
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Chain of Title -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${order.orderChainOfTitle.size() > 0 && order.orderChainOfTitle[0].verified}">
		                <button class="nav-link tab-verified" id="chain-of-title-tab"
		                    data-bs-toggle="tab" data-bs-target="#chain-of-title"
		                    type="button" role="tab" aria-controls="chain-of-title" aria-selected="false">
		                    Chain of Title <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="chain-of-title-tab"
		                    data-bs-toggle="tab" data-bs-target="#chain-of-title"
		                    type="button" role="tab" aria-controls="chain-of-title" aria-selected="false">
		                    Chain of Title
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Judge/Liens -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${order.orderJudgLiens.size() > 0 && order.orderJudgLiens[0].verified}">
		                <button class="nav-link tab-verified" id="judge-lines-tab"
		                    data-bs-toggle="tab" data-bs-target="#judge-lines"
		                    type="button" role="tab" aria-controls="judge-lines" aria-selected="false">
		                    Judge/Liens <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="judge-lines-tab"
		                    data-bs-toggle="tab" data-bs-target="#judge-lines"
		                    type="button" role="tab" aria-controls="judge-lines" aria-selected="false">
		                    Judge/Liens
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- CRs/Additional Data -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${order.orderCRs.size() > 0 && order.orderCRs[0].verified && addlInfo.verified}">
		                <button class="nav-link tab-verified" id="cr-additional-data-tab"
		                    data-bs-toggle="tab" data-bs-target="#cr-additional-data"
		                    type="button" role="tab" aria-controls="cr-additional-data" aria-selected="false">
		                    CRs/Additional Data <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="cr-additional-data-tab"
		                    data-bs-toggle="tab" data-bs-target="#cr-additional-data"
		                    type="button" role="tab" aria-controls="cr-additional-data" aria-selected="false">
		                    CRs/Additional Data
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		
		    <!-- Taxes -->
		    <li class="nav-item" role="presentation">
		        <c:choose>
		            <c:when test="${order.orderTaxAssesments.size() > 0 && order.orderTaxAssesments[0].verified}">
		                <button class="nav-link tab-verified" id="taxes-tab"
		                    data-bs-toggle="tab" data-bs-target="#taxes"
		                    type="button" role="tab" aria-controls="taxes" aria-selected="false">
		                    Taxes <i class="bi bi-check-circle-fill text-success ms-1"></i>
		                </button>
		            </c:when>
		            <c:otherwise>
		                <button class="nav-link" id="taxes-tab" data-bs-toggle="tab" data-bs-target="#taxes"
		                    type="button" role="tab" aria-controls="taxes" aria-selected="false">
		                    Taxes
		                </button>
		            </c:otherwise>
		        </c:choose>
		    </li>
		    
		    <!-- Property Insight -->
		    <c:if test="${order.stateName eq 'Maryland'}">
			    <li class="nav-item" role="presentation">
			    	<c:choose>
		            	<c:when test="${order.propertyInsight.size() > 0 && order.propertyInsight[0].verified}">
		            		 <button class="nav-link tab-verified" id="prop-insight-tab" data-bs-toggle="tab" data-bs-target="#prop-insight"
					            type="button" role="tab" aria-controls="maryland" aria-selected="false">
					            Property Insight
					        </button>
				    	</c:when>
			            <c:otherwise>
			            	<button class="nav-link" id="prop-insight-tab" data-bs-toggle="tab" data-bs-target="#prop-insight"
					            type="button" role="tab" aria-controls="maryland" aria-selected="false">
					            Property Insight
					        </button>
			            </c:otherwise>
		            </c:choose>
			       
			    </li>
			</c:if>
		
		    <!-- Download -->
		    <li class="nav-item" role="presentation">
		        <button class="nav-link" id="abstract-download-tab"
		            data-bs-toggle="tab" data-bs-target="#abstract-download-data"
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
								State:<b>${order.stateName}</b>
								<span class="ms-3">County:<b>${order.countyName}</b></span>
							</div>
						</div>
					
					    <div class="mb-2">
					      Address Given: <b>${order.address}</b>
					    </div>
			        </div>
			        
		        	<c:if test="${order.orderRunSheet.size()> 0}">
		        		<div class="border border-dark p-2 mt-1">
				        	<form:form action="/order-management/orders/abstract/${order.id}/updateOrderRunSheet?isAddrChanged=true" method="post" modelAttribute="orderRunSheet1">
					            Address Changed: 
					            <form:checkbox class="form-check-input" id="addrChanged" path="addrChanged" 
					            style="transform: scale(1.4);" onchange="this.form.submit()"/>
					            <form:hidden path="id"/>
				            </form:form>
				        </div>
				    </c:if>
			        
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
				                <table class="table table-striped table-bordered">
				                    <thead class="thead-dark">
				                        <tr>
				                            <th>Sl.No</th>
				                            <th>LAST NAME/ENTITY NAME</th>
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
				                                    <button type="button" id="editRunSheet" class="btn btn-xs btn-outline-success" title="Edit" 
				                                    	data-bs-toggle="modal" data-bs-target="#editRunSheetModal" 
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
				                                    <button type="button" id="delRunSheetEntry" class="btn btn-xs btn-outline-danger" title="Delete"  
				                                    	data-bs-toggle="modal" data-bs-target="#runSheetDelConfModal"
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
					
			        <!-- Run Sheet Modal - for editing -->
			        <div class="modal modal-xl fade" id="editRunSheetModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			            <div class="modal-dialog">
			               <form:form action="/order-management/orders/abstract/${order.id}/updateOrderRunSheet" method="post" modelAttribute="orderRunSheet">
			                <div class="modal-content">
			                    <div class="modal-header">
			                        <h5 class="modal-title" id="editModalLabel">Add Names</h5>
			                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			                    </div>
			                    <div class="modal-body">
			                        <div class="row mb-1">
			                            <div class="col-3">
			                                <label class="form-label">Last Name/Entity Name*</label>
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
				     <form:form action="/order-management/orders/abstract/${order.id}/deleteOrderRunSheet" method="post" modelAttribute="orderRunSheet">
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
				
				<!-- Verification Confirmation Modal -->
				 <div class="modal fade" id="verfRunSheetModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyOrderRunSheet" method="post" modelAttribute="orderRunSheet">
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

            <!-- Property Info Tab -->
           <div class="tab-pane fade border border-dark p-1" id="property-info" role="tabpanel">
           	
           	 <!-- Verification Confirmation Modal -->
			 <div class="modal fade" id="verfPropInfoModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			  <div class="modal-dialog">
			     <form:form action="/order-management/orders/abstract/${order.id}/verifyPropertyInfo" method="post" modelAttribute="propInfo">
				    <div class="modal-content">
				      <div class="modal-header">
				        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
				        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				      </div>
				      <div class="modal-body">
				        <div class="col-md-4 mb-3">
							<form:checkbox id="verifyPropInfoId" class="form-check-input" path="verified"/>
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
           	
              <form:form action="updateOrderPropertyInfo" method="post" modelAttribute="order">
			    <form:hidden path="id" />
			    <table class="table table-responsive table-sm table-bordered">
			      <thead class="table-light">
			        <tr>
			          <th colspan="4" class="text-center tex-fw">Order Information</th>
			        </tr>
			      </thead>
			      <tbody>
			        <tr>
			          <td colspan="2">Owner Name: <b>${order.borrowerName}</b></td>
			          <td colspan="2">OrderType: <b>${order.orderType}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Buyer Name: <b>${order.buyerName}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Address Given:<b>${order.address}</b></td>
			        </tr>
			      </tbody>
			    </table>
				
			    <c:if test="${not empty order.orderPropertyInfo}">
	                <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1">
	                	<strong>Property Information</strong>
	                	
	                	<c:if test="${order.orderPropertyInfo.verified}">
					        <span>
					            <span>(Verified by: <b>${order.orderPropertyInfo.verifiedBy}</b>)</span>
					        </span>
				        </c:if>
				        
				        <span>Last Saved: <b> ${order.orderPropertyInfo.modifiedBy} 
				        				<fmt:formatDate value="${order.orderPropertyInfo.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </b>
				        </span>
				        
				        <div>
				            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
				            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfPropInfoModal">Verify</button>
				            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#addPropertyModal">Edit</button>
				        </div>
				    </div>
				
				    <div class="bg-light p-2">
				        <span>Our Ref No: <b>${order.orderRefNo}</b></span>
				        <span class="ms-4">Search Date: <b><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy" /></b></span>
				        <span class="ms-4">Land Records Certified/Good Through Date:
				        	 <b id="goodThroughDate"><fmt:formatDate value="${order.orderPropertyInfo.certifiedDt}" pattern="MM/dd/yyyy"/></b>
				        </span>
				        <span class="ms-4">Judgment Certified/Good Through Date:
				        	 <strong><fmt:formatDate value="${order.orderPropertyInfo.judgCertifiedDt}" pattern="MM/dd/yyyy"/></strong>
				        </span>
				    </div>
				
				    <table class="table table-sm table-responsive table-bordered mt-1">
				        <tbody>
				            <tr>
				                <td colspan="4">Owner Name Searched: <strong>${order.borrowerName}</strong></td>
				            </tr>
				            <tr>
				            	<td colspan="4">Buyer Name Searched: <strong>${order.buyerName}</strong></td>
				            </tr>
				            <tr>
				                <td colspan="4">Address Searched: <strong>${order.address}</strong></td>
				            </tr>
				            <tr>
				                <td>State: <strong>${order.stateName}</strong></td>
				                <td>County: <strong>${order.countyName}</strong></td>
				                <td>Property Type: <strong>${order.propertyType}</strong></td>
				                <td>Units: <strong>${order.orderPropertyInfo.unitNo}</strong></td>
				            </tr>
				            <tr>
				                <td>Section: <strong>${order.orderPropertyInfo.section}</strong></td>
				                <td>Block: <strong>${order.orderPropertyInfo.block}</strong></td>
				                <td>Lot: <strong>${order.orderPropertyInfo.lot}</strong></td>
				                <td>Other Units: <strong>${order.orderPropertyInfo.otherUnits}</strong></td>
				            </tr>
				            <tr>
				                <td>Parcel ID: <strong>${order.parcelId}</strong></td>
				                <td>Municipality: <strong>${order.orderPropertyInfo.municipality}</strong></td>
				                <td>Plat: <strong>${order.orderPropertyInfo.plat}</strong></td>
				                <td>Acres: <strong>${order.orderPropertyInfo.acres}</strong></td>
				            </tr>
				            <tr>
				                <td>PrimaryRes: <strong>${order.orderPropertyInfo.primaryRes ? 'Yes' : 'No'} </strong></td>
				                <td colspan="3">Sub Division: <strong>${order.orderPropertyInfo.subDiv}</strong></td>
				            </tr>
				            <tr>
				                <td colspan="4">PU/HOA/PUD Information: <strong>${order.orderPropertyInfo.puHoa}</strong> </td>
				            </tr>
				        </tbody>
				    </table>
			    </c:if>
			    <c:if test="${empty order.orderPropertyInfo}">
	                <div class="bg-secondary bg-secondary bg-opacity-25">
					    <div class="d-flex justify-content-end">
					        <button type="button" class="btn btn-xs btn-success m-2" 
					        					  data-bs-toggle="modal" data-bs-target="#addPropertyModal">Add Property</button>
					    </div>
					</div>
			    </c:if>
			    
	            <!-- Property Info : Add Modal -->
				<div class="modal modal-xl fade" id="addPropertyModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog">
				        <div class="modal-content">
			                <div class="modal-header">
			                    <h5 class="modal-title w-100 text-center">Add Property</h5>
			                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			                </div>
			                <div class="modal-body">
			                    <div class="row">
			                        <div class="col-4">
			                            Parcel Id:<input type="text" class="form-control form-control-sm" value="${order.parcelId}" readonly="readonly" />
			                        </div>
			                        <div class="col-4">
			                            Unit No:<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.unitNo" />
			                        </div>
			                        <div class="col-4">
			                            Other Units:<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.otherUnits" />
			                        </div>
			                    </div>
			                    <div class="row">
			                        <div class="col-4">
			                            Block/Square:<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.block"  />
			                        </div>
			                        <div class="col-4">
			                            Section: <form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.section"  />
			                        </div>
			                        <div class="col-4">
			                            Sub Division:<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.subDiv"  />
			                        </div>
			                    </div>
			                    <div class="row">
			                        <div class="col-4">
			                            plat:<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.plat"  />
			                        </div>
			                        <div class="col-4">
			                            Municipality: <form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.municipality"  />
			                        </div>
			                        <div class="col-4">
			                            Acres:*<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.acres" required="true" />
			                        </div>
			                    </div>
			                    <div class="row">
			                    	<div class="col-4">
			                            Lot:<form:input type="text" class="form-control form-control-sm" path="orderPropertyInfo.lot" required="true" />
			                        </div>
			                        <div class="col-4">
			                            Primary Res:
			                            <form:select class="form-select form-select-sm" path="orderPropertyInfo.primaryRes" >
			                            	<%-- <form:option value="">Select</form:option> --%>
			                                <form:option value="0">No</form:option>
			                                <form:option value="1">Yes</form:option>
			                            </form:select>
			                        </div>
			                    </div>
			                    <div class="row">
			                    	<div class="col-4">
										Land Records Certified/Good Through Date:
										<form:input type="date" class="form-control form-control-sm" path="orderPropertyInfo.certifiedDt" />
									</div>	
			                        <div class="col-4">
										Judgment Certified/Good Through Date: 
										<form:input type="date" class="form-control form-control-sm" path="orderPropertyInfo.judgCertifiedDt" />
									</div>	
			                    </div>
			                    <div class="row">
			                        <div class="col-12">
			                            PUD/HOA:<form:textarea class="form-control form-control-sm" path="orderPropertyInfo.puHoa"  />
			                        </div>
			                    </div>
			                </div>
			                <div class="modal-footer">
			                    <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
			                    <button class="btn btn-xs btn-primary" data-bs-dismiss="modal">Save</button>
			                </div>
				        </div>
				    </div>
				</div>		
			    </form:form>
            </div>
            

            <!-- Dead/Mortgage/Legal tab -->
            <div class="tab-pane fade border border-dark p-2" id="dead-mortgage-legal" role="tabpanel">
            	 <!-- Verification Confirmation Modal -->
				<div class="modal fade" id="verfConfDeedModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyDeed" method="post" modelAttribute="deedInfo">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
							    <div class="col-md-4 mb-3">
									<form:checkbox id="verifyDeedId" class="form-check-input" path="verified"/>
									<label> Verify</label>
								</div>
				       			<strong>Are you sure you want to verify/Non-verify the Deed!</strong> 
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Save</button>
					      </div>
					    </div>
				      </form:form>
				  </div>
				</div>
				
            	<table class="table table-responsive table-sm table-bordered">
			      <thead class="table-light">
			        <tr>
			          <th colspan="4" class="text-center tex-fw">Order Information</th>
			        </tr>
			      </thead>
			      <tbody>
			        <tr>
			          <td colspan="2">Owner Name: <b>${order.borrowerName}</b></td>
			          <td colspan="2">OrderType: <b>${order.orderType}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Buyer Name: <b>${order.buyerName}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Address Given:<b>${order.address}</b></td>
			        </tr>
			      </tbody>
			    </table>
			    <!-- Dead -->
           	    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-end align-items-center border border-dark p-1">
			        <div>
			            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
			            <c:if test="${order.orderDeedInfo.size() > 0}">
			           		<button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfConfDeedModal"
			           							  data-verified="${order.orderDeedInfo[0].verified}">Verify</button>
			           	</c:if>
			            <button type="button" class="btn btn-xs btn-success" id="currentDeadAddBtn" data-bs-toggle="modal"
			            		 data-bs-target="#currentDeedModal">Add Deed</button>
			        </div>
			    </div>
			    <c:if test="${order.orderDeedInfo.size() > 0}">
				    <c:forEach var="deed" items="${order.orderDeedInfo}" varStatus="status">
				            <table class="table table-sm table-responsive table-bordered mt-1 p-1">
				            	<thead>
				            		<tr>
				                        <td colspan="3">
				                        	<div class="d-flex justify-content-between align-items-center">
				                        		<span><strong>${deed.deedSubType}</strong> </span>
				                        		
				                        		<c:if test="${deed.verified}">
					                                <span>(Verified by: <b>${deed.verifiedBy}</b>)</span>
					                            </c:if>
					                            
					                            <span>Last Saved: <b>${deed.createdBy} 
					                           	 		<fmt:formatDate value="${deed.createdTs}" pattern="MM/dd/yyyy HH:mm:ss"/></b>
					                           	</span>
					                           	
					                            <button type="button" id="editDeed" class="btn edit-del-btn-xs btn-success float-end" 
					                                data-bs-toggle="modal"
					                                data-bs-target="#currentDeedModal"
					                                data-id="${deed.id}"
					                                data-outsale="${deed.outSale}"
					                                data-deedtype="${deed.deedType}"
					                                data-deedsubtype="${deed.deedSubType}"
					                                data-otherstype="${deed.othersType}"
					                                data-grantee="${deed.grantee}" 
					                                data-grantor="${deed.grantor}"
					                                data-groundrent="${deed.groundRent}"
					                                data-duedt="${deed.dueDt}"
					                                data-vestee="${deed.vestee}" 
					                                data-blank="${deed.blank}" 
					                                data-deedattached="${deed.deedAttached}" 
					                                data-consideration="${deed.consideration}" 
					                                data-armslength="${deed.armsLength}"
					                                data-notarmslength="${deed.notArmsLength}" 
					                                data-bk="${deed.bk}" 
					                                data-pg="${deed.pg}" 
					                                data-docid="${deed.docId}"
					                                data-feetype="${deed.feeType}"
					                                data-dt="${deed.dt}"
					                                data-rec="${deed.rec}" 
					                                data-comments="${deed.comments}"
					                                data-verified="${deed.verified}"
					                                >
				                                	<img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
				                            	</button>
				                        	</div>
				                        </td>
				                    </tr>
				                    <tr> <td colspan="3"> Part of Parcel/Out Sale: <b>${deed.outSale ? 'Yes' : 'No'}</b> </td></tr>
				            	</thead>
				                <tbody>
				                    <tr>
				                        <td colspan="3">Deed Type:
				                        	<strong>
											    <c:choose>
											        <c:when test="${deed.deedType == 'Others'}">
											            ${deed.othersType}
											        </c:when>
											        <c:otherwise>
											            ${deed.deedType}
											        </c:otherwise>
											    </c:choose>
											</strong>
				                        </td>
				                    </tr>
				                    <tr>
				                        <td colspan="3">Grantee: <strong>${deed.grantee}</strong></td>
				                    </tr>
				                    <tr>
				                        <td colspan="3">Grantor: <strong>${deed.grantor}</strong></td>
				                    </tr>
				                    <tr>
				                        <td colspan="3">Vesting: <strong>${deed.vestee}</strong></td>
				                    </tr>
				                    <tr>
				                        <td>Deed Attached: <strong>${deed.deedAttached ? 'Yes' : 'No'}</strong></td>
				                        <td colspan="2">Consideration: <strong>${deed.consideration}</strong></td>
				                    </tr>
				                    <tr>
				                        <td>
							        		Book/Page: BK: <strong>${deed.bk} </strong> PG:<strong>${deed.pg}</strong>
							        		&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
							        		${deed.docType}: <strong>${deed.docId}</strong>
							        	</td>
							        	<td colspan="2">
							            	Date: <strong><fmt:formatDate value="${deed.dt}" pattern="MM/dd/yyyy"/></strong>
							            	&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
							            	Rec: <strong><fmt:formatDate value="${deed.rec}" pattern="MM/dd/yyyy"/></strong>
							            </td>
				                    </tr>
				                    <tr>
				                        <td>Fee Type: <strong>${deed.feeType}</strong></td>
				                        <td colspan="2">
				                        	GroundRent: <strong>${deed.groundRent}</strong> 
				                        	&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
				                        	Due Dates: <strong><fmt:formatDate value="${deed.dueDt}" pattern="MM/dd/yyyy"/></strong>
				                        </td>
				                    </tr>
				                    <tr>
				                        <td colspan="3">Comments: <strong>${deed.comments}</strong> </td>
				                    </tr>
				                </tbody>
				            </table>
				    </c:forEach>
				</c:if>
			    
			    <!-- Deed Modal for Add/Edit -->
			    <div class="modal modal-xl fade" id="currentDeedModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			        <div class="modal-dialog modal-dialog-scrollable modal-xl border border-dark">
			        	<form:form  action="/order-management/orders/abstract/${order.id}/updateOrderDeedInfo"
			                    															 method="post" modelAttribute="deedInfo">
			            <div class="modal-content">
			                <div class="modal-header">
			                    <h5 class="modal-title">Current Deed Information</h5>
			                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			                </div>
			                <div class="modal-body">
		                        <div class="row mb-2">
		                        	<div class="col-md-4">
										<form:checkbox class="form-check-input"  path="outSale" />
										<label> Part of Parcel/Out Sale</label>
									</div>
									<div class="col-md-4">
										<form:hidden id="deedId" path="id" />
									</div>
								</div>
								 <div class="row mb-2">
								 	<div class="col-md-4">
										Deed Type:
										<form:select class="form-select form-select-sm" id="currDeedType" path="deedType" required="true">
											<form:option value="">Select</form:option>
											<form:option value="Deed">Deed</form:option>
											<form:option value="Warranty Deed">Warranty Deed</form:option>
											<form:option value="Quit Claim Deed">Quit Claim Deed</form:option>
											<form:option value="Deed in Lieu of fore closure">Deed in Lieu of fore closure</form:option>
											<form:option value="Others">Others</form:option>
								        </form:select>
									</div>
									<div class="col-md-4">
										Deed Category:
								        <form:input type="text" class="form-control form-control-sm" id="deedSubType"  path="deedSubType"/>
									</div>
									<div class="col-md-4" id="deedOthersTypeDiv" style="display: none;">
										<label>Specify Others Type:</label>
    									<form:input type="text" id="deedOthersType" class="form-control form-control-sm" path="othersType" />
									</div>
								 </div>
								 <div class="row mb-2">
								 	<div class="col-md-4">
										<label>Grantee:</label>
										<form:textarea class="form-control form-control-sm" path="grantee" />
									</div>
									<div class="col-md-4">
										<label>Grantor:</label>
										<form:textarea class="form-control form-control-sm" path="grantor" />
									</div>
								 </div>
								<div class="row mb-2">
									<div class="col-md-4">
										<label>Vesting:</label>
										<form:textarea type="text" class="form-control form-control-sm" path="vestee"/>
									</div>
									<div class="col-md-4 mt-4">
										<form:checkbox class="form-check-input" path="blank"/>
										<label> Blank</label>
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-md-4">
										Deed attached:
										<form:select class="form-select form-select-sm" path="deedAttached">
											<form:option value="0">No</form:option>
											<form:option value="1">Yes</form:option>
										</form:select>
									</div>
									<div class="col-md-4">
										Consideration:
										<form:input type="number" class="form-control form-control-sm" step="1" path="consideration" />
									</div>
									<div class="col-md-2  mt-4">
										<form:checkbox class="form-check-input"  path="armsLength" />
								        Arms Length
									</div>
									<div class="col-md-2  mt-4">
										<form:checkbox class="form-check-input"  path="notArmsLength" />
										Not Arms Length
									</div>
								</div>	
								<div class="row mb-3">
									<div class="col-md-2">
										Doc Type:
										<form:select class="form-select form-select-sm" path="docType" required="true">
											<form:option value="Inst ID">Inst ID</form:option>
											<form:option value="Doc ID">Doc ID</form:option>
											<form:option value="CRFN">CRFN</form:option>
											<form:option value="CRN">CRN</form:option>
											<form:option value="File No">File No</form:option>
											<form:option value="Foil No">Foil No</form:option>
											<form:option value="Others">Others</form:option>
										</form:select>
									</div>
									<div class="col-md-2 mt-3">
										<form:input class="form-control form-control-sm" path="docId" />
									</div>
									<div class="col-md-2">
										BK:<form:input class="form-control form-control-sm" path="bk" />
									</div>
									<div class="col-md-2">
										PG:<form:input  class="form-control form-control-sm" path="pg" />
									</div>
									<div class="col-md-2">
										Date:<form:input type="date" class="form-control form-control-sm" path="dt" />
									</div>			
									<div class="col-md-2">
										Rec:<form:input type="date" class="form-control form-control-sm" path="rec" />
									</div>
								</div>
								<div class="row mb-3">
									<div class="col-2">
										Ground Rent:<form:input class="form-control form-control-sm" path="groundRent" />
									</div>
									<div class="col-2">
										Due Date:<form:input type="date" class="form-control form-control-sm" path="dueDt" />
									</div>
									<div class="col-2">
										Fee Type:<form:input class="form-control form-control-sm" path="feeType" />
									</div>
								</div>
								<div class="row mb-3">
				                    <div class="col-md-4">
									    Comments Help:
									    <select id="ddCommentSel" class="form-select form-select-sm">
									        <option value="">Select</option>
									        <c:forEach items="${commentsMap['SEARCH']}" var="comm">
									            <option value="${comm.content}">
									                ${fn:escapeXml(comm.content)}
									            </option>
									        </c:forEach>
									    </select>
									</div>
									<div class="col-6">
										Comments:<form:textarea id="ddCommentText" class="form-control form-control-sm" path="comments" />
									</div>
									<div class="col-2 mt-4">
										<form:checkbox class="form-check-input" path="deleted"/>
										<label class="text-danger"> Delete</label>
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
			    </div>
			    
			    <!-- Mortgage -->
           	    <div class="border border-dark mt-1 p-1">
           	    	<!-- Verify Confirmation Mortgage Modal -->
					<div class="modal fade" id="verfConfMortgageModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
					  <div class="modal-dialog">
					     <form:form action="/order-management/orders/abstract/${order.id}/verifyMortgage" method="post" modelAttribute="mortgageInfo">
						    <div class="modal-content">
						      <div class="modal-header">
						        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
						        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						      </div>
						      <div class="modal-body">
							    <div class="col-md-4 mb-3">
									<form:checkbox id="verifyMortgageId" class="form-check-input" path="verified"/>
									<label> Verify</label>
								</div>
				       			<strong>Are you sure you want to verify/Non-verify the Mortgage!</strong> 
						      </div>
						      <div class="modal-footer">
						        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
						        <button class="btn btn-xs btn-danger">Save</button>
						      </div>
						    </div>
					      </form:form>
					  </div>
					</div>
					
           	    	<div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-end align-items-center border border-dark p-1">
				        <div>
				        	<c:if test="${order.orderMortgageInfo.size() > 0}">
				        		<button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfConfMortgageModal"
				        								data-verified="${order.orderMortgageInfo[0].verified}">Verify</button>
				            </c:if>
				            <button type="button" class="btn btn-xs btn-success" id="mortgageAddBtn" data-bs-toggle="modal"
				            		 data-bs-target="#addMortgageModal">Add Mortgage/DOT/Assignment, etc</button>
				        </div>
				    </div>
			   		<c:if test="${order.orderMortgageInfo.size() > 0}">
			   			<c:forEach var="mortgage" items="${order.orderMortgageInfo}" varStatus="status">
			   				<table class="table table-sm table-responsive table-bordered mt-2">
						        <tbody>
						        	<tr>
									    <td colspan="3">
									        <div class="d-flex justify-content-between align-items-center">
									        	<span><strong>
									        		<c:choose>
												        <c:when test="${mortgage.mortgageType == 'Others'}">
												            ${mortgage.othersType} Information
												        </c:when>
												        <c:otherwise>
												            ${mortgage.mortgageType} Information
												        </c:otherwise>
												    </c:choose>
									        	</strong></span>
									        	
								                <c:if test="${mortgage.verified}">
								                    <span>(Verified by: <b>${mortgage.verifiedBy}</b>)</span>
								                </c:if>
								                
									            <span>Last Saved: ${mortgage.createdBy} | 
									            		<b><fmt:formatDate value="${mortgage.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" /></b>
									            </span>
									
									            <!-- Right-aligned button -->
									            <button type="button" id="editMortgage" class="btn edit-del-btn-xs btn-success float-end"
									                data-bs-toggle="modal"
									                data-bs-target="#addMortgageModal" 
									                data-id="${mortgage.id}"
									                data-mortgagetype="${mortgage.mortgageType}"
									                data-otherstype="${mortgage.othersType}"
									                data-mortagagor="${mortgage.mortagagor}"
									                data-trustee="${mortgage.trustee}"
									                data-lender="${mortgage.lender}"
									                data-mortagee="${mortgage.mortagee}"
									                data-blank="${mortgage.blank}"
									                data-amount="${mortgage.amount}"
									                data-open="${mortgage.open}"
									                data-close="${mortgage.close}"
									                data-bk="${mortgage.bk}"
									                data-pg="${mortgage.pg}"
									                data-docid="${mortgage.docId}"
									                data-dt="${mortgage.dt}"
									                data-rec="${mortgage.rec}" 
									                data-maturityDt="${mortgage.maturityDt}"
									                data-comments="${mortgage.comments}"
									                data-verified="${mortgage.verified}">
									                <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
									            </button>
									        </div>
									    </td>
									</tr>
						            <tr>
						                <td colspan="3">${mortgage.mortgageType} Type: 
						                	<strong>
											    <c:choose>
											        <c:when test="${mortgage.mortgageType == 'Others'}">
											            ${mortgage.othersType}
											        </c:when>
											        <c:otherwise>
											            ${mortgage.mortgageType}
											        </c:otherwise>
											    </c:choose>
											</strong>
						                </td>
						            </tr>
						            <tr>
						                <td colspan="3">
						                	<c:choose>
										        <c:when test="${mortgage.mortgageType == 'Assignment'}">
										            Assignor:
										        </c:when>
										        <c:otherwise> 
										        	Mortgagor(s):
										        </c:otherwise>
										    </c:choose>
						                	<strong>${mortgage.mortagagor}</strong>
						                </td>
						            </tr>
						            <c:if test="${mortgage.mortgageType != 'Assignment'}">
							            <tr>
							                <td>Trustee: <strong>${mortgage.trustee}</strong></td>
							                <td colspan="2">Lender: <strong>${mortgage.lender}</strong></td>
							            </tr>
						            </c:if>
						            <tr>
						                <td colspan="3">
						                	<c:choose>
										        <c:when test="${mortgage.mortgageType == 'Assignment'}">
										            Assignee:
										        </c:when>
										        <c:otherwise> 
										        	Mortgagee(s):
										        </c:otherwise>
										    </c:choose>
						                	<strong>${mortgage.mortagee}</strong>
						                </td>
						            </tr>
						            <tr>
						                <td>
							        		Book/Page: BK: <strong>${mortgage.bk} </strong> PG:<strong>${mortgage.pg}</strong>
							        		&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
							        		${mortgage.docType}: <strong>${mortgage.docId}</strong>
							        	</td>
							        	<td colspan="2">
							            	Date: <strong><fmt:formatDate value="${mortgage.dt}" pattern="MM/dd/yyyy"/></strong>
							            	&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
							            	Rec: <strong><fmt:formatDate value="${mortgage.rec}" pattern="MM/dd/yyyy"/></strong>
							            </td>
						            </tr>
						            <tr>
						            	<td>Amount: <strong>${mortgage.amount}</strong></td>
						            	<td>OpenEnd: <strong>${mortgage.open ? 'Yes' : 'No'}</strong> </td>
						                <td>Maturity Date: <strong><fmt:formatDate value="${mortgage.maturityDt}" pattern="MM/dd/yyyy"/> </strong> </td>
						            </tr>
						            <tr>
						                <td colspan="4"> Comments: <strong>${mortgage.comments}</strong> </td>
						            </tr>
						        </tbody>
						    </table>
			   			</c:forEach>
			   		</c:if>
				    
				</div>
				
				<!-- Mortgage Modal to add and edit -->
			    <div class="modal modal-xl fade" id="addMortgageModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			        <div class="modal-dialog border border-dark">
			        	<form:form  action="/order-management/orders/abstract/${order.id}/updateOrderMortgageInfo"
			                    															 method="post" modelAttribute="mortgageInfo">
			            <div class="modal-content">
			                <div class="modal-header">
			                    <h5 class="modal-title">Mortgage Schedule/Deed of trust information</h5>
			                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			                </div>
			                <div class="modal-body">
		                        <div class="row mb-2">
									<div class="col-md-4">
										Mortgage Type:
										<form:select id="mgType" class="form-select form-select-sm" path="mortgageType">
											<form:option value="">Select</form:option>
											<form:option value="Deed of Trust">Deed of Trust</form:option>
											<form:option value="Assignment">Assignment</form:option>
											<form:option value="Mortgage">Mortgage</form:option>
											<form:option value="Others">Others</form:option>
								        </form:select>
								        <form:hidden id="mgId" path="id" />
									</div>
									<div class="col-md-4" id="mgOthersTypeDiv" style="display: none;">
										<label for="othersType">Specify Others Type:</label>
    									<form:input type="text" id="mgOthersType" class="form-control form-control-sm" path="othersType" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-md-4">
										<label>Mortgagor/Assignor:</label>
										<form:textarea id="mgMortgagor" class="form-control form-control-sm" path="mortagagor" />
									</div>
									<div class="col-md-4">
										<label>Trustee:</label>
										<form:textarea id="mgTrustee" class="form-control form-control-sm" path="trustee" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-md-4">
										<label>Mortagee/Assignee:</label>
										<form:textarea id="mgMortagee" type="text" class="form-control form-control-sm" path="mortagee"/>
									</div>
									<div class="col-md-4">
										<label>Lender:</label>
										<form:textarea id="mgLender" type="text" class="form-control form-control-sm" path="lender"/>
									</div>
								</div>
								<div class="row mb-3 mt-1">
									<div class="col-md-2">
										BK:<form:input id="mgBk" class="form-control form-control-sm" path="bk" />
									</div>
									<div class="col-md-2">
										PG:<form:input id="mgPg" class="form-control form-control-sm" path="pg" />
									</div>
									<div class="col-md-2">
										Date:<form:input id="mgDt" type="date" class="form-control form-control-sm" path="dt" />
									</div>			
									<div class="col-md-2">
										Rec:<form:input id="mgRec" type="date" class="form-control form-control-sm" path="rec" />
									</div>
									<div class="col-md-2">
										<label>Maturity Date:</label>
										<form:input id="mgMaturityDt" type="date" class="form-control form-control-sm" path="maturityDt" />
									</div>
									<div class="col-md-2">
										<label>Amount:</label>
										<form:input id="mgAmount" type="number" class="form-control form-control-sm" step="1" path="amount" />
									</div>
								</div>
								<div class="row mt-3">
									<div class="col-md-2">
										Doc Type:
										<form:select class="form-select form-select-sm" path="docType" required="true">
											<form:option value="Inst ID">Inst ID</form:option>
											<form:option value="Doc ID">Doc ID</form:option>
											<form:option value="CRFN">CRFN</form:option>
											<form:option value="CRN">CRN</form:option>
											<form:option value="File No">File No</form:option>
											<form:option value="Foil No">Foil No</form:option>
											<form:option value="Others">Others</form:option>
										</form:select>
									</div>
									<div class="col-md-2 mt-3">
										<form:input id="mgDoc" class="form-control form-control-sm" path="docId" />
									</div>
									<div class="col-md-2 mt-3">
										<form:checkbox id="mgBlank" class="form-check-input" path="blank"/>
										<label>Blank</label>
									</div>
									<div class="col-md-2 mt-3">
										<form:checkbox id="mgOpen" class="form-check-input"  path="open" />
								        <label>Open</label>
									</div>
									<div class="col-md-2 mt-3">
										<form:checkbox id="mgClose" class="form-check-input"  path="close" />
										<label>Close</label>
									</div>
								</div>	
								<div class="row mb-1 mt-2">
				                    <div class="col-md-4">
									    Comments Help:
									    <select id="mgCommentSel" class="form-select form-select-sm">
									        <option value="">Select</option>
									        <c:forEach items="${commentsMap['SEARCH']}" var="comm">
									            <option value="${comm.content}">
									                ${fn:escapeXml(comm.content)}
									            </option>
									        </c:forEach>
									    </select>
									</div>
									<div class="col-6">
										Comments:<form:textarea id="mgCommentsText" class="form-control form-control-sm" path="comments" />
									</div>
								</div>
								<div class="row mt-1">
									<div class="col-3 mt-4">
										<form:checkbox class="form-check-input" path="deleted"/>
										<label class="text-danger"> Delete</label>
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
			    </div>
			    
			    <!-- Legal Information Section -->
			    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark mt-2 p-1">
			        <strong>Legal Information</strong>
			         
			        <span>   
			       		 <c:if test="${order.orderLegalInfo.verified}"> (Verified by: ${order.orderLegalInfo.verifiedBy}) </c:if>
			        </span>
			        
			        <span><c:if test="${order.orderLegalInfo.modifiedBy != null}">Last Saved: ${order.orderLegalInfo.modifiedBy} |
			        			 <b><fmt:formatDate value="${order.orderLegalInfo.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </b></c:if>
			        </span>
			        <div>
			        	<c:if test="${addlInfo != null}">
			        		<button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#verfLegalInfoModal"
			        								data-verified="${order.orderLegalInfo.verified}">Verify</button>
			        	</c:if>
			        	<!-- <button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button> -->
			        	<c:if test ="${order.orderLegalInfo == null || !order.orderLegalInfo.verified}">
				        	<button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#legalInfoModal"
				        															  data-id="${order.orderLegalInfo.id}"
				        															  data-legalinfo="${order.orderLegalInfo.legalInfo}"
				        															  >Add/Update</button>
					  	</c:if>
			        </div>
			        
                </div>
                <c:if test="${order.orderLegalInfo.legalInfo != null}">
	                <div class="bg-primary bg-opacity-10 border border-dark p-1 mt-1">
	                   ${order.orderLegalInfo.legalInfo }
	                </div>
                </c:if> 
				
				 <!-- Add/Edit Legal Information -->
                <div class="modal modal-xl fade" id="legalInfoModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog">
				        <form:form action="/order-management/orders/abstract/${order.id}/updateOrderLegalInfo" method="post" modelAttribute="order">
				            <div class="modal-content">
				                <div class="modal-header">
				                    <h5 class="modal-title">Legal Information</h5>
				                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				                </div>
				                <div class="modal-body">
				                    <div class="row mb-2">
				                        <div class="col-md-10">
				                            <label for="addlIn">Comments:</label>
				                            <form:textarea style="height: 200px;" class="form-control" id="legalInfo" path="orderLegalInfo.legalInfo" required="true" />
				                            <form:hidden id="legalInfoId" path="orderLegalInfo.id" />
				                        </div>
				                    </div>
				                </div>
				                <div class="modal-footer">
				                    <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
				                    <button type="submit" class="btn btn-xs btn-primary">Save</button>
				                </div>
				            </div>
				        </form:form>
				    </div>
				</div>
				
				 <!-- Verify Confirmation Modal -->
				<div class="modal fade" id="verfLegalInfoModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyOrderLegalInfo" method="post" modelAttribute="legalInfo">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
				         	<div class="col-md-4 mb-3">
								<form:checkbox id="verifyLegalInfoId" class="form-check-input" path="verified"/>
								<label> Verify</label>
							</div>
			       			<strong>Are you sure you want to verify/Non-verify the Legal Information!</strong> 
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Save</button>
					      </div>
					    </div>
				      </form:form>
				   </div>
				</div>
              
            </div>   <!-- end of deed/mortgage/legal tab section -->
            
            
            <!-- Chain Of Title Tab -->
            <div class="tab-pane fade border border-dark p-2" id="chain-of-title" role="tabpanel">
            
           		<!-- Verify Confirmation Modal -->
				<div class="modal fade" id="verfChainOfTitleModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyChainOfTitle" method="post" modelAttribute="title">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					        	<div class="col-md-4 mb-3">
									<form:checkbox id="verifyTitleId" class="form-check-input" path="verified"/>
									<label> Verify</label>
								</div>
				       			<strong>Are you sure you want to verify/Non-verify the Title!</strong> 
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Verify</button>
					      </div>
					    </div>
				      </form:form>
				  </div>
				</div>
					
				<table class="table table-responsive table-sm table-bordered">
			      <thead class="table-light">
			        <tr>
			          <th colspan="4" class="text-center fw-bold">Order Information</th>
			        </tr>
			      </thead>
			      <tbody>
			        <tr>
			          <td colspan="2">Owner Name: <b>${order.borrowerName}</b></td>
			          <td colspan="2">OrderType: <b>${order.orderType}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Buyer Name: <b>${order.buyerName}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Address Given:<b>${order.address}</b></td>
			        </tr>
			      </tbody>
			    </table>
				<div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1">
				    <div class="flex-grow-1 text-center">
				        <span class="fw-bold">Chain of Title Information</span>
				    </div> 
				    <div>
				        <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
				        <c:if test="${order.orderChainOfTitle.size() > 0}">
				            <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfChainOfTitleModal"
				                data-verified="${order.orderChainOfTitle[0].verified}">Verify</button>
				        </c:if>
				        <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#chainOfTitleModal">Add COT</button>
				    </div>
				</div>
				<c:if test="${order.orderChainOfTitle.size() > 0}">
				   <c:forEach var="title" items="${order.orderChainOfTitle}" varStatus="status">
					<table class="table table-sm table-responsive table-bordered mt-2">
						<thead>
							<tr>
				        		<td colspan="2">
								  <div class="d-flex justify-content-between align-items-center">
								    <!-- Left-aligned COT -->
								    <div class="flex-shrink-0">
								        <strong>Chain of Title(${status.index + 1})</strong>
								    </div>
								
								    <!-- Center-aligned Verified By and Modified By -->
								    <div class="d-flex flex-grow-1 justify-content-center">
								        <span class="me-3">
								            <c:if test="${title.verified}">
								                (Verified by: <b>${title.verifiedBy}</b>)
								            </c:if>
								        </span>
								        <span>
								            Last Saved By: <b>${title.modifiedBy}</b>
								        </span>
								    </div>
								
								    <!-- Right-aligned Edit button -->
								    <button
								        type="button"
								        id="editTitle"
								        class="btn edit-del-btn-xs btn-success"
								        data-bs-toggle="modal"
								        data-bs-target="#chainOfTitleModal"
								        data-id="${title.id}"
								        data-deedtype="${title.deedType}"
								        data-otherstype="${title.titleDeedOthersType}"
								        data-grantee="${title.grantee}"
								        data-grantor="${title.grantor}"
								        data-vestee="${title.vestee}"
								        data-deedAttached="${title.deedAttached}"
								        data-consideration="${title.consideration}"
								        data-armsLength="${title.armsLength}"
								        data-notArmsLength="${title.notArmsLength}"
								        data-bk="${title.bk}"
								        data-pg="${title.pg}"
								        data-dt="${title.dt}"
								        data-rec="${title.rec}"
								        data-docId="${title.docId}"
								        data-comments="${title.comments}"
								        data-verified="${title.verified}">
								        <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img" alt="Edit">
								    </button>
								</div>
								</td>
				        	</tr>
						</thead>
					    <tbody>
					        <tr>
					            <td colspan="2">Deed Type:
					            	<strong>
									    <c:choose>
									        <c:when test="${title.deedType == 'Others'}">
									            ${title.titleDeedOthersType}
									        </c:when>
									        <c:otherwise>
									            ${title.deedType}
									        </c:otherwise>
									    </c:choose>
									</strong>
					            </td>
					        </tr>
					        <tr>
					            <td colspan="2">Grantee: <strong>${title.grantee}</strong></td>
					        </tr>
					        <tr>
					            <td colspan="2">Grantor: <strong>${title.grantor}</strong></td>
					        </tr>
					        <tr>
					            <td colspan="2">Vesting: <strong>${title.vestee}</strong></td>
					        </tr>
					        <tr>
					            <td>Deed Attached: <strong>${title.deedAttached}</strong></td>
					            <td>Consideration: <strong>${title.consideration}</strong></td>
					        </tr>
					        <tr>
					        	<td>
					        		Book/Page: BK: <strong>${title.bk} </strong> PG:<strong>${title.pg}</strong>
					        		&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
					        		${title.docType}: <strong>${title.docId}</strong>
					        	</td>
					        	<td>
					            	Date: <strong><fmt:formatDate value="${title.dt}" pattern="MM/dd/yyyy"/></strong>
					            	&emsp;&emsp;&emsp;&emsp;&emsp;&emsp; &emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;&emsp;
					            	Rec: <strong><fmt:formatDate value="${title.rec}" pattern="MM/dd/yyyy"/></strong>
					            </td>
					        </tr>
					        <tr>
					            <td colspan="2"> Comments:${title.comments} </td>
					        </tr>
					    </tbody>
					</table>
				</c:forEach>
				</c:if>
            </div>
            
            <!-- Modal to Add Chain of Title Structure -->
		    <div class="modal modal-xl fade" id="chainOfTitleModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		        <div class="modal-dialog">
		        	<form:form  action="/order-management/orders/abstract/${order.id}/updateOrderChainOfTitle" method="post" modelAttribute="title">
		            <div class="modal-content">
		                <div class="modal-header">
		                    <h5 class="modal-title">Add/Update Title</h5>
		                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
		                </div>
		                <div class="modal-body">
	                        <div class="row mb-2">
								<div class="col-md-4">
									Deed Type:
									<form:select class="form-select form-select-sm" id="titleDeedType" path="deedType" required="true">
										<form:option value="">Select</form:option>
										<form:option value="Deed">Deed</form:option>
										<form:option value="Warranty Deed">Warranty Deed</form:option>
										<form:option value="Quit Claim Deed">Quit Claim Deed</form:option>
										<form:option value="Deed in Lieu of fore closure">Deed in Lieu of fore closure</form:option>
										<form:option value="Others">Others</form:option>
							        </form:select>
							        <form:hidden id="titleId" path="id" /> 
								</div>
								<div class="col-md-4" id="titleDeedOthersTypeDiv" style="display: none;">
									<label>Specify Others Type:</label>
   									<form:input type="text" id="titleDeedOthersType" class="form-control form-control-sm" path="titleDeedOthersType" />
								</div>
								<div class="col-md-4">
									Vesting:
									<%-- <form:select class="form-select" id="titleVestee" path="vestee">
										<option selected>Select</option>
										<option value="1">As Sole Owner</option>
									</form:select> --%>
									<form:input type="text" id="titleVestee" class="form-control form-control-sm" path="vestee" />
								</div>
							</div>
							<div class="row mb-2">
								<div class="col-md-6">
									Grantee:<form:textarea class="form-control" id="titleGrantee" path="grantee" />
								</div>
								<div class="col-md-6">
									Grantor:<form:textarea class="form-control" id="titleGrnator" path="grantor" />
								</div>
							</div>
							<div class="row mt-2">
								<div class="col-md-3">
									Deed Attached:
									<form:select class="form-select" id="titleDeedAttached" path="deedAttached">
										<option value="YES">Yes</option>
										<option value="NO">No</option>
									</form:select>
								</div>
								<div class="col-md-3">
									Consideration:
									<form:input type="text" class="form-control" id="titleConsideration" path="consideration" />
								</div>
								<div class="col-md-3 mt-4">
									<form:checkbox class="form-check-input" id="titleArmsLength"  path="armsLength" />
							        Arms Length
								</div>
								<div class="col-md-3 mt-4">
									<form:checkbox class="form-check-input" id="titleNotArmsLength"  path="notArmsLength" />
									Not Arms Length
								</div>
							</div>	
							<div class="row mb-3 mt-1">
								<div class="col-md-2">
									Doc Type:
									<form:select class="form-select form-select-sm" path="docType" id="titleDocType" required="true">
										<form:option value="Inst ID">Inst ID</form:option>
										<form:option value="Doc ID">Doc ID</form:option>
										<form:option value="CRFN">CRFN</form:option>
										<form:option value="CRN">CRN</form:option>
										<form:option value="File No">File No</form:option>
										<form:option value="Foil No">Foil No</form:option>
										<form:option value="Others">Others</form:option>
									</form:select>
								</div>
								<div class="col-md-2 mt-3">
									<form:input id="titleDocId" class="form-control form-control-sm" path="docId" />
								</div>
								<div class="col-md-2">
									BK:<form:input class="form-control" id="titleBk"  path="bk" />
								</div>
								<div class="col-md-2">
									PG:<form:input class="form-control" id="titlePg"  path="pg" />
								</div>
								<div class="col-md-3">
									Date: <form:input type="date" class="form-control" id="titleDt"  path="dt" />
								</div>			
								<div class="col-md-3">
									Rec: <form:input type="date" class="form-control" id="titleRec"  path="rec" />
								</div>
							</div>
							<div class="row mb-1">
								<div class="col-md-6">
									Comments: <form:textarea class="form-control" id="titleComments"  path="comments" />
								</div>
								<div class="col-3 mt-4">
									<form:checkbox class="form-check-input" path="deleted"/>
									<label class="text-danger"> Delete</label>
								</div>
							</div>
		                </div>
		                <div class="modal-footer">
		                    <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
		                    <button class="btn btn-xs btn-primary" >Save</button>
		                </div>
		            </div>
		            </form:form>
		        </div>
		    </div>
            
            <!-- Judgment/Liens Tab -->
            <div class="tab-pane fade border border-dark p-2" id="judge-lines" role="tabpanel">
            
            	<!-- Verify Confirmation Modal -->
				<div class="modal fade" id="verfJudgModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyJudgment" method="post" modelAttribute="judg">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					        	<div class="col-md-4 mb-3">
									<form:checkbox id="verifyJudgId" class="form-check-input" path="verified"/>
									<label>Verify</label>
								</div>
				       			<strong>Are you sure you want to verify/Non-verify the Judgment!</strong> 
				       			<div id="error-message" class="text-danger mt-2" style="display: none;">Please add general comments before verifying.</div>
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button type="button"  id="saveJudgButton" class="btn btn-xs btn-danger">Save</button>
					      </div>
					    </div>
				      </form:form>
				  </div>
				</div>
				
				<table class="table table-responsive table-sm table-bordered">
			      <thead class="table-light">
			        <tr>
			          <th colspan="4" class="text-center fw-bold">Order Information</th>
			        </tr>
			      </thead>
			      <tbody>
			        <tr>
			          <td colspan="2">Owner Name: <b>${order.borrowerName}</b></td>
			          <td colspan="2">OrderType: <b>${order.orderType}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Buyer Name: <b>${order.buyerName}</b></td>
			        </tr>
			        <tr>
			          <td colspan="4">Address Given:<b>${order.address}</b></td>
			        </tr>
			      </tbody>
			    </table>
				
           	    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1 mb-1">
           	    	<div class="flex-grow-1 text-center">
				        <span class="fw-bold">Judgments and Liens</span>
				    </div>
			        <div>
				        <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
				        <c:if test="${order.orderJudgLiens.size() > 0}">
				        	<button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfJudgModal"
				        							data-verified="${order.orderJudgLiens[0].verified}">Verify</button>
				        </c:if>
				        <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#judgModal">Add Name</button>
			        </div>
			    </div>
			    
			    <c:if test="${order.orderJudgLiens.size() > 0}">
				  <c:forEach var="judg" items="${order.orderJudgLiens}" varStatus="status">
				    <div class="card">
					    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1">
					    	<span>
					            <strong>JUDGMENTS, LIENS, LIS PENDENS Etc</strong>
					        </span>
					    	<c:if test="${judg.verified}">
						        <span>(Verified by: <b>${judg.verifiedBy}</b>)</span>
						        <span>Last Saved: ${judg.modifiedBy} | <b><fmt:formatDate value="${judg.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/></b></span>
					        </c:if>
					        <button type="button" id="editTitle" class="btn edit-del-btn-xs btn-success float-end" data-bs-toggle="modal"
	        						data-bs-target="#judgModal" 
                                    data-id="${judg.id}"
                                    data-namesrun="${judg.namesRun}"
                                    data-namescomments="${judg.namesComments}"
                                    data-bankruptcy="${judg.bankruptcy}"
                                    data-bankruptcyres="${judg.bankruptcyRes}"
                                    data-estatefound="${judg.estateFound}"
                                    data-estateres="${judg.estateRes}"
                                    data-estatecomments="${judg.estateComments}"
                                    data-jud="${judg.jud}"
                                    data-ftl="${judg.ftl}"
                                    data-stl="${judg.stl}"
                                    data-liens="${judg.liens}" 
                                    data-lis="${judg.lis}"
                                    data-ucc="${judg.ucc}"
                                    data-other="${judg.other}"
                                    data-casenos="${judg.caseNos}"
                                   <%--  data-blocklot="${judg.blockLot}"
                                    data-picjsc="${judg.piCjScComments}"
                                    data-comments="${judg.comments}" --%>
                                    data-verified="${judg.verified}"
                                    data-judgcases='${fn:escapeXml(judgCasesJson)}'
                                    data-action="edit">
                                    <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
                            </button>
					    </div>
					    <div class="card-body">
					    	<div class="bg-light p-2">
						        <span>Names Run: <b>${judg.namesRun}</b></span>
						        <span>Names Comments: <b>${judg.namesComments}</b></span>
						        <span class="ms-4">[Bankruptcy: <b>${judg.bankruptcy}</b> 
						        	<span class="ms-2">Bankruptcy Result: <b>${judg.bankruptcyRes}</b></span>
						        	<span class="ms-2">Estate Result: <b>${judg.estateRes}</b>]</span>
						        </span>
					    	</div>
						    <table class="table table-striped table-bordered mt-2">
						        <tbody>
						            <tr>
						                <td>JUDG:<strong>${judg.judTemp}</strong></td>
						                <td>FTL:<strong>${judg.ftlTemp}</strong></td>
						                <td>STL:<strong>${judg.stlTemp}</strong></td>
						                <td>LIENS:<strong>${judg.lienTemp}</strong></td>
						                <td>LIS:<strong>${judg.lisTemp}</strong></td>
						                <td>UCC:<strong>${judg.uccTemp}</strong></td>
						                <td>OTHER:<strong>${judg.otherTemp}</strong></td>
						            </tr>
						            <tr>
						                <td colspan="7">
						                    Case Numbers:
						                    <c:forEach var="jCase" items="${judg.judgCases}">
						                    	${jCase.caseNo} &nbsp;
						                    </c:forEach>
						                </td>
						            </tr>
						        </tbody>
						    </table>
						    <div class="d-flex justify-content-end">
							    <button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" 
							    	data-bs-target="#judgCaseDtlsModal"
							    	data-judgid="${judg.id}">Add Details</button>
							</div>
							
							<!-- adding the case details  -->
							<c:forEach var="jCase" items="${judg.judgCases}" varStatus="status">
								<table class="table table-sm mb-1 table-responsive table-bordered">
								    <tbody>
							            <tr>
							                <td class="text-center" colspan="2" >
							                	<span class="text-center">Details (${status.index + 1})</span>
							                </td>
							            </tr>
							            <tr>
							                <td class="text-end" colspan="2" >
							                    <button type="button" id="editJudgCaseDtls" class="btn edit-del-btn-xs btn-success" data-bs-toggle="modal"
							                        data-bs-target="#judgCaseDtlsModal" 
							                        data-judgid="${judg.id}"
							                        data-id="${jCase.id}"
							                        data-casetype="${jCase.caseType}"
							                        data-caseno="${jCase.caseNo}"
							                        data-recordeddt="${jCase.recordedDt}" 
							                        data-casedocid="${jCase.docId}"
							                        data-casedoctype="${jCase.caseDocType}"
							                        data-casepageno="${jCase.casePgNo}"
							                        data-casebkno="${jCase.caseBkNo}"
							                        data-caseamt="${jCase.caseAmt}"
							                        data-plaintiff="${jCase.plaintiff}"
							                        data-dependent="${jCase.dependent}"
							                        data-comments="${jCase.comments}">
							                        <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
							                    </button>
							                </td>
							            </tr>
							            <tr>
							                <td>
							                    <span class="me-4"><strong>${jCase.caseType}</strong></span>
							                    <span class="me-4">Docket #: <strong>${jCase.caseNo}</strong></span>
							                    <span>Recorded: 
							                        <strong><fmt:formatDate value="${jCase.recordedDt}" pattern="MM/dd/yyyy" /></strong>
							                    </span>
							                </td>
							                <td>
							                    <span class="me-4">Book/Page bk: <strong>${jCase.caseBkNo}</strong>
							                        Pg: <strong>${jCase.casePgNo}</strong></span>
							                    <span>Amount: <strong>$${jCase.caseAmt}</strong> </span>
							                </td>
							            </tr>
							            <tr>
							                <td></td>
							                <td>${jCase.caseDocType}: <strong>${jCase.docId}</strong></td>
							            </tr>
							            <tr>
							                <td>Plaintiff: <strong>${jCase.plaintiff}</strong></td>
							                <td>Defendant: <strong>${jCase.dependent}</strong></td>
							            </tr>
							            <tr>
							            	<td colspan="2">Comments: <strong>${jCase.comments}</strong></td>
							            </tr>
								    </tbody>
								</table>
							</c:forEach>
						</div>
				    </div>
			      </c:forEach>
				    <div class="border border-dark p-2 mt-1">
				   		<form:form  action="/order-management/orders/abstract/${orderId}/updateOrderJudgment" method="post" modelAttribute="judg">
					    	<form:hidden path="id" value="${order.orderJudgLiens[0].id}" />
					    	
					    	<c:if test="${order.orderJudgLiens[0].verified == true}">	
		                        <div class="col-md-12 mb-1">
		                            <label class="text-center fw-bold d-block">LIEN AGAINST BLOCK & LOT:</label>
		                            <form:textarea class="form-control form-control-sm" id="blockLot" path="blockLot"
									    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true" />
		                        </div>
		                        <div class="col-md-12 mb-1">
		                            <label class="text-center fw-bold d-block">PI/CJ/SC Comments:</label>
		                            <form:textarea class="form-control form-control-sm" id="piCjScComments" path="piCjScComments"
									    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true" />
		                        </div>
		                        <div class="col-md-12">
		                            <label class="text-center fw-bold d-block">General Comments:</label>
		                            <form:textarea class="form-control form-control-sm" id="judgLienComments" path="comments"
									    cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" readonly="true" />
		                        </div>
	                        </c:if>
	                        <c:if test="${order.orderJudgLiens[0].verified != true}">
	                        	<div class="row mb-2">
			                    	<div class="col-md-4">
									    Comments Help:
									    <select id="absCommentSel" class="form-select form-select-sm">
									        <option value="">Select</option>
									        <c:forEach items="${commentsMap['ABSTRACT']}" var="comm">
									            <option value="${comm.content}">
									                ${fn:escapeXml(comm.content)}
									            </option>
									        </c:forEach>
									    </select>
									</div>
			                        <div class="col-md-8">
			                            <label class="text-center fw-bold d-block">LIEN AGAINST BLOCK & LOT:</label>
			                            <form:textarea class="form-control form-control-sm" id="blockLot" path="blockLot" />
			                        </div>
				                </div>
				                <div class="row mb-2">
			                    	<div class="col-md-4">
									    Comments Help:
									    <select id="piCjCommentSel" class="form-select form-select-sm">
									        <option value="">Select</option>
									        <c:forEach items="${commentsMap['PI_CJ_SC']}" var="comm">
									            <option value="${comm.content}">
									                ${fn:escapeXml(comm.content)}
									            </option>
									        </c:forEach>
									    </select>
									</div>
			                        <div class="col-md-8">
			                            <label class="text-center fw-bold d-block">PI/CJ/SC Comments:</label>
			                            <form:textarea class="form-control form-control-sm" id="piCjScComments" path="piCjScComments" />
			                        </div>
				                </div>
		                        <div class="row mb-2">
			                    	<div class="col-md-4">
									    Comments Help:
									    <select id="genCommentSel" class="form-select form-select-sm">
									        <option value="">Select</option>
									        <c:forEach items="${commentsMap['GENERAL']}" var="comm">
									            <option value="${comm.content}">
									                ${fn:escapeXml(comm.content)}
									            </option>
									        </c:forEach>
									    </select>
									</div>
			                        <div class="col-md-8">
			                            <label class="text-center fw-bold d-block">General Comments:</label>
			                            <form:textarea class="form-control form-control-sm" id="judgLienComments" path="comments" />
			                        </div>
				                </div>
		                        
		                        <div class="d-flex align-items-end mt-1">
							        <div class="ms-auto">
							            <button class="btn btn-xs btn-success">Save Comments</button>
							        </div>
							   </div>
	                        </c:if>
                        </form:form>
			        </div>
			    </c:if>
			    
			    <!--  Modal to to add/edit Judg -->
			    <div class="modal fade" id="judgModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog modal-dialog-scrollable modal-xl">
				      <form:form  action="/order-management/orders/abstract/${orderId}/updateOrderJudgment" method="post" modelAttribute="judg">
				        <div class="modal-content">
				            <div class="modal-header">
				                <h5 class="modal-title">JUDGMENTS, LIENS, LIS PENDENS Etc</h5>
				                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				            </div>
				            <div class="modal-body">
				            	<div class="border border-dark p-2">
				                    <div class="row mb-2">
				                        <div class="col-md-6">
				                            <label>Names Run:</label>
				                            <form:textarea class="form-control form-control-sm" id="namesRun" path="namesRun" required="true" />
				                            <form:hidden id="judgId" path="id" />
				                        </div>
				                        <div class="col-md-6">
				                            <label>Name Comments:</label> 
				                            <form:textarea class="form-control form-control-sm" id="namesComm" path="namesComments" />
				                        </div>
				                    </div>
				                    <div class="row mb-2">
				                        <div class="col-md-6">
				                            <label>Bankruptcy:</label> 
				                            <form:select class="form-select form-select-sm" id="bankruptcy" path="bankruptcy">
				                                <option value="" selected>Select</option>
				                                <option value="SSN Not Available">SSN Not Available</option>
				                            </form:select>
				                        </div>
				                        <div class="col-md-6">
				                            <label>Bankruptcy Result:</label>
				                            <form:textarea class="form-control form-control-sm" id="bankruptcyRes" path="bankruptcyRes" />
				                        </div>
				                    </div>
				                    <div class="row mb-2">
				                        <div class="col-md-2 mt-2">
				                            <form:checkbox class="form-check-input" id="estateFound" path="estateFound" />
				                            <label>Estate Found</label> 
				                        </div>
				                        <div class="col-md-10 mt-6">
				                            <label>Estate Result:</label>
				                            <form:textarea class="form-control form-control-sm" id="estateRes" path="estateRes" />
				                        </div>
				                        <%-- <div class="col-md-6">
				                            <label>Estate Comments:</label> 
				                            <form:textarea class="form-control form-control-sm" id="estateComments" path="estateComments" />
				                        </div> --%>
				                    </div>
			                    </div>
			                    <div class="border border-dark p-2 mt-2" id="judgCaseDiv">
			                    	<div class="row mb-2 mt-1">
				                        <div class="col-md-1">
				                            <label>JUDG</label>
				                            <form:input type="text" class="form-control form-control-sm" id="jud" path="jud" />
				                        </div>
				                        <div class="col-md-1">
				                            <label>FTL</label>
				                            <form:input class="form-control form-control-sm" id="ftl" path="ftl" />
				                        </div>
				                        <div class="col-md-1">
				                            <label>STL</label>
				                            <form:input class="form-control form-control-sm" id="stl" path="stl" />
				                        </div>
				                        <div class="col-md-1">
				                            <label>LIENS</label>
				                            <form:input class="form-control form-control-sm" id="liens" path="liens" />
				                        </div>
				                        <div class="col-md-1">
				                            <label>LIS</label>
				                            <form:input class="form-control form-control-sm" id="lis" path="lis" />
				                        </div>
				                        <div class="col-md-1">
				                            <label>UCC</label>
				                            <form:input class="form-control form-control-sm" id="ucc" path="ucc" />
				                        </div>
				                        <div class="col-md-1">
				                            <label>OTHER</label>
				                            <form:input class="form-control form-control-sm" id="other" path="other" />
				                        </div>
				                        <!-- <div class="col-md-2 mt-3">
				                        	<button type="button" id="addCaseRow" class="btn btn-primary btn-xs mt-2">Add Details</button>
				                        </div> -->
				                    </div>
				                    <div class="row mb-2 mt-1">
					                    <div class="col-3 mt-4">
											<form:checkbox class="form-check-input" path="deleted"/>
											<label class="text-danger"> Delete</label>
										</div>
									</div>
				                    <!-- <div class="case-row-section mb-1 border border-dark p-2">
				                        Dynamic content will be added here 
				                    </div> -->
			                    </div>
			                    <%-- <div class="border border-dark p-2 mt-2">
				                    <div class="row mb-1">
				                        <div class="col-md-6">
				                            <label>LIEN AGAINST BLOCK & LOT</label>
				                            <form:input type="text" class="form-control form-control-sm" id="blockLot" path="blockLot" />
				                        </div>
				                        <div class="col-md-6">
				                            PI/CJ/SC Comments:
				                            <form:textarea class="form-select form-select-sm" id="piCjScComments" path="piCjScComments" />
				                        </div>
				                    </div>
			                    </div> --%>
				            </div>
				            <div class="modal-footer">
				                <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
				                <button class="btn btn-xs btn-primary judg-liens-submit">Save</button>
				            </div>
				        </div>
				        </form:form>
				    </div>
				</div>  <!-- end of modal -->
				
				<!-- Case details modal -->
				<div class="modal fade" id="judgCaseDtlsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog modal-dialog-scrollable modal-xl">
				        <form:form action="/order-management/orders/abstract/${order.id}/updateOrderJudgmentCaseDtls" method="post" modelAttribute="judgCaseDtls">
				            <div class="modal-content">
				                <div class="modal-header">
				                    <h5 class="modal-title">Add Case Details</h5>
				                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				                    <form:hidden id="judgmentId" path="judgLien.id" />
									<form:hidden id="judgCaseDtlsId" path="id" />
				                </div>
				                <div class="modal-body">
				                    <div class="row mb-2">
										<div class="col-md-4">
											<label for="amount">Case Type<span class="text-danger">*</span>:</label>
											<form:select class="form-select form-select-sm" id="caseType" path="caseType" required="true">
												<option value="" selected>Select</option>
												<option value="JUDGMENT">JUDGMENT</option>
												<option value="FORECLOSURE CASE">FORECLOSURE CASE</option>
												<option value="LIEN">LIEN</option>
												<option value="FEDERAL TAX LIEN">FEDERAL TAX LIEN</option>
												<option value="STATE TAX LIEN">STATE TAX LIEN</option>
												<option value="STATEMENT OF LIEN">STATEMENT OF LIEN</option>
												<option value="LIS PENDENS">LIS PENDENS</option>
												<option value="UNIFORM COMMERCIAL CODE(UCC)">UNIFORM COMMERCIAL CODE(UCC)</option>
												<option value="OTHERS">OTHERS</option>
											</form:select> 
										</div>
				                        <div class="col-md-2">
				                            <label for="docketNumber">Docket #<span class="text-danger">*</span>:</label>
				                            <form:input type="text" class="form-control" id="caseNo" path="caseNo" required="true" />
				                        </div>
										<div class="col-md-2">
				                            <label for="recordedDate">Recorded:</label>
				                            <form:input type="date" class="form-control" id="caseRecordedDt" path="recordedDt" />
				                        </div>
				                        <div class="col-md-2">
				                            <label for="bookPage">Book/Page bk:</label>
				                            <form:input type="text" class="form-control" id="caseBkNo" path="caseBkNo" />
				                        </div>
				                         <div class="col-md-2">
				                         	<label>Pg:</label>
											<form:input type="text" class="form-control" id="casePgNo" path="casePgNo"  />
				                         </div>
				                    </div>
				                    <div class="row mb-2">
				                    	<div class="col-md-6">
				                    	</div>
										<div class="col-md-2">
				                            <label for="amount">Amount:</label>
				                            <form:input type="text" class="form-control" id="caseAmt" path="caseAmt" />
				                        </div>
				                        <div class="col-md-2">
											Doc Type<span class="text-danger">*</span>:
											<form:select class="form-select form-select-sm" path="caseDocType" id="caseDocType" required="true">
												<form:option value="Inst ID">Inst ID</form:option>
												<form:option value="Doc ID">Doc ID</form:option>
												<form:option value="CRFN">CRFN</form:option>
												<form:option value="CRN">CRN</form:option>
												<form:option value="File No">File No</form:option>
												<form:option value="Foil No">Foil No</form:option>
												<form:option value="Others">Others</form:option>
											</form:select>
										</div>
										<div class="col-md-2 mt-3">
											<form:input class="form-control form-control-sm" id="caseDocId" path="docId" />
										</div>
				                    </div>
				                    <div class="row mb-2">
				                        <div class="col-md-6">
				                            <label for="plaintiff">Plaintiff:</label>
				                            <form:input type="text" class="form-control" id="plaintiff" path="plaintiff" />
				                        </div>
				                        <div class="col-md-6">
				                            <label for="dependent">Defendant:</label>
				                            <form:input type="text" class="form-control" id="dependent" path="dependent" />
				                        </div>
				                    </div>
				                    <div class="row mb-2">
				                    	<div class="col-md-4">
										    Comments Help:
										    <select id="judgCommentSel" class="form-select form-select-sm">
										        <option value="">Select</option>
										        <c:forEach items="${commentsMap['JUDGMENT_LIEN']}" var="comm">
										            <option value="${comm.content}">
										                ${fn:escapeXml(comm.content)}
										            </option>
										        </c:forEach>
										    </select>
										</div>
				                        <div class="col-md-8">
				                            <label for="comments">Comments:</label>
				                            <form:textarea class="form-control" id="caseComments" path="comments" rows="4" />
				                        </div>
				                    </div>
				                    <div class="row mb-2 mt-1">
					                    <div class="col-3 mt-4">
											<form:checkbox class="form-check-input" path="deleted"/>
											<label class="text-danger"> Delete</label>
										</div>
									</div>
				                </div>
				                <div class="modal-footer">
				                    <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
				                    <button type="submit" class="btn btn-xs btn-primary">Save</button>
				                </div>
				            </div>
				        </form:form>
				    </div>
				</div> <!-- end of judgment case details modal -->
            </div>
            
            
            <!-- CRs/Additional Data Tab -->
            <div class="tab-pane fade border border-dark p-2" id="cr-additional-data" role="tabpanel">
            
            	<!-- Verify Confirmation Modal -->
				<div class="modal fade" id="verfCRsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyCrs" method="post" modelAttribute="crs">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					         	<div class="col-md-4 mb-3">
									<form:checkbox id="verifyCRId" class="form-check-input" path="verified"/>
									<label> Verify</label>
								</div>
				       			<strong>Are you sure you want to verify/Non-verify the CR!</strong> 
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Save</button>
					      </div>
					    </div>
				      </form:form>
				  </div>
				</div>
            
               	<div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1">
               		<span><strong>(CC&R's, Easements, ROW, etc)</strong></span>
               		<c:if test="${order.orderCRs.size() > 0}">
				        <span><c:if test="${order.orderCRs[0].verified}">(Verified by: ${order.orderCRs[0].verifiedBy}) </c:if></span>
				        <span><c:if test="${order.orderCRs[0].modifiedBy != null}">Last Saved: ${order.orderCRs[0].modifiedBy} |
				        					 <b><fmt:formatDate value="${order.orderCRs[0].modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/></b></c:if></span>
			        </c:if>
			        <div>
			           <button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
			           <c:if test="${order.orderCRs.size() > 0}">
			           		<button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#verfCRsModal"
			           								data-verified="${order.orderCRs[0].verified}">Verify</button>
			           </c:if>
			           <button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#crEasementModal">Add</button>
			        </div>
			    </div>
			    <c:if test="${order.orderCRs.size() > 0}">
	                <table class="table table-bordered table-sm mt-2">
	                	<c:forEach var="cr" items="${order.orderCRs}" varStatus="status">
		                    <tr>
		                        <td>${status.index + 1}</td>
		                        <td style="width: 90%; white-space: normal; word-wrap: break-word; word-break: break-word;"><strong>${cr.crRow}</strong></td>
		                        <td style="width: 20%;">${cr.createdBy}</td>
		                        <td><button type="button" id="editCr" class="btn btn-xs btn-outline-success" title="Edit" data-bs-toggle="modal"
				        						data-bs-target="#crEasementModal" 
			                                    data-crrowdata="${cr.crRow}"
			                                    data-id="${cr.id}" 
			                                    data-verified="${cr.verified}" >
			                                    <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
			                            </button>
			                    </td>
		                    </tr>
	                    </c:forEach>
	                </table>
                </c:if>
                
                <!-- Additional Information Section -->
			    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark mt-2 p-1">
			        <strong>Additional Information</strong>
			         
			        <span>   
			       		 <c:if test="${addlInfo.verified}"> (Verified by: ${addlInfo.verifiedBy}) </c:if>
			        </span>
			        
			        <span><c:if test="${addlInfo.modifiedBy != null}">Last Saved: ${addlInfo.modifiedBy} |
			        			 <b><fmt:formatDate value="${addlInfo.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </b></c:if>
			        </span>
			        <div>
			        	<c:if test="${addlInfo != null}">
			        		<button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#verfCRsAddlModal"
			        								data-verified="${order.orderAddlInfo.verified}">Verify</button>
			        	</c:if>
			        	<!-- <button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button> -->
			        	<c:if test="${addlInfo == null or !addlInfo.verified}"> 
			        		<button type="button" class="btn btn-xs btn-success ms-2" data-bs-toggle="modal" data-bs-target="#addlInfoModal">Add/Update</button>
						</c:if>
			        </div>
			        
			        <!-- Verify Confirmation Modal -->
					<div class="modal fade" id="verfCRsAddlModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
					  <div class="modal-dialog">
					     <form:form action="/order-management/orders/abstract/${order.id}/verifyAddlData" method="post" modelAttribute="addlInfo">
						    <div class="modal-content">
						      <div class="modal-header">
						        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
						        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						      </div>
						      <div class="modal-body">
					         	<div class="col-md-4 mb-3">
									<form:checkbox id="verifyCRAddlId" class="form-check-input" path="verified"/>
									<label> Verify</label>
								</div>
				       			<strong>Are you sure you want to verify/Non-verify the Additional Information!</strong> 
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
                <c:if test="${addlInfo.addlInfo != null}">
	                <div class="bg-primary bg-opacity-10 border border-dark p-1">
					    <div class="col-md-12">
					        <textarea style="height: 100px; width: 100%; white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;" class="form-control" readonly>${addlInfo.addlInfo}</textarea>
					    </div>
					</div>
                </c:if>
                
                <!-- Add/Edit CR -->
                <div class="modal modal-xl fade" id="crEasementModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog">
				    	<form:form  action="/order-management/orders/abstract/${order.id}/updateOrderCRs" method="post" modelAttribute="crs">
					        <div class="modal-content">
					            <div class="modal-header">
					                <h5 class="modal-title">CC&R's, Easements, ROW, etc</h5>
					                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
					            </div>
					            <div class="modal-body">
					                <div class="row mb-2">
					                    <div class="col-md-10">
					                        Easement Row:
					                        <form:textarea style="height: 100px;" class="form-control form-control-sm" id="crR" path="crRow" required="true"/>
					                        <form:hidden id="crId" path="id"/>
					                    </div>
						                <div class="col-2 mt-4">
											<form:checkbox class="form-check-input" path="deleted"/>
											<label class="text-danger"> Delete</label>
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
				</div>
				
				 <!-- Add/Edit Additional Information -->
                <div class="modal modal-xl fade" id="addlInfoModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog">
				        <form:form action="/order-management/orders/abstract/${order.id}/updateOrderAddlData" method="post" modelAttribute="order">
				            <div class="modal-content">
				                <div class="modal-header">
				                    <h5 class="modal-title">Additional Information</h5>
				                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				                </div>
				                <div class="modal-body">
				                    <div class="row mb-2">
				                    	<div class="col-md-4">
										    Comments Help:
										    <select id="addlCommentSel" class="form-select form-select-sm">
										        <option value="">Select</option>
										        <c:forEach items="${commentsMap['CRS_ADDITIONAL']}" var="comm">
										            <option value="${comm.content}">
										                ${fn:escapeXml(comm.content)}
										            </option>
										        </c:forEach>
										    </select>
										</div>
				                        <div class="col-md-8">
				                            <label for="addlIn">Comments:</label>
				                            <form:textarea style="height: 200px;" class="form-control" id="addlCommentsText" path="orderAddlInfo.addlInfo" required="true" />
				                            <form:hidden id="addlId" path="orderAddlInfo.id" />
				                        </div>
				                    </div>
				                </div>
				                <div class="modal-footer">
				                    <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
				                    <button type="submit" class="btn btn-xs btn-primary">Save</button>
				                </div>
				            </div>
				        </form:form>
				    </div>
				</div>

            </div>
            
            <!-- Taxes Tab -->
            <div class="tab-pane fade border border-dark p-2" id="taxes" role="tabpanel">
            	<!-- Verify Confirmation Modal -->
				<div class="modal fade" id="verfTaxModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyTaxAssessment" method="post" modelAttribute="taxAssesment">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					      		<div class="col-md-4 mb-3">
									<form:checkbox id="verifyTaxId" class="form-check-input" path="verified"/>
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
            	
            	<c:if test="${not empty order.orderPropertyInfo}">
	                <div class="card-header bg-secondary bg-secondary bg-opacity-50 d-flex justify-content-center align-items-center border border-dark p-1">
					    <strong>Property Information</strong>
					</div>
				
				    <div class="bg-light p-2">
				        <span>Our Ref No: <b>${order.orderRefNo}</b></span>
				        <span class="ms-4">Search Date: <b><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy" /></b></span>
				        <span class="ms-4">Land Records Certified/Good Through Date: 
				        	<b id="goodThroughDate"><fmt:formatDate value="${order.orderPropertyInfo.certifiedDt}" pattern="MM/dd/yyyy"/></b>
				        </span>
				    </div>
				
				    <table class="table table-sm table-responsive table-bordered mt-1">
				        <tbody>
				            <tr>
				                <td colspan="4">Owner Name Searched: <strong>${order.borrowerName}</strong></td>
				            </tr>
				            <tr>
				            	<td colspan="4">Buyer Name Searched: <strong>${order.buyerName}</strong></td>
				            </tr>
				            <tr>
				                <td colspan="4">Address Searched: <strong>${order.address}</strong></td>
				            </tr>
				            <tr>
				                <td>State: <strong>${order.stateName}</strong></td>
				                <td>County: <strong>${order.countyName}</strong></td>
				                <td>Property Type: <strong>${order.propertyType}</strong></td>
				                <td>Units: <strong>${order.orderPropertyInfo.unitNo}</strong></td>
				            </tr>
				            <tr>
				                <td>Section: <strong>${order.orderPropertyInfo.section}</strong></td>
				                <td>Block: <strong>${order.orderPropertyInfo.block}</strong></td>
				                <td>Lot: <strong>${order.orderPropertyInfo.lot}</strong></td>
				                <td>Other Units: <strong>${order.orderPropertyInfo.otherUnits}</strong></td>
				            </tr>
				            <tr>
				                <td>Parcel ID: <strong>${order.parcelId}</strong></td>
				                <td>Municipality: <strong>${order.orderPropertyInfo.municipality}</strong></td>
				                <td>Plat: <strong>${order.orderPropertyInfo.plat}</strong></td>
				                <td>Acres: <strong>${order.orderPropertyInfo.acres}</strong></td>
				            </tr>
				            <tr>
				                <td>PrimaryRes: <strong>${order.orderPropertyInfo.primaryRes ? 'Yes' : 'No'} </strong></td>
				                <td colspan="3">Sub Division: <strong>${order.orderPropertyInfo.subDiv}</strong></td>
				            </tr>
				            <tr>
				                <td colspan="4">PU/HOA/PUD Information: <strong>${order.orderPropertyInfo.puHoa}</strong> </td>
				            </tr>
				        </tbody>
				    </table>
			    </c:if>
			    
			    <div class="bg-secondary bg-opacity-25 d-flex align-items-center border border-dark">
				    <div class="flex-grow-1 text-center">
				        <strong>Taxes and Assessment</strong>
				    </div>
				    <div class="d-flex justify-content-end">
				        <button type="button" class="btn btn-xs btn-success m-1" data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
				        <c:if test="${order.orderTaxAssesments.size() > 0}">
				            <button type="button" class="btn btn-xs btn-success m-1" data-bs-toggle="modal" data-bs-target="#verfTaxModal"
				                data-verified="${order.orderTaxAssesments[0].verified}">Verify</button>
				        </c:if>
				        <button type="button" class="btn btn-xs btn-success m-1" data-bs-toggle="modal" data-bs-target="#taxAssesmentModal">Add</button>
				    </div>
				</div>
			    <c:if test="${order.orderTaxAssesments.size() > 0}">
				  <c:forEach var="tax" items="${order.orderTaxAssesments}" varStatus="status">
				    <div class="card">
					    <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark mt-1 p-1">
					    	<div>
					    		<strong>Assessment Information</strong>
					    	</div>
					        <span>
					            <strong><c:if test="${tax.verified}">(Verified by: ${tax.verifiedBy})</c:if></strong>
					        </span>
					        <span>Last Saved: ${tax.modifiedBy} | <b><fmt:formatDate value="${tax.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </b></span>
					        <button type="button" id="editTaxAssessment" class="btn edit-del-btn-xs btn-success float-end" data-bs-toggle="modal"
		                           data-bs-target="#taxAssesmentModal"
						           data-id="${tax.id}"
						           data-parcelid="${tax.parcelId}"
						           data-taxesfound="${tax.taxesFound}"
						           data-assessyear="${tax.assessYear}"
						           data-land="${tax.land}" 
						           data-building="${tax.building}"
						           data-value="${tax.assessVal}" 
						           data-exemption="${tax.exemption}" 
						           data-amount="${tax.amount}" 
						           data-wschg="${tax.waterSewerChg}" 
						           data-sschg="${tax.stroamSewerChg}"
						           data-taxadded="${tax.addlTaxAdded}" 
						           data-comments="${tax.comments}"
						           data-taxauthority="${tax.taxAuthority}"
						           data-payaccno="${tax.payAccNo}"
						           data-payphoneno="${tax.payPhoneNo}"
						           data-payzipcode="${tax.payZipCode}"
						           data-payableto="${tax.payableTo}"
						           data-payaddr="${tax.payAddr}"
						           data-firstq="${tax.firstQuarter}"
						           data-firstqstatus="${tax.firstQuarterStatus}"
						           data-firstqamt="${tax.firstQuarterAmt}"
						           data-firstqdt="${tax.firstQuarterDt}"
						           data-firstqduedt="${tax.firstQuarterDueDt}"
						           data-secondq="${tax.secondQuarter}"
						           data-secondqstatus="${tax.secondQuarterStatus}"
						           data-secondqamt="${tax.secondQuarterAmt}"
						           data-secondqdt="${tax.secondQuarterDt}"
						           data-secondqduedt="${tax.secondQuarterDueDt}"
						           data-thirdq="${tax.thirdQuarter}"
						           data-thirdqstatus="${tax.thirdQuarterStatus}"
						           data-thirdqamt="${tax.thirdQuarterAmt}"
						           data-thirdqdt="${tax.thirdQuarterDt}"
						           data-thirdqduedt="${tax.thirdQuarterDueDt}"
						           data-fourthq="${tax.fourthQuarter}"
						           data-fourthqstatus="${tax.fourthQuarterStatus}"
						           data-fourthqamt="${tax.fourthQuarterAmt}"
						           data-fourthqdt="${tax.fourthQuarterDt}"
						           data-fourthqduedt="${tax.fourthQuarterDueDt}"
						           data-delinquent="${tax.delinquent}"
						           data-delinquencydt="${tax.delinquencyDt}"
						           data-basetax="${tax.baseTax}"
						           data-intrest="${tax.intrest}"
						           data-verified="${tax.verified}">
		                           <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
	                       </button>
					    </div>
					    <div class="card-body">
					    	<div class="border border-dark p-1">
							  <table class="table table-bordered table-sm mb-1">
							    <thead>
							      <tr>
							        <td colspan="4">Parcel ID:<strong>${order.parcelId}</strong></td>
							      </tr>
							      <tr class="text-center">
							        <th colspan="4">Assessment Information</th>
							      </tr>
							    </thead>
							    <tbody>
							      <tr>
							        <td>Assessment Year:<strong>${tax.assessYear}</strong></td>
							        <td>Land:<strong>$${tax.land}</strong></td>
							        <td>Building:<strong>$${tax.building}</strong></td>
							        <td>Assessed Value:<strong>$${tax.assessVal}</strong></td>
							      </tr>
							    </tbody>
							  </table>
							
							  <!-- Jurisdiction -->
							  <table class="table table-bordered table-sm mb-1">
							    <thead class="text-center">
							      <tr>
							        <th colspan="2">Jurisdiction - Borough</th>
							      </tr>
							    </thead>
							    <tbody>
							      <tr>
							        <td>Tax Authority:<strong>${tax.taxAuthority}</strong></td>
							        <td>Account No:<strong>${tax.payAccNo}</strong></td>
							      </tr>
							      <tr>
							      	<td>Phone No:<strong>${tax.payPhoneNo}</strong></td>
							        <td>Zip Code:<strong>${tax.payZipCode}</strong></td>
							      </tr>
							      <tr>
							        <td colspan="2">Payment Address:<strong>${tax.payAddr}</strong></td>
							      </tr>
							      <tr>
							      	<td colspan="2">Payable To:<strong>${tax.payableTo}</strong></td>
							      </tr>
							    </tbody>
							  </table>
							
							  <!-- Borough Payment Info -->
							  <table class="table table-bordered table-sm mb-1 align-middle text-center">
							    <thead class="text-center">
							      <tr>
							        <th colspan="6">Borough</th>
							      </tr>
							    </thead>
							    <tbody>
							      <tr>
							        <td class="text-start">Tax Year:<strong> ${tax.assessYear}</strong></td>
							        <td></td>
							        <td><strong>${tax.firstQuarter}</strong></td>
							        <td><strong>${tax.secondQuarter}</strong></td>
							        <td><strong>${tax.thirdQuarter}</strong></td>
							        <td><strong>${tax.fourthQuarter}</strong></td>
							      </tr>
							      <tr>
							        <td class="text-start">Base Tax:<strong>$${tax.baseTax}</strong></td>
							        <td><strong>Status</strong></td>
							        <td>${tax.firstQuarterStatus}</td>
							        <td>${tax.secondQuarterStatus}</td>
							        <td>${tax.thirdQuarterStatus}</td>
							        <td>${tax.fourthQuarterStatus}</td>
							      </tr>
							      <tr>
							        <td class="text-start">Interest:<strong>$${tax.intrest}</strong></td>
							        <td><strong>Amount</strong></td>
							        <td>$${tax.firstQuarterAmt}</td>
							        <td>$${tax.secondQuarterAmt}</td>
							        <td>$${tax.thirdQuarterAmt}</td>
							        <td>$${tax.fourthQuarterAmt}</td>
							      </tr>
							      <tr>
							        <td></td>
							        <td><strong>Date</strong></td>
							        <td><fmt:formatDate value="${tax.firstQuarterDt}" pattern="MM/dd/yyyy"/></td>
							        <td><fmt:formatDate value="${tax.secondQuarterDt}" pattern="MM/dd/yyyy"/></td>
							        <td><fmt:formatDate value="${tax.thirdQuarterDt}" pattern="MM/dd/yyyy"/></td>
							        <td><fmt:formatDate value="${tax.fourthQuarterDt}" pattern="MM/dd/yyyy"/></td>
							      </tr>
							      <tr>
							        <td></td>
							        <td><strong>Actual Due Date</strong></td>
							        <td><fmt:formatDate value="${tax.firstQuarterDueDt}" pattern="MM/dd/yyyy"/></td>
							        <td><fmt:formatDate value="${tax.secondQuarterDueDt}" pattern="MM/dd/yyyy"/></td>
							        <td><fmt:formatDate value="${tax.thirdQuarterDueDt}" pattern="MM/dd/yyyy"/></td>
							        <td><fmt:formatDate value="${tax.fourthQuarterDueDt}" pattern="MM/dd/yyyy"/></td>
							      </tr>
							    </tbody>
							  </table>
							
							  <!-- Additional Info -->
							  <table class="table table-bordered table-sm mb-0">
							    <tbody>
							      <tr>
							        <td>Delinquent:<strong>${tax.delinquent}</strong> </td>
							        <td>Delinquency Good Through Date:
							        	<strong><fmt:formatDate value="${tax.delinquencyDt}" pattern="MM/dd/yyyy"/> </strong>
							        </td>
							      </tr>
							      <tr>
							        <td colspan="2">Water/Sewer Charges:<strong>${tax.waterSewerChg}</strong></td>
							      </tr>
							      <tr>
							        <td colspan="2">Storm Water Charges:<strong>${tax.stroamSewerChg}</strong></td>
							      </tr>
							      <tr>
							        <td colspan="2">Comments:<strong>${tax.comments}</strong></td>
							      </tr>
							      <tr>
							        <td colspan="2">Additional Tax Info Attached:<strong>${tax.addlTaxAdded==true ? 'Yes' : 'No'}</strong></td>
							      </tr>
							    </tbody>
							  </table>
					    </div>
						    <%-- <div class="border border-dark p-1">
						    	<div class="d-flex justify-content-between align-items-center">
				                    <span>Parcel ID#: <strong>${tax.parcelId}</strong></span>
			                	</div>
			                	<div class="row">
			                		<div class="col-md-2">
			                			Assessment year: <strong>${tax.assessYear}</strong>
			                		</div>
			                		<div class="col-md-2">
			                			Land: <strong>$${tax.land}</strong>
			                		</div>
			                		<div class="col-md-2">
			                			Building: <strong>$${tax.building}</strong>
			                		</div>
			                		<div class="col-md-2">
			                			Assessed Value: <strong>$${tax.assessVal}</strong>
			                		</div>
			                		<div class="col-md-2">
			                			Exemption Applied: <strong>${tax.exemption}</strong>
			                		</div>
			                		<div class="col-md-2">
			                			Exemption Amount: <strong>$${tax.amount}</strong>
			                		</div>
			                	</div>
						    </div>
			                <div class="border border-dark p-1 mt-1">
			                	<div class="row">
			                		<div class="col-md-6">
			                			Water Sewer Charges: <strong>$${tax.waterSewerChg}</strong>
			                		</div>
			                		<div class="col-md-6">
			                			Stroam Sewer Charges: <strong>$${tax.stroamSewerChg}</strong>
			                		</div>
			                	</div>
			                	<div>
			                		Comments: <strong>${tax.comments}</strong>
			                	</div>
			                    <div class="my-2">Additional Tax Attached Info (Yes/No):
			                    	<strong>
					                    <c:choose>
										    <c:when test="${tax.addlTaxAdded}"> Yes </c:when>
										    <c:otherwise> No </c:otherwise>
										</c:choose>
									</strong>
								</div>
			                </div> --%>
		                </div>
                	</div>
                  </c:forEach>
                </c:if>
                
                <!--  Modal to add/edit Tax/Assessments -->
			    <div class="modal modal-dialog-scrollable modal-xl fade" id="taxAssesmentModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				    <div class="modal-dialog">
				      <form:form  action="/order-management/orders/abstract/${order.id}/updateOrderTaxAssessment" method="post" modelAttribute="taxAssesment">
				        <div class="modal-content">
				            <div class="modal-header">
				                <h5 class="modal-title">Taxes and Assessment Information</h5>
				                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
				            </div>
				            <div class="modal-body">
			                    <div class="row mb-2">
			                        <div class="col-md-6">
			                            <label>Parcel ID#:</label>
			                            <form:input class="form-control form-control-sm" id="taxParcelId" path="parcelId"/>
			                            <form:hidden id="taxId" path="id" />
			                        </div>
			                        <div class="col-md-6 mt-4">
			                            <form:checkbox class="form-check-input" id="taxesFound" path="taxesFound"/>
			                            <label>Taxes Found</label>
			                        </div>
			                    </div>
			                    
			                    <div class="border border-dark p-2 mb-1">
								    <p> <strong> Assessment Information </strong> </p>
				                    <div class="row mb-2">
				                        <div class="col-md-2">
				                            <label>Year:</label>
				                            <form:select class="form-select form-select-sm" path="assessYear">
											    <option value="2024">2024</option>
											    <c:forEach var="y" begin="2000" end="2100">
											        <option value="${y}">${y}</option>
											    </c:forEach>
											</form:select>
				                        </div>
				                        <div class="col-md-2">
				                            <label>Land:</label>
				                            <form:input type="number" class="form-control form-control-sm" id="taxLand" step="1" path="land" required="true" />
				                        </div>
										<div class="col-md-2">
				                            <label>Building:</label>
				                            <form:input type="number" class="form-control form-control-sm" id="taxBuilding" step="1" path="building" />
				                        </div>
										<div class="col-md-2">
				                            <label>Value:</label>
				                            <form:input type="number" class="form-control form-control-sm" id="taxValue" step="1" path="assessVal" />
				                        </div>
										<div class="col-md-2">
				                            <label>Exemptions:</label>
				                            <form:select class="form-select form-select-sm" id="taxExe" path="exemption">
				                                <option value="NO">No</option>
				                                <option value="YES">Yes</option>
				                            </form:select>
				                        </div>
										<div class="col-md-2">
				                            <label>Amount:</label>
				                            <form:input type="number" class="form-control form-control-sm" id="taxAmount" step="1" path="amount" />
				                        </div>
				                    </div>
				                </div>    
			                    
			                    <div class="border border-dark p-2 mb-1">
				                    <p> <strong> Jurisdiction Borough</strong> </p>
				                    <div class="row mb-2">
				                        <div class="col-md-2">
				                            <label>Tax Authority:</label>
				                            <form:input type="text" class="form-control form-control-sm" id="taxAuthority" path="taxAuthority"/>
				                        </div>
				                        <div class="col-md-2">
				                            <label>Account No:</label>
				                            <form:input type="text" class="form-control form-control-sm" id="payAccNo" path="payAccNo"/>
				                        </div>
										<div class="col-md-2">
				                            <label>Phone No:</label>
				                            <form:input class="form-control form-control-sm" id="payPhoneNo" path="payPhoneNo"/>
				                        </div>
										<div class="col-md-1">
				                            <label>Zip Code:</label>
				                            <form:input class="form-control form-control-sm" id="payZipCode" path="payZipCode"/>
				                        </div>
										<div class="col-md-3">
				                            <label>Payment Address:</label>
				                            <form:textarea class="form-control form-control-sm" id="payAddr" path="payAddr"/>
				                        </div>
										<div class="col-md-2">
				                            <label>Payable To:</label>
				                            <form:textarea class="form-control form-control-sm" id="payableTo" path="payableTo"/>
				                        </div>
				                    </div>
			                    </div>
			                    
			                    <div class="border border-dark p-2 mb-1">
				                    <div class="row text-center fw-bold mb-2">
				                    	<div class="col-md-2"></div>
								        <div class="col-md-2">
								        	<strong>
								        		<form:input class="form-control form-control-sm" id="firstQuarter" path="firstQuarter" placeholder="1st Quarter"/>
								        	</strong>
								        </div>
								        <div class="col-md-2">
								        	<strong>
								        		<form:input class="form-control form-control-sm" id="secondQuarter" path="secondQuarter" placeholder="2nd Quarter"/>
								        	</strong>
								        </div>
								        <div class="col-md-2">
								        	<strong>
								        		<form:input class="form-control form-control-sm" id="thirdQuarter" path="thirdQuarter" placeholder="3rd Quarter"/>
								        	</strong>
								        </div>
								        <div class="col-md-2">
								        	<strong>
								        		<form:input class="form-control form-control-sm" id="fourthQuarter" path="fourthQuarter" placeholder="4th Quarter"/>
								        	</strong>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-2">Status</div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="firstQuarterStatus" path="firstQuarterStatus"/>
								        </div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="secondQuarterStatus" path="secondQuarterStatus"/>
								        </div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="thirdQuarterStatus" path="thirdQuarterStatus"/>
								        </div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="fourthQuarterStatus" path="fourthQuarterStatus"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-2">Amount:</div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="firstQuarterAmt" path="firstQuarterAmt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="secondQuarterAmt" path="secondQuarterAmt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="thirdQuarterAmt" path="thirdQuarterAmt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input class="form-control form-control-sm" id="fourthQuarterAmt" path="fourthQuarterAmt"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-2">Date</div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="firstQuarterDt" path="firstQuarterDt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="secondQuarterDt" path="secondQuarterDt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="thirdQuarterDt" path="thirdQuarterDt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="fourthQuarterDt" path="fourthQuarterDt"/>
								        </div>
								    </div>
								    <div class="row mb-2">
								        <div class="col-md-2">Actual Due Date</div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="firstQuarterDueDt" path="firstQuarterDueDt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="secondQuarterDueDt" path="secondQuarterDueDt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="thirdQuarterDueDt" path="thirdQuarterDueDt"/>
								        </div>
								        <div class="col-md-2">
								            <form:input type="date" class="form-control form-control-sm" id="fourthQuarterDueDt" path="fourthQuarterDueDt"/>
								        </div>
								    </div>
			                    </div>
			                    <div class="border border-dark mt-1 p-1">
				                    <div class="row mb-1">
				                        <div class="col-md-2">
				                            <label>Base Tax:</label>
				                            <form:input class="form-control form-control-sm" id="baseTax" path="baseTax"/>
				                        </div>
				                        <div class="col-md-2">
				                            <label>Intrest:</label>
				                            <form:input class="form-control form-control-sm" id="intrest" path="intrest"/>
				                        </div>
										<div class="col-md-2">
				                            <label>Delinquent:</label>
				                            <form:input class="form-control form-control-sm" id="delinquent" path="delinquent"/>
				                        </div>
				                        <div class="col-md-3">
				                            <label>Delinquency Good Through Date:</label>
				                            <form:input type="date" class="form-control form-control-sm" id="delinquencyDt" path="delinquencyDt"/>
				                        </div>
				                    </div>
			                    </div>
			                    <div class="row mt-1">
			                        <div class="col-md-5">
			                            <label>Water Sewer Charges:</label>
			                            <form:textarea class="form-control form-control-sm" id="taxWsChg" path="waterSewerChg"/>
			                        </div>
			                        <div class="col-md-5">
			                            <label>Stroam Sewer Charges:</label>
			                            <form:textarea class="form-control form-control-sm" id="taxSsChg" path="stroamSewerChg"/>
			                        </div>
									<div class="col-md-2 mt-4">
			                            <form:checkbox class="form-check-input" id="taxTaxAdded" path="addlTaxAdded"/>
			                            <label>Additional Tax Info Added</label>
			                        </div>
			                    </div>
			                    <div class="row mt-1">
			                        <%-- <div class="col-md-10">
			                            Comments:
			                            <form:textarea class="form-select form-select-sm" id="taxComments" path="comments"/>
			                        </div>
			                      	<div class="col-2 mt-4">
										<form:checkbox class="form-check-input" path="deleted"/>
										<label class="text-danger"> Delete</label>
									</div> --%>
									
				                    <div class="col-md-4">
									    Comments Help:
									    <select id="taxCommentSel" class="form-select form-select-sm">
									        <option value="">Select</option>
									        <c:forEach items="${commentsMap['TAXES']}" var="comm">
									            <option value="${comm.content}">
									                ${fn:escapeXml(comm.content)}
									            </option>
									        </c:forEach>
									    </select>
									</div>
									<div class="col-6">
										Comments:<form:textarea id="taxCommentText" class="form-control form-control-sm" path="comments" />
									</div>
									<div class="col-2 mt-4">
										<form:checkbox class="form-check-input" path="deleted"/>
										<label class="text-danger"> Delete</label>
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
            </div> <!--  end of taxes tab -->
            
            <!-- Property Insight Tab -->
			<div class="border border-dark p-3 tab-pane fade" id="prop-insight" role="tabpanel" aria-labelledby="prop-insight-tab">
		        <div class="card mt-2">
		            <div class="card-header bg-secondary bg-opacity-25 d-flex justify-content-between align-items-center border border-dark p-1">
		                 <strong>Property Insight</strong>
		                <c:if test="${order.propertyInsight.size()> 0}">
			                <c:if test="${order.propertyInsight[0].verified}">
					            <span>(Verified by: <b>${order.propertyInsight[0].verifiedBy}</b>)</span>
							</c:if>
							<span>Last Saved By: <b>${order.propertyInsight[0].modifiedBy}</b></span>
						</c:if>
		                <div>
			                <c:if test="${order.propertyInsight.size()> 0}">
			                	<button type="button" class="btn btn-xs btn-success" data-bs-toggle="modal" data-bs-target="#verfPiModal"
			                	   data-verified="${order.propertyInsight[0].verified}" id="verifyPiSheet">Verify</button>
			                </c:if>
			                <%-- <button type="button" class="btn btn-xs btn-success" id="addRunSheet" data-bs-toggle="modal" data-bs-target="#editRunSheetModal"
			                	   data-size="${order.propertyInsight.size()}">Add</button> --%>
		                </div> 
		            </div>
		            <c:if test="${not empty order.propertyInsight.isEmpty()}">
		            	 <div class="card-body">
			                <table class="table table-striped table-bordered">
			                    <thead class="thead-dark">
			                        <tr>
			                            <th>Sl.No</th>
			                            <th>LAST NAME/ENTITY NAME</th>
			                            <th>FIRST NAME</th>
			                            <th>Action</th>
			                        </tr>
			                    </thead>
			                    <tbody>
			                        <c:forEach var="pi" items="${order.propertyInsight}" varStatus="status">
			                            <tr>
			                                <td>${status.index + 1}</td>
			                                <td>${pi.lastName}</td>
			                                <td>${pi.firstName}</td>
			                                <td>
												<button type="button" class="btn btn-xs btn-outline-success" title="Edit User" 
													data-bs-toggle="modal" data-bs-target="#updatePiModal"
													data-firstname="${pi.firstName}"
													data-lastname="${pi.lastName}"
													data-comments="${pi.comments}"
													data-id="${pi.id}">
													<img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
												</button>
												<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User" 
													data-bs-toggle="modal" data-bs-target="#piDelConfModal"
													data-id="${pi.id}">
													<img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
												</button>
											</td>
			                            </tr>
			                        </c:forEach>
			                    </tbody>
			                </table>
			            </div>
		            </c:if>
		            
		            <form:form action="/order-management/orders/abstract/${order.id}/updateOrderPropInsightComments" method="post" modelAttribute="propertyInsight">
		            	 <div class="row p-1">
			            	 <div class="col-md-10">
		                        <label class="text-center fw-bold d-block">Comments:</label>
		                        <form:textarea class="form-control form-control-sm" id="piComments" path="comments"
					    		cssStyle="white-space: pre-wrap; background-color: transparent; border: 1px solid #ccc;"  />
		                    </div>
		                    <div class="col-md-2 mt-4">
		                        <button class="btn btn-xs btn-primary" id="piUpdateComments">Save</button>
		                    </div>
	                    </div>
                    </form:form>
				</div>
				
				<!-- Property Insight Modal - for editing -->
		        <div class="modal modal-xl fade" id="updatePiModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		            <div class="modal-dialog">
		               <form:form action="/order-management/orders/abstract/${order.id}/updatePropertyInsight" method="post" modelAttribute="propertyInsight">
		                <div class="modal-content">
		                    <div class="modal-header">
		                        <h5 class="modal-title" id="editModalLabel">Add/Update Names</h5>
		                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
		                    </div>
		                    <div class="modal-body">
		                        <div class="row mb-1">
		                            <div class="col-3">
		                                <label class="form-label">Last Name/Entity Name*</label>
		                                <form:input id="pilastNameInput" class="form-control form-control-sm" path="lastName" required="true"/>
		                                <form:hidden id="piIdInput"  path="id"/>
		                            </div>
		                            <%-- <div class="col-3">
		                                <label class="form-label">Middle Name</label>
		                                <form:input type="text" id="middleNameInput" class="form-control form-control-sm" path="middleName"/>
		                            </div> --%>
		                            <div class="col-3">
		                                <label class="form-label">First Name*</label>
		                                <form:input type="text" id="pifirstNameInput" class="form-control form-control-sm" path="firstName" required="true"/>
		                            </div>
		                        </div>
		                    </div>
		                    <div class="modal-footer">
		                        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
		                        <button class="btn btn-xs btn-primary" id="piSave">Save</button>
		                    </div>
		                </div>
		              </form:form>
		         	</div>
		    	</div>
		     
			    <!-- Delete Confirmation Modal -->
				<div class="modal fade" id="piDelConfModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/deletePropertyInsight" method="post" modelAttribute="propertyInsight">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Deletion</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					        Are you sure you want to delete this item? This action cannot be undone.
					        <form:hidden id="delPiIdInput"  path="id"/>
					      </div>
					      <div class="modal-footer">
					        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
					        <button class="btn btn-xs btn-danger">Delete</button>
					      </div>
					    </div>
				      </form:form>
				  </div>
				</div>
			
				<!-- Verification Confirmation Modal -->
				<div class="modal fade" id="verfPiModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
				  <div class="modal-dialog">
				     <form:form action="/order-management/orders/abstract/${order.id}/verifyPropertyInsight" method="post" modelAttribute="propertyInsight">
					    <div class="modal-content">
					      <div class="modal-header">
					        <h5 class="modal-title text-danger" id="deleteModalLabel">Confirm Verification</h5>
					        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					      </div>
					      <div class="modal-body">
					      	 	<div class="col-md-4 mb-3">
									<form:checkbox id="verifyPiId" class="form-check-input" path="verified"/>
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
				
			</div>
            <!-- end of Property Insight tab -->
            
            <!-- Download Tab -->
            <div class="tab-pane fade border border-dark p-2" id="abstract-download-data" role="tabpanel">
            	<c:if test="${isAbstractDownload}">
            		<a href="${pageContext.request.contextPath}/orders/abstract/${orderId}/download" class="btn btn-xs btn-success m-1">Download</a>
            	</c:if>
            </div>
            
            
            
         
        </div> <!-- end of all tabs div -->
        
        <!-- Requirements Modal-- it will be referenced in the every tab -->
		<div class="modal fade" id="requirementsModal" tabindex="-1"
			aria-labelledby="requirementsModalLabel" aria-hidden="true"
			data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog modal-xl">
				<div class="modal-content">
					<div class="modal-header">
						<h5 class="modal-title w-100" id="requirementsModalLabel">Requirements</h5>
						<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
					</div>
					<div class="modal-body">
						<div class="container-fluid">
							<div class="row">
								<!-- Left side: Tab navigation -->
								<div class="col-md-3">
									<ul class="nav flex-column nav-pills" id="v-pills-tab"
										role="tablist" aria-orientation="vertical">
										<li class="nav-item" role="presentation"><a
											class="nav-link active" id="tab1-tab" data-bs-toggle="pill"
											href="#tab1" role="tab" aria-controls="tab1"
											aria-selected="true">DEED WITH 24 MONTH COT</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab2-tab" data-bs-toggle="pill"
											href="#tab2" role="tab" aria-controls="tab2"
											aria-selected="false">DOT/MORTGAGE & ASSOC. DOCS</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab3-tab" data-bs-toggle="pill"
											href="#tab3" role="tab" aria-controls="tab3"
											aria-selected="false">JUDGMENTS</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab4-tab" data-bs-toggle="pill"
											href="#tab4" role="tab" aria-controls="tab4"
											aria-selected="false">ESTATE SEARCH</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab5-tab" data-bs-toggle="pill"
											href="#tab5" role="tab" aria-controls="tab5"
											aria-selected="false">TAXES</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab6-tab" data-bs-toggle="pill"
											href="#tab6" role="tab" aria-controls="tab6"
											aria-selected="false">PLAT MAP</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab7-tab" data-bs-toggle="pill"
											href="#tab7" role="tab" aria-controls="tab7"
											aria-selected="false">C&R ROW</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab8-tab" data-bs-toggle="pill"
											href="#tab8" role="tab" aria-controls="tab8"
											aria-selected="false">PUD/HOA</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab9-tab" data-bs-toggle="pill"
											href="#tab9" role="tab" aria-controls="tab9"
											aria-selected="false">BANKRUPTCY</a></li>
										<li class="nav-item" role="presentation"><a
											class="nav-link" id="tab10-tab" data-bs-toggle="pill"
											href="#tab10" role="tab" aria-controls="tab10"
											aria-selected="false">PATRIOT</a></li>
									</ul>
								</div>

								<!-- Right side: Tab content -->
								<div class="col-md-9">
									<div class="tab-content" id="v-pills-tabContent">
										<div class="tab-pane fade show active" id="tab1"
											role="tabpanel" aria-labelledby="tab1-tab">
											<div class="border rounded p-3" style="min-height:150px;">
											    <c:out value="${requirementMap['DEED WITH 24 MONTH COT']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab2" role="tabpanel"
											aria-labelledby="tab2-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['DOT/MORTGAGE & ASSOC. DOCS']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab3" role="tabpanel"
											aria-labelledby="tab3-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['JUDGMENTS']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab4" role="tabpanel"
											aria-labelledby="tab4-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['ESTATE SEARCH']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab5" role="tabpanel"
											aria-labelledby="tab5-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['TAXES']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab6" role="tabpanel"
											aria-labelledby="tab6-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['PLAT MAP']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab7" role="tabpanel"
											aria-labelledby="tab7-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['C&R ROW']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab8" role="tabpanel"
											aria-labelledby="tab8-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['PUD/HOA']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab9" role="tabpanel"
											aria-labelledby="tab9-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['BANKRUPTCY']}" />
											</div>
										</div>
										<div class="tab-pane fade" id="tab10" role="tabpanel" aria-labelledby="tab10-tab">
											<div class="border rounded p-3" style="min-height:150px;">
												<c:out value="${requirementMap['PATRIOT']}" />
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	    
	    
	    
		<div id="warningAlert"class="alert alert-warning alert-dismissible fade" role="alert">
            <strong>Warning!</strong> Are you sure to delete it.
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>        
    </div> <!-- end of container div -->
    
    
    
<%@ include file="/WEB-INF/includes/footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
	document.addEventListener("DOMContentLoaded", function () {
	
	    var addrChanged = document.getElementById('addrChanged');
	
	    if (addrChanged) {
	        addrChanged.addEventListener('change', function () {
	            this.form.submit();
	        });
	    }
	
	});
	
   document.addEventListener("DOMContentLoaded", function() {
	   
        $('#editRunSheetModal').on('show.bs.modal', function(event) {
            var button = $(event.relatedTarget);

            var lastName = button.data('lastname') || '';
            var middleName = button.data('middlename') || '';
            var firstName = button.data('firstname') || '';
            var year = button.data('year') || '';
            var verified = button.data('verified') || 'N';
            var runSheetId = button.data('id') !== undefined ? button.data('id') : 0; // Default to 0 if undefined

            $('#lastNameInput').val(lastName);
            $('#middleNameInput').val(middleName);
            $('#firstNameInput').val(firstName);
            $('#yearInput').val(year);
            $('#judgInput').val(button.data('judg') === true ? '1' : '0');
            $('#piInput').val(button.data('pi') === true ? '1' : '0');
            $('#verifiedInput').val(verified);
            $('#runSheetIdInput').val(runSheetId);
            $('#estateInput').val(button.data('estate') || '');
            
        });
        
        $('#runSheetDelConfModal').on('show.bs.modal', function(event) {
        	var button = $(event.relatedTarget);
        	
        	var runSheetId = button.data('id') !== undefined ? button.data('id') : 0;
        	$('#delRunSheetIdInput').val(runSheetId);
        });
        
        
        const mortgageTypeSelect = document.getElementById("mgType");
        const othersTypeDiv = document.getElementById("mgOthersTypeDiv");
        mortgageTypeSelect.addEventListener("change", function () {
            if (mortgageTypeSelect.value === "Others") {
                othersTypeDiv.style.display = "block";
            } else {
                othersTypeDiv.style.display = "none";
            }
        });
        
        $('#addMortgageModal').on('show.bs.modal', function(event) {
            var button = $(event.relatedTarget);
            var mgType = button.data('mortgagetype') || '';
            $('#mgType').val(mgType);
            
            //Clear the values
            document.querySelector("#addMortgageModal input[name='dt']").value = '';
      	    document.querySelector("#addMortgageModal input[name='maturityDt']").value = '';
      		document.querySelector("#addMortgageModal input[name='rec']").value = '';
      		
      		document.querySelector("#addMortgageModal input[name='deleted']").checked = false;
      	    document.querySelector("#addMortgageModal textarea[name='mortagagor']").value = button.data('mortagagor') || '';
      	    document.querySelector("#addMortgageModal textarea[name='trustee']").value = button.data('trustee') || '';
      	    document.querySelector("#addMortgageModal textarea[name='lender']").value = button.data('lender') || '';
      	    document.querySelector("#addMortgageModal textarea[name='mortagee']").value = button.data('mortagee') || '';
      	    document.querySelector("#addMortgageModal input[name='bk']").value = button.data('bk') || '';
      	    document.querySelector("#addMortgageModal input[name='pg']").value = button.data('pg') || '';
      	    document.querySelector("#addMortgageModal input[name='docId']").value = button.data('docid') || '';
      	    document.querySelector("#addMortgageModal input[name='amount']").value = button.data('amount') || '';
      	    document.querySelector("#addMortgageModal input[name='blank']").checked = button.data('blank') || false;
      	    document.querySelector("#addMortgageModal input[name='open']").checked = button.data('open') || false;
      	    document.querySelector("#addMortgageModal input[name='close']").checked = button.data('close') || false;
      	    document.querySelector("#addMortgageModal textarea[name='comments']").value = button.data('comments') || '';
      	    
      	    const dateValue = button.data('dt') || '';
	      	const maturedDt = button.data('maturitydt')|| '';
	      	const recDt = button.data('rec') || '';
	      	
	      	if (dateValue) {
	      		document.querySelector("#addMortgageModal input[name='dt']").value = dateValue.split(' ')[0];
	      	} 
	      	if(maturedDt){
	      	    document.querySelector("#addMortgageModal input[name='maturityDt']").value = maturedDt.split(' ')[0];
	      	}
	      	if(recDt){
	      		document.querySelector("#addMortgageModal input[name='rec']").value = recDt.split(' ')[0];
	      	}

      	    var mgId = button.data('id') !== undefined ? button.data('id') : 0;
      	    $('#mgId').val(mgId);
      	    if(mgType === "Others"){ 
      	    	$('#mgOthersTypeDiv').show();
      	    	$('#mgOthersType').val(button.data('otherstype') || '');
      	    }
      	    
        });
        
        const deedTypeSelect = document.getElementById("currDeedType");
        const deedOthersTypeDiv = document.getElementById("deedOthersTypeDiv");
        deedTypeSelect.addEventListener("change", function () {
            if (deedTypeSelect.value === "Others") {
            	deedOthersTypeDiv.style.display = "block";
            } else {
            	deedOthersTypeDiv.style.display = "none";
            }
        });
        
        $('#currentDeedModal').on('show.bs.modal', function(event) {
            var button = $(event.relatedTarget);
            var deedType = button.data('deedtype') || ''; //alert('deedType:'+deedType);
            
            //Clear the date fields
      	    document.querySelector("#currentDeedModal input[name='dt']").value = '';
      		document.querySelector("#currentDeedModal input[name='dueDt']").value = '';
      		document.querySelector("#currentDeedModal input[name='rec']").value = '';
            
            document.querySelector("#currentDeedModal input[name='outSale']").checked = button.data('outsale') || false;
      	    document.querySelector("#currentDeedModal select[name='deedType']").value = deedType;
      	  	document.querySelector("#currentDeedModal input[name='deedSubType']").value = button.data('deedsubtype') || '';
      		document.querySelector("#currentDeedModal input[name='deleted']").checked = false;
      	    document.querySelector("#currentDeedModal textarea[name='grantee']").value = button.data('grantee') || '';
      	    document.querySelector("#currentDeedModal textarea[name='vestee']").value = button.data('vestee') || '';
      	    document.querySelector("#currentDeedModal textarea[name='grantor']").value = button.data('grantor') || '';
      	    document.querySelector("#currentDeedModal input[name='bk']").value = button.data('bk') || '';
      	    document.querySelector("#currentDeedModal input[name='pg']").value = button.data('pg') || '';
      	    document.querySelector("#currentDeedModal input[name='docId']").value = button.data('docid') || '';
      	    document.querySelector("#currentDeedModal input[name='feeType']").value = button.data('feetype') || '';
      	    
	      	const dateValue = button.data('dt') || '';
	      	const dueDt = button.data('duedt')|| '';
	      	const recDt = button.data('rec') || '';
	      	if (dateValue) {
	      	    document.querySelector("#currentDeedModal input[name='dt']").value = dateValue.split(' ')[0];
	      	} 
	      	if(dueDt){
	      		document.querySelector("#currentDeedModal input[name='dueDt']").value = dueDt.split(' ')[0];
	      	}
	      	if(recDt){
	      		document.querySelector("#currentDeedModal input[name='rec']").value = recDt.split(' ')[0];
	      	}
      	    document.querySelector("#currentDeedModal input[name='groundRent']").value = button.data('groundrent')|| '';
      	    document.querySelector("#currentDeedModal select[name='deedAttached']").value = button.data('deedattached') || 0;
      	    document.querySelector("#currentDeedModal input[name='consideration']").value = button.data('consideration') || '';
      	    document.querySelector("#currentDeedModal input[name='armsLength']").checked = button.data('armslength') || false;
      	    document.querySelector("#currentDeedModal input[name='notArmsLength']").checked = button.data('notarmslength') || false;
      	    document.querySelector("#currentDeedModal textarea[name='comments']").value = button.data('comments') || '';
      	    
      	    var deedId = button.data('id') !== undefined ? button.data('id') : 0;
      	    $('#deedId').val(deedId);
      	    if(deedType === "Others") {
      	    	$('#deedOthersTypeDiv').show();
      	    	$('#deedOthersType').val(button.data('otherstype') || '');
      	    }
        });
        
        const titleDeedTypeSelect = document.getElementById("titleDeedType");
        const titleDeedOthersTypeDiv = document.getElementById("titleDeedOthersTypeDiv");
        titleDeedTypeSelect.addEventListener("change", function () {
            if (titleDeedTypeSelect.value === "Others") {
            	titleDeedOthersTypeDiv.style.display = "block";
            } else {
            	titleDeedOthersTypeDiv.style.display = "none";
            }
        });
        
        $('#chainOfTitleModal').on('show.bs.modal', function(event) {
            var button = $(event.relatedTarget);
            
            //CLear date fields on on add
      		$('#titleDt').val('');
      		$('#titleRec').val('');
	      	
      	    $('#titleId').val(button.data('id') !== undefined ? button.data('id') : 0);
            $('#titleDeedType').val(button.data('deedtype')); 
            $('#titleGrantee').val(button.data('grantee'));
            $('#titleGrnator').val(button.data('grantor'));
            $('#titleVestee').val(button.data('vestee'));
            $('#titleDeedAttached').val(button.data('deedattached'));
            $('#titleConsideration').val(button.data('consideration'));
          
            $('#titleArmsLength').prop('checked', button.data('armslength') === true);
            $('#titleNotArmsLength').prop('checked', button.data('notarmslength') === true);
          
            $('#titleBk').val(button.data('bk'));
            $('#titlePg').val(button.data('pg'));
            $('#titleDocId').val(button.data('docid'));
            $('#titleComments').val(button.data('comments'));
            $('#titleVerified').prop('checked', button.data('verified') === true);
            
            const dateValue = button.data('dt') || '';
	      	const recDt = button.data('rec') || '';
	      	if (dateValue) {
	      		$('#titleDt').val(dateValue.split(' ')[0]);
	      	} 
	      	if(recDt){
	      		$('#titleRec').val(recDt.split(' ')[0]);
	      	}
	      	var titleDeedType = button.data('deedtype') || '';
      	    if(titleDeedType === "Others") {
      	    	$('#titleDeedOthersTypeDiv').show();
      	    	$('#titleDeedOthersType').val(button.data('otherstype') || '');
      	    }
        }); 
        
       $('#crEasementModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
     	   $('#crId').val(button.data('id') !== undefined ? button.data('id') : 0);
           $('#crR').val(button.data('crrowdata'));
           $('#crVerified').prop('checked', button.data('verified') === true);
       }); 
       
       $('#taxAssesmentModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           
     	   $('#taxId').val(button.data('id') !== undefined ? button.data('id') : 0);
           $('#taxParcelId').val(button.data('parcelid'));
           $('#taxYear').val(button.data('assessyear'));
           $('#taxesFound').prop('checked', button.data('taxesfound') === true);
           $('#taxLand').val(button.data('land'));
           $('#taxBuilding').val(button.data('building'));
           $('#taxValue').val(button.data('value'));
           $('#taxExe').val(button.data('exemption'));
           $('#taxAmount').val(button.data('amount'));
           $('#taxWsChg').val(button.data('wschg'));
           $('#taxSsChg').val(button.data('sschg'));
           $('#taxTaxAdded').prop('checked', button.data('taxadded') === true);
           $('#taxCommentText').val(button.data('comments'));
           $('#taxVerified').prop('checked', button.data('verified') === true);
           $('#taxAuthority').val(button.data('taxauthority'));
           $('#payAccNo').val(button.data('payaccno'));
           $('#payPhoneNo').val(button.data('payphoneno'));
           $('#payZipCode').val(button.data('payzipcode'));
           $('#payableTo').val(button.data('payableto'));
           $('#payAddr').val(button.data('payaddr'));
           
           const dt = button.data('firstqdt') || '';
	       const dueDt = button.data('firstqduedt') || '';
           $('#firstQuarter').val(button.data('firstq'));
           $('#firstQuarterStatus').val(button.data('firstqstatus'));
           $('#firstQuarterAmt').val(button.data('firstqamt'));
           $('#firstQuarterDt').val(dt.split(' ')[0]);
	       $('#firstQuarterDueDt').val(dueDt.split(' ')[0]);
           
	       const dt2 = button.data('secondqdt') || '';
	       const dueDt2 = button.data('secondqduedt') || '';
           $('#secondQuarter').val(button.data('secondq'));
           $('#secondQuarterStatus').val(button.data('secondqstatus'));
           $('#secondQuarterAmt').val(button.data('secondqamt'));
           $('#secondQuarterDt').val(dt2.split(' ')[0]);
	       $('#secondQuarterDueDt').val(dueDt2.split(' ')[0]);
	       
	       const dt3 = button.data('thirdqdt') || '';
	       const dueDt3 = button.data('thirdqduedt') || '';
           $('#thirdQuarter').val(button.data('thirdq'));
           $('#thirdQuarterStatus').val(button.data('thirdqstatus'));
           $('#thirdQuarterAmt').val(button.data('thirdqamt'));
           $('#thirdQuarterDt').val(dt3.split(' ')[0]);
	       $('#thirdQuarterDueDt').val(dueDt3.split(' ')[0]);
           
	       const dt4 = button.data('fourthqdt') || '';
	       const dueDt4 = button.data('fourthqduedt') || '';
           $('#fourthQuarter').val(button.data('fourthq'));
           $('#fourthQuarterStatus').val(button.data('fourthqstatus'));
           $('#fourthQuarterAmt').val(button.data('fourthqamt'));
           $('#fourthQuarterDt').val(dt4.split(' ')[0]);
	       $('#fourthQuarterDueDt').val(dueDt4.split(' ')[0]);
	        
	       const delinquencydt = button.data('delinquencydt') || '';
	       $('#delinquent').val(button.data('delinquent'));
	       $('#delinquencyDt').val(delinquencydt.split(' ')[0]);
	       $('#baseTax').val(button.data('basetax'));
	       $('#intrest').val(button.data('intrest'));
	       
       }); 
       
       $('#judgModal').on('show.bs.modal', function(event) {
    	    var button = $(event.relatedTarget);

    	    var judgId = button.data('id');
    	    $('#judgId').val(judgId !== undefined ? judgId : 0);
    	    $('#namesRun').val(button.data('namesrun'));
    	    $('#namesComm').val(button.data('namescomments'));
    	    $('#estateFound').prop('checked', button.data('estatefound') === true);
    	    $('#bankruptcy').val(button.data('bankruptcy'));
    	    $('#bankruptcyRes').val(button.data('bankruptcyres'));
    	    $('#estateRes').val(button.data('estateres'));
    	    $('#estateComments').val(button.data('estatecomments'));
    	    $('#jud').val(button.data('jud'));
    	    $('#ftl').val(button.data('ftl'));
    	    $('#stl').val(button.data('stl'));
    	    $('#lis').val(button.data('lis'));
    	    $('#liens').val(button.data('liens'));
    	    $('#other').val(button.data('other'));
    	    $('#ucc').val(button.data('ucc'));
    	    $('#caseNos').val(button.data('casenos'));
    	    $('#judgVerified').prop('checked', button.data('verified') === true);
    	});

       //Verifing the general comments before verifying the judgment section
       const saveButton = document.getElementById("saveJudgButton");
       const commentsField = document.getElementById("judgLienComments");
       const errorMessage = document.getElementById("error-message");
       const modal = document.getElementById("verfJudgModal");

       saveButton.addEventListener("click", function () {
           if (!commentsField.value.trim()) {
               errorMessage.style.display = "block";
           } else {
               errorMessage.style.display = "none";
               modal.querySelector("form").submit();
           }
       });
       modal.addEventListener("hidden.bs.modal", function () {
           errorMessage.style.display = "none";
       });
       
       var judgGenComments = "${not empty order.orderJudgLiens ? order.orderJudgLiens[0].comments : ''}";
	   var judgPiCjComments = "${not empty order.orderJudgLiens ? order.orderJudgLiens[0].piCjScComments : ''}";
	   var judgBlockLotComments = "${not empty order.orderJudgLiens ? order.orderJudgLiens[0].blockLot : ''}";
       console.log("Judgment Comments:", judgGenComments);
       $("#judgLienComments").val(judgGenComments);
       $("#piCjScComments").val(judgPiCjComments);
       $("#blockLot").val(judgBlockLotComments);
       //Verifing the general comments before verifying the judgment section
     
       $('#judgCaseDtlsModal').on('show.bs.modal', function(event) {
    	    var button = $(event.relatedTarget);

    	    var judgId = button.data('judgid');
    	    var judgCaseDtlsId = button.data('id');
    	    $('#judgmentId').val(judgId !== undefined ? judgId : 0);
    	    $('#judgCaseDtlsId').val(judgCaseDtlsId !== undefined ? judgCaseDtlsId : 0);
    	    $('#caseType').val(button.data('casetype'));
    	    $('#caseNo').val(button.data('caseno'));
    	    $('#caseRecordedDt').val(button.data('recordeddt'));
    	    $('#caseDocId').val(button.data('casedocid'));
    	    $('#caseDocType').val(button.data('casedoctype'));
    	    $('#casePageNo').val(button.data('casepageno'));
    	    $('#caseAmt').val(button.data('caseamt'));
    	    $('#plaintiff').val(button.data('plaintiff'));
    	    $('#dependent').val(button.data('dependent'));
    	    $('#caseComments').val(button.data('comments'));
    	    const recDt = button.data('recordeddt') || '';
	      	if (recDt) {
	      		$('#caseRecordedDt').val(recDt.split(' ')[0]);
	      	}
       });     
       
       //-----------------------------Property Insight----------------------------------------
       $('#updatePiModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           var piIdInput = button.data('id') !== undefined ? button.data('id') : 0; // Default to 0 if undefined
           $('#pilastNameInput').val(button.data('lastname') || '');
           $('#pifirstNameInput').val(button.data('firstname') || '');
           $('#piIdInput').val(piIdInput);
       });
       
       $('#piDelConfModal').on('show.bs.modal', function(event) {
	       	var button = $(event.relatedTarget);
	       	
	       	var piId = button.data('id') !== undefined ? button.data('id') : 0;
	       	$('#delPiIdInput').val(piId);
       });
       
       $('#verfPiModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyPiId').prop('checked', button.data('verified') === true);
       }); 
       
       var piComments = "${not empty order.piComments ? order.piComments: ''}";
       $('#piComments').val(piComments);
       
       //--------------Property Insight---------------------------------------------------
       
       $('#verfRunSheetModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyRunSheetId').prop('checked', button.data('verified') === true);
       }); 
       
       $('#verfConfDeedModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyDeedId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfConfMortgageModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyMortgageId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfLegalInfoModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyLegalInfoId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfChainOfTitleModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyTitleId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfJudgModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyJudgId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfCRsModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyCRId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfCRsAddlModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyCRAddlId').prop('checked', button.data('verified') === true);
       });
       
       $('#verfTaxModal').on('show.bs.modal', function(event) {
           var button = $(event.relatedTarget);
           $('#verifyTaxId').prop('checked', button.data('verified') === true);
       });
       
    });
   
   
   	//const loggedInUser = document.getElementById('loggedInUser').value;
    $(document).ready(function () {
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
    
    function addBusinessDays(startDate, daysToAdd) {
        let date = new Date(startDate);
        let addedDays = 0;
        while (addedDays < daysToAdd) {
            date.setDate(date.getDate() + 1);
            const dayOfWeek = date.getDay();
            if (dayOfWeek !== 0 && dayOfWeek !== 6) {
                addedDays++;
            }
        }
        return date;
    }

    function formatDate(date) {
        const month = (date.getMonth() + 1).toString().padStart(2, '0'); // Add leading zero to month
        const day = date.getDate().toString().padStart(2, '0'); // Add leading zero to day
        const year = date.getFullYear();
        const formattedDt = month + '/' + day +'/'+ year; // Format as MM/dd/yyyy
        console.log('formattedDt: '+formattedDt);
        return formattedDt;
    }

    
    $('#commentSel').change(function() {
    	$('#commentText').val($(this).val());
    });
    
    $('#taxCommentSel').change(function() {
    	$('#taxCommentText').val($(this).val());
    });
    
    $('#ddCommentSel').change(function() {
    	$('#ddCommentText').val($(this).val());
    });
    
    $('#mgCommentSel').change(function() {
    	$('#mgCommentsText').val($(this).val());
    });
    
    $('#addlCommentSel').change(function() {
    	$('#addlCommentsText').val($(this).val());
    });
    
    $('#judgCommentSel').change(function() {
    	$('#caseComments').val($(this).val());
    });
    
    $('#absCommentSel').change(function() {
    	$('#blockLot').val($(this).val());
    });
    
    $('#piCjCommentSel').change(function() {
    	$('#piCjScComments').val($(this).val());
    });
    
    $('#genCommentSel').change(function() {
    	$('#judgLienComments').val($(this).val());
    });
    
   
</script>    
    
</body>
</html>
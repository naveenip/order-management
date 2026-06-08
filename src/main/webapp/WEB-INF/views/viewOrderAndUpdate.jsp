<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>	
<%@ taglib uri="http://www.springframework.org/security/tags"
	prefix="sec"%>
<%@ taglib uri="http://www.springframework.org/security/tags"
	prefix="fn"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" 
    prefix="fnl" %>

<!DOCTYPE html>
<html>

<head>
<meta charset="ISO-8859-1">
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>

<title>Order Management</title>
<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<link rel="icon"
	href="${pageContext.request.contextPath}/resources/images/logo.png"
	type="image/icon type">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
/* Custom styles for the background and borders */
.copy-container {
	display: flex;
	align-items: center;
}

.copy-container input[type="text"] {
	width: 300px;
	margin-right: 10px;
}
</style>
</head>

<body>
	<%-- <%@ include file="/WEB-INF/includes/header.jsp" %> --%>
	<input type="hidden" id="loggedInUser" value="${sessionScope.username}" />

	<div class="fixed-top-buttons d-flex mt-2 p-1" style="background-color: #e7f3ff;">
	    <div class="btn-group ms-auto">
	        <a href="${pageContext.request.contextPath}/orders/search" class="btn btn-primary btn-xs me-2">Order Search</a>
	        <a href="${pageContext.request.contextPath}/orders/orderManagement" class="btn btn-primary btn-xs me-2">Order Main</a>
	    </div>
	</div>
	<div class="content container-fluid mt-2">
		<form:form action="updateOrder" method="post" modelAttribute="order">

			<!-- Section 1: Main Details -->
			<div class="container-fluid border border-dark p-1">
				<div class="card mt-1">
					<div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
			            <div class="text-nowrap" style="width: 200px; overflow: hidden; white-space: nowrap;">
			                Intranet Site - Order Main
			            </div>
			            <c:if test="${userActionType != ''}">
			            <span class="fw-bold text-center w-100">
			                ${sessionScope.username} is working on file #${order.orderRefNo} @${userActionType}
			            </span>
			            </c:if>
			        </div>
					<div class="card-body" >
						<div class="row mb-1">
							<form:hidden path="id" />
							<div class="col-md-2">
								Our Ref No:<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="orderRefNo" required="true" readonly="true" />
							</div>
							<div class="col-md-2">
								
							</div>
							<div class="col-md-2">
								
							</div>
							<div class="col-md-2">
								Cust Ref No:<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="custRefNo" required="true" readonly="true" />
							</div>
							<div class="col-md-2">
								Client ID:<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="clientId" required="true" readonly="true" />
							</div>
							<%-- <div class="col-md-2">
								Cust ID:<span class="text-danger">*</span>:
								<form:input type="text" class="form-control form-control-sm"
									path="custId" required="true" readonly="true" />
							</div> --%>
						</div>
						<div class="row mb-1">
							<div class="col-md-4">
								Cust Order Type:
								<sec:authorize access="hasRole('MANAGER')">
									<form:select class="form-select form-select-sm" path="orderType">
										<form:option value="">Select</form:option>
										<form:option value="Closing Update">Closing Update</form:option>
										<form:option value="Current Owner Search">Current Owner Search</form:option>
										<form:option value="Two Owner Search">Two Owner Search</form:option>
										<form:option value="20 year Search">20 year Search</form:option>
										<form:option value="40 year Search">40 year Search</form:option>
										<form:option value="Foreclosure Search">Foreclosure Search</form:option>
										<form:option value="Full Search">Full Search</form:option>
										<form:option value="Document Retrieval">Document Retrieval</form:option>
										<form:option value="Judgment Lean Search">Judgment Lean Search</form:option>
									</form:select>
								</sec:authorize>
								<sec:authorize access="!hasRole('MANAGER')">
									<form:select class="form-select form-select-sm" path="orderType" disabled="true">
										<form:option value="">Select</form:option>
										<form:option value="Closing Update">Closing Update</form:option>
										<form:option value="Current Owner Search">Current Owner Search</form:option>
										<form:option value="Two Owner Search">Two Owner Search</form:option>
										<form:option value="20 year Search">20 year Search</form:option>
										<form:option value="40 year Search">40 year Search</form:option>
										<form:option value="For Closure Search">For Closure Search</form:option>
										<form:option value="Full Search">Full Search</form:option>
										<form:option value="Document Retrieval">Document Retrieval</form:option>
										<form:option value="Judgment Lean Search">Judgment Lean Search</form:option>
									</form:select>
								</sec:authorize>
							</div>
							<div class="col-md-2">
								
							</div>
							<div class="col-md-2">
								Order Category:
								<sec:authorize access="hasRole('MANAGER')">
									<form:select class="form-select form-select-sm" path="orderCategory">
										<form:option value="">Select</form:option>
										<form:option value="GEN">General</form:option>
										<form:option value="CLUP">Closing Update </form:option>
										<form:option value="RUSH">Rush</form:option>
									</form:select>
								</sec:authorize>
								<sec:authorize access="!hasRole('MANAGER')">
									<!-- hasAnyRole('ADMIN', 'MANAGER') -->
									<form:select class="form-select form-select-sm" path="orderCategory" disabled="true">
										<form:option value="">Select</form:option>
										<form:option value="GEN">General</form:option>
										<form:option value="CLUP">Closing Update</form:option>
										<form:option value="RUSH">Rush</form:option>
									</form:select>
								</sec:authorize>
							</div>
							<div class="col-md-2">
								Property Type:<span class="text-danger">*</span>:
								<form:select class="form-select form-select-sm"
									path="propertyType">
									<form:option value="">Select</form:option>
									<form:option value="Residential">Residential</form:option>
									<form:option value="Commercial">Commercial</form:option>
									<form:option value="Condominium">Condominium</form:option>
									<form:option value="Others">Others</form:option>
								</form:select>
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-6">
								Borrower Name:
								<form:input type="text" class="form-control form-control-sm"
									path="borrowerName" />
							</div>
							<div class="col-md-6">
								Parcel ID:
								<form:input type="text" class="form-control form-control-sm"
									path="parcelId" readonly="true" />
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-6">
								Buyer Name:
								<form:input type="text" class="form-control form-control-sm"
									path="buyerName" readonly="true" />
							</div>
							<div class="col-md-2">
								Desired Effect Date:
								<form:input type="date" class="form-control form-control-sm"
									path="desiredEffDt" />
							</div>
							<div class="col-md-2">
								Due Date:
								<form:input type="date" class="form-control form-control-sm"
									path="dueDt" />
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-6">
								<sec:authorize access="hasRole('MANAGER')">
									Address:<form:textarea class="form-control form-control-sm"
										path="address" rows="3"  autocomplete="off" />
								</sec:authorize>
								<sec:authorize access="!hasRole('MANAGER')">
									Address:<form:textarea class="form-control form-control-sm"
										path="address" rows="3"  autocomplete="off" readonly="true" />
								</sec:authorize>
							</div>
							<div class="col-md-2">
								City: <form:input type="text" class="form-control form-control-sm" path="city" readonly="true" />
								State:
								<sec:authorize access="hasAnyRole('MANAGER', 'ADMIN')">
									<%-- <form:select id="state" class="form-select form-select-sm" path="state">
										<form:option value="">Select a State</form:option>
										<form:options items="${states}" />
									</form:select> --%>
									<form:select id="state" class="form-select form-select-sm" path="state">
									    <form:option value="">Select</form:option>
									    <c:forEach items="${states}" var="state">
									        <form:option value="${state.id}" data-name="${state.name}">
									            ${state.name}
									        </form:option>
									    </c:forEach>
									</form:select>
								</sec:authorize>
								<sec:authorize access="!hasAnyRole('MANAGER', 'ADMIN')">
									<%-- <form:select id="state" class="form-select form-select-sm" path="state" style="pointer-events: none;">
										<form:option value="">Select a State</form:option>
										<form:options items="${states}" />
									</form:select> --%>
									<form:select id="state" class="form-select form-select-sm" path="state" disabled="true">
									    <form:option value="">Select</form:option>
									    <c:forEach items="${states}" var="state">
									        <form:option value="${state.id}" data-name="${state.name}">
									            ${state.name}
									        </form:option>
									    </c:forEach>
									</form:select>
								</sec:authorize>
							</div>
							<div class="col-md-2">
								Zip Code: <form:input type="text" class="form-control form-control-sm" path="zipCode" readonly="true" />
								County: 
								<sec:authorize access="!hasAnyRole('MANAGER', 'ADMIN')">
									<%-- <form:input type="text" class="form-control form-control-sm" path="county" readonly="true" /> --%>
									<form:select id="county" class="form-select form-select-sm" path="county" disabled="true">
										<form:options items="${counties}" />
										<!-- Counties will be populated based on state selection -->
										<form:option value="">Select</form:option>
									    <c:forEach items="${counties}" var="county">
									        <form:option value="${county.id}" data-name="${county.name}">
									            ${county.name}
									        </form:option>
									    </c:forEach>
									</form:select>
								</sec:authorize>
								<sec:authorize access="hasAnyRole('MANAGER', 'ADMIN')">
									<form:select id="county" class="form-select form-select-sm" path="county">
										<form:options items="${counties}" />
										<!-- Counties will be populated based on state selection -->
										<form:option value="">Select</form:option>
									    <c:forEach items="${counties}" var="county">
									        <form:option value="${county.id}" data-name="${county.name}">
									            ${county.name}
									        </form:option>
									    </c:forEach>
									</form:select>
									
								</sec:authorize>
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-2">
								Received Date:
								<form:input type="date" class="form-control form-control-sm"
									path="receivedDt" readonly="true" />
							</div>
							<div class="col-md-2">
								Received Mode:
								<form:input type="text" class="form-control form-control-sm"
									path="receivedMode" />
							</div>
							<div class="col-md-2">
							</div>
							<div class="col-md-2">
								Sent Mode:
								<form:select class="form-select form-select-sm" path="sentMode">
									<form:option value="">Select</form:option>
									<form:option value="Push">Push</form:option>
									<form:option value="Email">Email</form:option>
								</form:select>
							</div>
							<div class="col-md-2">
								Sent Date:
								<form:input type="date" class="form-control form-control-sm"
									path="sentDt" />
							</div>
						</div>
						<div class="row mb-1">
							<div class="col-md-2">
								Current Status:
								<form:input type="text" id="orderStatus" class="form-control form-control-sm text-primary" path="status" readonly="true" />
							</div>
							<div class="col-md-2">
								Move to Status:
								<form:select class="form-select form-select-sm" id="moveToStatus" path="moveToStatus">
									<form:option value="">Select</form:option>
									<form:option value="Open">Open</form:option>
									<form:option value="Process">Process</form:option>
									<form:option value="To be proof">To be proof</form:option>
									<form:option value="Wait Judgment">Wait Judgment</form:option>
									<form:option value="Abstract">Abstract</form:option>
									<form:option value="Abstract Proof">Abstract Proof</form:option>
									<form:option value="Copies">Copies</form:option>
									<form:option value="Taxes">Taxes</form:option>
									<form:option value="Judgment Ordered">Judgment Ordered</form:option>
									<form:option value="Judgment Received">Judgment Received</form:option>
									<form:option value="Move to CE">Move to CE</form:option>
									<form:option value="Received">Received</form:option>
									<form:option value="Completed">Completed</form:option>
									<sec:authorize access="hasRole('MANAGER')">
										<form:option value="Sent">Sent</form:option>
										<form:option value="Additional Info">Additional Info</form:option>
										<form:option value="Fee Approval">Fee Approval</form:option>
										<form:option value="Cancelled">Cancelled</form:option>
									</sec:authorize>
								</form:select>
							</div>
							<div class="col-md-4"></div>
							<div class="col-md-2">
								Move after push/Email:
								<form:select class="form-select form-select-sm"
									path="moveAfterPushStatus">
									<form:option value="">Select</form:option>
									<form:option value="Wait Judgment">Wait Judgment</form:option>
									<form:option value="Abstract Proof">Abstract Proof</form:option>
									<form:option value="Copies">Copies</form:option>
									<form:option value="Taxes">Taxes</form:option>
									<form:option value="Judgment Ordered">Judgment Ordered</form:option>
									<form:option value="Judgment Received">Judgment Received</form:option>
									<form:option value="Move to CE">Move to CE</form:option>
									<form:option value="Completed">Completed</form:option>
									<form:option value="Sent">Sent</form:option>
									<form:option value="Received">Received</form:option>
								</form:select>
							</div>
							<div class="col-md-2 mt-4">
								<c:choose>
								    <c:when test="${order.orderType eq 'Closing Update'}">
								        <button type="button" id="abstractBtn"
												data-href="${pageContext.request.contextPath}/orders/closingUpdate/${orderId}?tab=run-sheet-tab"
												class="btn btn-xs btn-warning float-end">Abstract</button>
								    </c:when>
								    <c:otherwise>
										<button type="button" id="abstractBtn"
												data-href="${pageContext.request.contextPath}/orders/abstract/${orderId}?tab=run-sheet-tab"
												class="btn btn-xs btn-warning float-end">Abstract</button>
									</c:otherwise>
								</c:choose>
							</div>
						</div>
					</div>
					<span class="text-danger text-sm ms-3">Order Entered By:
						${order.createdBy} @ <fmt:formatDate value="${order.createdTs}"
							pattern="MM/dd/yyyy HH:mm:ss" />
					</span>
					<div class="card-footer">
						<div class="d-flex justify-content-end mb-1">
							<button class="btn btn-xs btn-success float-end">Save</button>
						</div>
					</div>
				</div>
			</div>

			<!-- Check Box: card-header bg-secondary bg-opacity-25, J & L, TAX section -->
			<div class="container-fluid border border-dark mt-2 p-1">
				<div class="row g-1">
					<!-- General Section -->
					<div class="col-sm-6">
						<div class="card mt-1">
				           <div class="card-header bg-secondary bg-opacity-25 text-center fw-bold">
				               General
				           </div>
				           <div class="card-body" id="generalChecks">
				           		<div class="row">
									<div class="col-sm-4">
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.addlInfo" />
											<label class="form-check-label">Addl Info</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.buyImgInhouse" />
											<label class="form-check-label">Buy Images In House</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.paidInsite" />
											<label class="form-check-label">Paid Insite</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.subscription" />
											<label class="form-check-label text-danger">Subscription</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.titlePolicy" />
											<label class="form-check-label">Title Policy</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.problematicFile" />
											<label class="form-check-label">Problematic File</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input" path="orderGeneralChecks.dateTrace" />
											<label class="form-check-label">Date Trace</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input" path="orderGeneralChecks.etaDelay" />
											<label class="form-check-label text-danger">ETA Delay</label>
										</div>
									</div>
									<div class="col-sm-4">
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.prevSearched" />
											<label class="form-check-label">Previously Search Done</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.titlePoint" />
											<label class="form-check-label">Title Point/Black
												Night</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.pending" />
											<label class="form-check-label">Pending</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.bookSearch" />
											<label class="form-check-label">Book Search</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.continuation" />
											<label class="form-check-label">Continuation</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.devSearch" />
											<label class="form-check-label">Developer Search</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.noOpenMortgage" />
											<label class="form-check-label">No Open Mortgage</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input" path="orderGeneralChecks.finalStageCompletion" />
											<label class="form-check-label text-bold">Final Stage of Completion</label>
										</div>
									</div>
									<div class="col-sm-4">
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.copiesDownload" />
											<label class="form-check-label">Copies Download</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.reProcess" />
											<label class="form-check-label">Re-Process</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.siteDown" />
											<label class="form-check-label">Site Down</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.troubleToCompleteInhouse" />
											<label class="form-check-label">Trouble to complete In
												house</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.passwordBusy" />
											<label class="form-check-label">Password Busy</label>
										</div>
										<div class="form-check">
											<form:checkbox class="form-check-input"
												path="orderGeneralChecks.borrowerNotInTitle" />
											<label class="form-check-label">Borrower Not In Title</label>
										</div>
									</div>
								</div>
				           </div>
				        </div>
					</div>

					<!-- J & L Section -->
					<div class="col-sm-4">
						<div class="card mt-1">
				           <div class="card-header bg-secondary bg-opacity-25 text-center fw-bold"> J&L </div>
				           <div class="card-body" id="jlChecks">
							  <div class="row">
								<div class="col-sm-6">
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.fcl" />
										<label class="form-check-label" for="fcl">FCL</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.copies" />
										<label class="form-check-label" for="copies">Copies</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.judgeSiteDown" />
										<label class="form-check-label" for="judgeSiteDown">Judge
											Site Down</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.ftl" />
										<label class="form-check-label" for="ftl">FTL</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.jlReview" />
										<label class="form-check-label" for="forJLReview">For
											J/L Review</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.orderJudgement" />
										<label class="form-check-label" for="orderCheckJudgement">Order/Check
											Judgment</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.piCjSc" />
										<label class="form-check-label" for="piCjSc">PI/CJ/SC</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.tideland" />
										<label class="form-check-label" for="tideland">Tideland</label>
									</div>
								</div>
								<div class="col-sm-6">
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.judDl" />
										<label class="form-check-label" for="judFl">JudDl</label>
									</div>
									<div class="form-check">
										<form:checkbox class="form-check-input"
											path="orderJLChecks.judChkd" />
										<label class="form-check-label" for="judChkd">JudChkd</label>
									</div>
								</div>
							</div>
				           </div>
				        </div>
					</div>

					<!-- TAX Section -->
					<div class="col-sm-2">
						<div class="card mt-1">
				           <div class="card-header bg-secondary bg-opacity-25 text-center fw-bold">Taxes</div>
				           <div class="card-body" id="taxChecks">
				           	 	<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.callTaxes" />
									<label class="form-check-label">Call Taxes</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.taxSiteDown" />
									<label class="form-check-label">Tax Site Down</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.callCopies" />
									<label class="form-check-label">Call Copies/Query</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.taxCertificate" />
									<label class="form-check-label">Tax Certificate</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.download" />
									<label class="form-check-label">Download/Check Tac</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.taxEntered" />
									<label class="form-check-label">Tax Entered</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.emailSent" />
									<label class="form-check-label">Email Sent</label>
								</div>
								<div class="form-check">
									<form:checkbox class="form-check-input"
										path="orderTaxChecks.partialWork" />
									<label class="form-check-label">Partial Work Done</label>
								</div>
				           </div>
				        </div>
					</div>
				</div>
			</div>
			<!-- Section 3: Additional Buttons -->
			<div class="container-fluid border border-dark mt-2 p-1">
				<div class="d-flex justify-content-between">
					<!-- Left-aligned buttons -->
					<div>	
						<button type="button" class="btn btn-xs btn-warning me-2"
							data-bs-toggle="modal" data-bs-target="#viewSearchLinkModal">View Search Links</button>
						<button type="button" class="btn btn-xs btn-warning me-2"
							data-bs-toggle="modal" data-bs-target="#requirementsModal">Requirements</button>
						<button type="button" class="btn btn-xs btn-warning me-2"
							data-bs-toggle="modal" data-bs-target="#historyListModal">History List</button>
					</div>

					<!-- Right-aligned button -->
					<div>
						<a  href="${pageContext.request.contextPath}/orders/additionalCosts/${orderId}"
							class="btn btn-xs btn-warning me-2">Additional Costs</a>
						<!-- <button type="button" class="btn btn-xs btn-warning"
							data-bs-toggle="modal" data-bs-target="#additionalCostsModal">Additional Costs</button> -->
					</div>
				</div>
			</div>

			<!-- Search Link View Modal -->
		    <div class="modal modal-xl fade" id="viewSearchLinkModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
		        <div class="modal-dialog">
		            <div class="modal-content">
		                <div class="modal-header">
		                    <h5 class="modal-title">
		                        <i class="bi bi-link-45deg me-2"></i>
		                        <span id="modalTitle">Search Links</span>
		                    </h5>
		                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
		                </div>
						<div class="modal-body">
							<table class="table table-sm table-responsive table-striped table-bordered">
								<thead>
									<tr>
										<th width="5%">Sl. No</th>
										<th width="10%">Category</th>
										<th width="15%">Name</th>
										<th width="12%">Notes</th>
										<th width="10%">User ID</th>
										<th width="10%">Password</th>
										<th width="10%">Last Updated</th>
									</tr>
								</thead>
								<tbody id="sortable-links">
									<c:choose>
										<c:when test="${empty searchLinks}">
											<tr>
												<td colspan="11" class="text-center py-4">
													<i class="bi bi-inbox" style="font-size: 2rem; color: #ccc;"></i>
													<p class="text-muted mt-2 mb-0">No search links found</p>
												</td>
											</tr>
										</c:when>
										<c:otherwise>
											<c:forEach var="link" items="${searchLinks}" varStatus="status">
												<tr>
													<td>${status.index + 1}</td>
													<td><span class="badge bg-info">${link.category}</span></td>
													<td><strong>${link.name}</strong></td>
													<td>${not empty link.userId ? link.userId : '-'}</td>
													<td>
														<c:choose>
															<c:when test="${not empty link.password}">
																<span class="password-field">${link.password}</span>
															</c:when>
															<c:otherwise>
																<span class="text-muted">-</span>
															</c:otherwise>
														</c:choose>
													</td>
													<td>
														<c:choose>
															<c:when test="${not empty link.notes}">
																<div class="notes-preview" title="${link.notes}">
																	${link.notes}
																</div>
															</c:when>
															<c:otherwise>
																<span class="text-muted">-</span>
															</c:otherwise>
														</c:choose>
													</td>
													<td>
														<c:choose>
															<c:when test="${not empty link.modifiedBy}">
																${link.modifiedBy}<br/>
																<small class="text-muted">
																	${link.formattedModifiedDateShort}
																</small>
															</c:when>
															<c:otherwise>
																${link.createdBy}<br/>
																<small class="text-muted">
																	${link.formattedCreatedDateShort}
																</small>
															</c:otherwise>
														</c:choose>
													</td>
												</tr>
											</c:forEach>
										</c:otherwise>
									</c:choose>
								</tbody>
		                    </table>
						</div>
		            </div>
		        </div>
		    </div>

			<!-- Requirements Modal -->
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

			<!-- History List Modal -->
			<div class="modal fade" id="historyListModal" tabindex="-1"
				aria-labelledby="historyListModalLabel" aria-hidden="true"
				data-bs-backdrop="static" data-bs-keyboard="false">
				<div class="modal-dialog modal-xl">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title w-100 text-center"
								id="historyListModalLabel">History Details</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal"
								aria-label="Close"></button>
						</div>
						<div class="modal-body">
							<div class="table-responsive">
								<table class="table table-sm table-bordered text-center">
									<thead class="table-primary">
										<tr>
											<th>Sl. No</th>
											<th>Ref No</th>
											<th>From Status Code</th>
											<th>To Status Code</th>
											<th>Status Change Date Time</th>
											<th>Done By</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach var="st" items="${order.orderStatusHistory}" varStatus="status">
											<tr>
												<td>${status.index + 1}</td>
												<td>${order.orderRefNo}</td>
												<td>${st.fromStatus}</td>
												<td>${st.toStatus}</td>
												<td><fmt:formatDate value="${st.createdTs}"
														pattern="MM/dd/yyyy HH:mm:ss" /></td>
												<td>${st.createdBy}</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-secondary btn-xs"
								data-bs-dismiss="modal">Close</button>
						</div>
					</div>
				</div>
			</div>


			<!-- Section 4: PIP List -->
			<div class="container-fluid border border-dark p-2 mt-1">
				<div class="card">
					<div class="card-header bg-secondary bg-opacity-25 fw-bold d-flex justify-content-center align-items-center">
						PIP List
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-sm table-bordered table-striped text-center">
								<thead class="table-primary">
									<tr>
										<th>Sl.No</th>
										<th>PIP Issue Type</th>
										<th>Subject</th>
										<th>Status</th>
										<th>Created By/Date & Time</th>
										<th>Modified By/Date & Time</th>
										<th>Action</th>
									</tr>
								</thead>
								<tbody>
									<c:set var="counter" value="1" />
									<c:forEach var="pip" items="${order.orderPIPDtls}">
										<tr>
											<td>${counter}</td>
											<td>${pip.issueType}</td>
											<td>${pip.subject}</td>
											<td class="${pip.status == 'Close' ? 'bg-success bg-opacity-75' : 'bg-danger bg-opacity-75'}">
											    ${pip.status}
											</td>
											<td>${pip.createdBy}(<fmt:formatDate value="${pip.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" />)</td>
											<td>${pip.modifiedBy}(<fmt:formatDate value="${pip.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss" />)</td>
											<td>
												<button type="button" class="btn btn-xs btn-outline-success" title="Edit User"
													data-bs-toggle="modal" data-bs-target="#updatePipDtlsModal"
													data-issuetype="${pip.issueType}"
													data-subject="${pip.subject}"
													data-status="${pip.status}"
													data-msgfromclient="${pip.msgFromClient}"
													data-closingcomments="${pip.closingComments}"
													data-id="${pip.id}">
													<img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
												</button>
											<!-- </td>
											<td> -->
												<sec:authorize access="hasRole('MANAGER')">
													<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User" 
														data-bs-toggle="modal" data-bs-target="#deletePipDtlsModal"
														data-id="${pip.id}">
														<i class="bi bi-trash"></i>
														<img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
													</button>
												</sec:authorize>
											</td>
										</tr>
										<c:set var="counter" value="${counter + 1}" />
									</c:forEach>
								</tbody>
							</table>
						</div>
						<div class="d-flex justify-content-end mt-1">
							<button type="button" class="btn btn-xs btn-warning"
								data-bs-toggle="modal" data-bs-target="#updatePipDtlsModal">Create PIP</button>
						</div>
					</div>
				</div>
			</div>

			<!-- Section 9: Courthouse Examiner Order Form Details  (CE Details) -->
			<div class="container-fluid border border-dark p-2 mt-1">
				<div class="card">
					<div
						class="card-header bg-secondary bg-opacity-25 fw-bold d-flex justify-content-center align-items-center">
						<span>Courthouse Examiner Order Form Details</span>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-sm table-responsive table-bordered text-center">
								<thead class="table-primary">
									<tr>
										<th>Sl. No</th>
										<th>Order Form No</th>
										<th>Status</th>
										<th>CE Name</th>
										<th>CE Product Type</th>
										<th>Query</th>
										<th>CE Order Type</th>
										<th>Sent</th>
										<th>ETA</th>
										<th>Received</th>
										<th>Amt</th>
										<th>Action</th>
										<!-- <th>Delete</th>
										<th>Download</th> -->
									</tr>
								</thead>
								<tbody>
									<c:set var="counter" value="1" />
									<c:forEach var="ce" items="${order.orderCeDtls}">
										<tr>
											<td>${counter}</td>
											<td>${order.orderRefNo}</td>
											<td class="${ce.status == 'Close' ? 'bg-success bg-opacity-75' : 'bg-danger bg-opacity-75'}">
											    ${ce.status}
											</td>
											<td>${ce.laName}</td>
											<td>${ce.productType}</td>
											<td>${ce.queryEmailId}</td>
											<td>${ce.laOrderType}</td>
											<td><fmt:formatDate value="${ce.sendDt}" pattern="MM/dd/yyyy" /></td>
											<td><fmt:formatDate value="${ce.needDt}" pattern="MM/dd/yyyy" /></td>
											<td><fmt:formatDate value="${ce.rcvDt}" pattern="MM/dd/yyyy" /></td>
											<td>${ce.amt}</td>
											<td>
												<button type="button" class="btn btn-xs btn-outline-success" title="Edit User" 
													data-bs-toggle="modal" data-bs-target="#addCeModal"
													data-status="${ce.status}"
													data-laname="${ce.laName}"
													data-laordertype="${ce.laOrderType}"
													data-producttype="${ce.productType}"
													data-amt="${ce.amt}"
													data-needdt="${ce.needDt}"
													data-rcvdt="${ce.rcvDt}"
													data-queryemail="${ce.queryEmailId}"
													data-splreq="${ce.splRequirement}"
													data-id="${ce.id}">
													<img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
												</button>
											<!-- </td>
											<td> -->
												<sec:authorize access="hasRole('MANAGER')">
													<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User" 
														data-bs-toggle="modal" data-bs-target="#deleteCeModal"
														data-id="${ce.id}">
														<img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
													</button>
												</sec:authorize>
											<!-- </td>
											<td class="text-center"> -->
											    <button type="button"
												        class="btn btn-xs btn-outline-success" title="Download User"
												        title="Download"
												        onclick="window.location.href='${pageContext.request.contextPath}/orders/${orderId}/ce/${ce.id}/download'">
												    <img src="${pageContext.request.contextPath}/resources/images/download.svg"
												         class="edit-del-img">
												</button>
											</td>
										</tr>
										<c:set var="counter" value="${counter + 1}" />	
									</c:forEach>
								</tbody>
							</table>
						</div>
						<div class="d-flex justify-content-end mt-1">
							<!-- <button type="button" class="btn btn-xs btn-warning me-2"
								data-bs-toggle="modal" data-bs-target="#viewCeModal">View PEs</button> -->
							<button type="button" class="btn btn-xs btn-warning me-2"
								data-bs-toggle="modal" data-bs-target="#viewCEsModal">View CEs</button>
							<button type="button" class="btn btn-xs btn-warning"
								data-bs-toggle="modal" data-bs-target="#addCeModal">Create New CE Form</button>
						</div>
					</div>
				</div>
			</div>


			<!-- Section 10: Buttons Section -->
			<div class="container-fluid border border-dark p-2 mt-1">
				<div class="table-responsive">
					<table class="table table-sm">
						<tbody>
							<tr>
								<td style="background-color: rgba(255, 163, 102, 1);"><button type="button"
										class="btn btn-xs bg-white me-1" id="searchBtnId"
										data-bs-toggle="modal" data-atype="SEARCH"
										data-bs-target="#searchActionModal"><strong>--Search--</strong></button></td>
								<td style="background-color: rgba(255, 163, 102, 1);" colspan="2"><button type="button"
										class="btn btn-xs bg-white me-1" id="firstlevelsearchBtnId"
										data-bs-toggle="modal" data-atype="FIRST_LEVEL_SEARCH"
										data-bs-target="#searchActionModal"><strong>--1st Level Search Proof--</strong></button></td>
								<td style="background-color: rgba(255, 163, 102, 1);"><button type="button"
										class="btn btn-xs bg-white me-1" id="searchProofBtnId"
										data-bs-toggle="modal" data-atype="SEARCH_PROOF"
										data-bs-target="#searchActionModal"><strong>--Search Proof--</strong></button></td>
								<td style="background-color: rgba(255, 163, 102, 1);" colspan="2"><button type="button"
										class="btn btn-xs bg-white me-1" id="searchAddlBtnId"
										data-bs-toggle="modal" data-atype="SEARCH_ADDITIONAL"
										data-bs-target="#searchActionModal"><strong>--Search Additional--</strong></button></td>
							</tr>
							<tr>
								<c:set var="exitLoop" value="false" />
								<td style="background-color: rgba(255, 163, 102, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if test="${!exitLoop}">
											<c:if
												test="${action.type == 'SEARCH' && action.status == 'START'}">
												<c:set var="startedByUser" value="${action.createdBy}" />
												<div class="text-white">${action.createdBy}</div>
												<c:set var="exitLoop" value="true" />
											</c:if>

											<c:if
												test="${action.type == 'SEARCH' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
												<div class="text-white">${action.createdBy}</div>
											</c:if>
										</c:if>
									</c:forEach>
								</td>
								<td style="background-color: rgba(255, 163, 102, 1);" colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'FIRST_LEVEL_SEARCH' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'FIRST_LEVEL_SEARCH' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(255, 163, 102, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'SEARCH_PROOF' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'SEARCH_PROOF' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(255, 163, 102, 1);" colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'SEARCH_ADDITIONAL' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'SEARCH_ADDITIONAL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
							</tr>
							<tr>
								<td style="background-color: rgba(89, 89, 194, 1);"><button type="button" class="btn btn-xs bg-white"
										id="abstId" data-bs-toggle="modal" data-atype="ABSTRACT"
										data-bs-target="#searchActionModal"><strong>--Abst--</strong></button></td>
								<td style="background-color: rgba(89, 89, 194, 1);" colspan="2"><button type="button"
										class="btn btn-xs bg-white" id="abstfirstlvlId"
										data-bs-toggle="modal" data-atype="FIRST_LEVEL_ABSTRACT"
										data-bs-target="#searchActionModal"><strong>--1st Level Abst Proof--</strong></button></td>
								<td style="background-color: rgba(89, 89, 194, 1);"><button type="button" class="btn btn-xs bg-white"
										id="abstProofId" data-bs-toggle="modal" data-atype="ABSTRACT_PROOF"
										data-bs-target="#searchActionModal"><strong>--Abst Proof--</strong></button></td>
								<td style="background-color: rgba(89, 89, 194, 1);"><button type="button" class="btn btn-xs bg-white"
										id="abstReviewId" data-bs-toggle="modal" data-atype="ABSTRACT_REVIEW"
										data-bs-target="#searchActionModal"><strong>--Abst Review--</strong></button></td>
								<td style="background-color: rgba(89, 89, 194, 1);"><button type="button" class="btn btn-xs bg-white"
										id="abstAddlId" data-bs-toggle="modal" data-atype="ABSTRACT_ADDITIONAL"
										data-bs-target="#searchActionModal"><strong>--Abst Additional--</strong></button></td>
							</tr>
							<tr>
								<td style="background-color: rgba(89, 89, 194, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'ABSTRACT' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'ABSTRACT' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(89, 89, 194, 1);" colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'FIRST_LEVEL_ABSTRACT' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'FIRST_LEVEL_ABSTRACT' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(89, 89, 194, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'ABSTRACT_PROOF' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'ABSTRACT_PROOF' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(89, 89, 194, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'ABSTRACT_REVIEW' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'ABSTRACT_REVIEW' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(89, 89, 194, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'ABSTRACT_ADDITIONAL' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'ABSTRACT_ADDITIONAL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
							</tr>
							<tr>
								<td style="background-color: rgba(205, 113, 205, 1);"><button type="button" class="btn btn-xs bg-white"
										id="taxId" data-bs-toggle="modal" data-atype="TAX_CALL"
										data-bs-target="#searchActionModal"><strong>TAX Call/Entry</strong></button></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><button type="button" class="btn btn-xs bg-white"
										id="taxDlId" data-bs-toggle="modal" data-atype="TAX_DL"
										data-bs-target="#searchActionModal"><strong>TAX DL/Entry</strong></button></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><button type="button" class="btn btn-xs bg-white"
										id="taxProofId" data-bs-toggle="modal" data-atype="TAX_PROOF_ONLINE"
										data-bs-target="#searchActionModal"><strong>TAX Proofing(Online)</strong></button></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><button type="button" class="btn btn-xs bg-white"
										id="taxProfCallId" data-bs-toggle="modal" data-atype="TAX_PROOF_CALL"
										data-bs-target="#searchActionModal"><strong>TAX Proofing(Calling)</strong></button></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><button type="button" class="btn btn-xs bg-white"
										id="taxMiscId" data-bs-toggle="modal" data-atype="TAX_MISC"
										data-bs-target="#searchActionModal"><strong>TAX Misc/Query/Copies</strong></button></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><button type="button" class="btn btn-xs bg-white"
										id="miscId" data-bs-toggle="modal" data-atype="MISCELLANEOUS"
										data-bs-target="#searchActionModal"><strong>Miscellaneous</strong></button></td>
							</tr>
							<tr>
								<td style="background-color: rgba(205, 113, 205, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'TAX_CALL' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'TAX_CALL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'TAX_DL' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'TAX_DL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'TAX_PROOF_ONLINE' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'TAX_PROOF_ONLINE' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'TAX_PROOF_CALL' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'TAX_PROOF_CALL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'TAX_MISC' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'TAX_MISC' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(205, 113, 205, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'MISCELLANEOUS' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-white">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'MISCELLANEOUS' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-white">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
							</tr>
							<tr>
								<td style="background-color: rgba(83, 158, 93, 1);"><button type="button" class="btn btn-xs bg-white"
										id="judSearchId" data-bs-toggle="modal" data-atype="JUD_SEARCH"
										data-bs-target="#searchActionModal"><strong>--JUD Search--</strong></button></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><button type="button"
										class="btn btn-xs bg-white" id="judSearchAbstProofId"
										data-bs-toggle="modal" data-atype="JUD_SEARCH_ABST_PROOF"
										data-bs-target="#searchActionModal"><strong>--JUD Search/Abst Proof--</strong></button></td>
								<td style="background-color: rgba(83, 158, 93, 1);"><button type="button" class="btn btn-xs bg-white"
										id="judAbstId" data-bs-toggle="modal"  data-atype="JUD_ABSTRACT"
										data-bs-target="#searchActionModal"><strong>--JUD Abst--</strong></button></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><button type="button"
										class="btn btn-xs bg-white" id="judPiCjScId"
										data-bs-toggle="modal" data-atype="JUD_PI_CJ_SC_TL"
										data-bs-target="#searchActionModal"><strong>--JUD(PI/CJ/SC/TL) Order--</strong></button></td>
							</tr>
							<tr>
								<td style="background-color: rgba(83, 158, 93, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_SEARCH' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_SEARCH' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_SEARCH_ABST_PROOF' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_SEARCH_ABST_PROOF' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(83, 158, 93, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_ABSTRACT' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if> 

										<c:if
											test="${action.type == 'JUD_ABSTRACT' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_PI_CJ_SC_TL' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_PI_CJ_SC_TL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach>
								</td>
							</tr>
							<tr>
								<td style="background-color: rgba(83, 158, 93, 1);"><button type="button" class="btn btn-xs bg-white"
										id="judPiCjScRcvdId" data-bs-toggle="modal" data-atype="JUD_PI_CJ_SC_TL_RCVD"
										data-bs-target="#searchActionModal"><strong>--JUD(PI/CJ/SC/TL) Rcvd/Entry--</strong></button></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><button type="button"
										class="btn btn-xs bg-white" id="judCopiesId"
										data-bs-toggle="modal" data-atype="JUD_COPIES"
										 data-bs-target="#searchActionModal"><strong>--JUD Copies Ordering--</strong></button></td>
								<td style="background-color: rgba(83, 158, 93, 1);"><button type="button" class="btn btn-xs bg-white"
										id="judCopiesRcvdId" data-bs-toggle="modal" data-atype="JUD_COPIES_RCVD"
										data-bs-target="#searchActionModal"><strong>--JUD Copies Rcvd/Completed--</strong></button></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><button type="button"
										class="btn btn-xs bg-white" id="judMiscId"
										data-bs-toggle="modal" data-atype="JUD_MISCELLANEOUS"
										data-bs-target="#searchActionModal"><strong>--JUD Misc--</strong></button></td>
							</tr>
							<tr>
								<td style="background-color: rgba(83, 158, 93, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_PI_CJ_SC_TL_RCVD' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_PI_CJ_SC_TL_RCVD' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_COPIES' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_COPIES' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(83, 158, 93, 1);"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_COPIES_RCVD' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_COPIES_RCVD' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach></td>
								<td style="background-color: rgba(83, 158, 93, 1);"colspan="2"><c:forEach var="action"
										items="${order.orderUserActions}">
										<c:if
											test="${action.type == 'JUD_MISCELLANEOUS' && action.status == 'START'}">
											<c:set var="startedByUser" value="${action.createdBy}" />
											<div class="text-danger">${action.createdBy}</div>
										</c:if>

										<c:if
											test="${action.type == 'JUD_MISCELLANEOUS' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
											<div class="text-danger">${action.createdBy}</div>
										</c:if>
									</c:forEach>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>

			<!-- Special Requirements section-->
			<div class="container-fluid border border-dark p-2 mt-1">
				<div class="card mt-1">
					<div class="card-header bg-secondary bg-opacity-25 fw-bold d-flex justify-content-center align-items-center">
						Special Requirements</div>
					<div class="card-body">
						<table
							class="table table-sm table-responsive table-striped table-bordered text-center">
							<thead class="table-primary">
								<tr>
									<th>Sl. No</th>
									<th>Special Requirement</th>
									<th>Created By/Date & Time</th>
									<th>Modified By/Date & Time</th>
									<sec:authorize access="hasRole('MANAGER')">
										<th>Action</th>
									</sec:authorize>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="req" items="${order.orderSplRequirements}"
									varStatus="status">
									<tr>
										<td>${status.index+1}</td>
										<td class="text-danger">${req.content}</td>
										<td>${req.createdBy}( <fmt:formatDate
												value="${req.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" />)
										</td>
										<td>${req.modifiedBy}( <fmt:formatDate
												value="${req.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss" />)
										</td>
										<sec:authorize access="hasRole('MANAGER')">
											<td>
												<button type="button" class="btn btn-xs btn-outline-success" title="Edit User"
													data-bs-toggle="modal" data-bs-target="#updateSplReqModal"
													data-content="${req.content}" data-id="${req.id}">
													<img
														src="${pageContext.request.contextPath}/resources/images/pencil-square.svg"
														class="edit-del-img">
												</button>
											<!-- </td>
											<td> -->
												<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User"
													data-bs-toggle="modal" data-bs-target="#deleteSplReqModal"
													data-id="${req.id}">
													<img
														src="${pageContext.request.contextPath}/resources/images/delete.svg"
														class="edit-del-img">
												</button>
											</td>
										</sec:authorize>
									</tr>
								</c:forEach>
							</tbody>
						</table>
						<sec:authorize access="hasRole('MANAGER')">
							<div class="d-flex justify-content-end">
								<button type="button" class="btn btn-xs btn-warning "
									data-bs-toggle="modal" data-bs-target="#updateSplReqModal">Create Spl Requirement</button>
							</div>
						</sec:authorize>
					</div>
				</div>
			</div>


			<!-- Section 7: Query Involvement Details -->
			<div class="container-fluid border border-dark p-2 mt-1">
				<div class="card">
					<div
						class="card-header bg-secondary bg-opacity-25 fw-bold d-flex justify-content-center align-items-center">
						<span>Query Involvement Details</span>
					</div>
					<div class="card-body">
						<table
							class="table table-sm table-responsive table-striped table-bordered text-center">
							<thead class="table-primary">
								<tr>
									<th>Sl.No</th>
									<th>Query Description</th>
									<th>Query Type</th>
									<th>Created By/Date & Time</th>
									<th>Modified By/Date & Time</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody>
								<c:set var="counter" value="1" />
								<c:forEach var="queryInv" items="${order.orderQueryInvDtls}">
									<tr>
										<td>${counter}</td>
										<td>${queryInv.queryDesc}</td>
										<td>${queryInv.queryType}</td>
										<td>${queryInv.createdBy}(<fmt:formatDate value="${queryInv.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" />)</td>
										<td>${queryInv.modifiedBy}(<fmt:formatDate value="${queryInv.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss" />)</td>
										<td>
											<button type="button" class="btn btn-xs btn-outline-success" title="Edit User" 
											     data-bs-toggle="modal" data-bs-target="#updateQueryInvModal"
												 data-querydesc="${queryInv.queryDesc}"
												 data-querytype="${queryInv.queryType}"
												 data-id="${queryInv.id}">
												 <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
											</button>
										<!-- </td>
										<td> -->
											<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User"
												data-bs-toggle="modal" data-bs-target="#deleteQueryInvModal"
												data-id="${queryInv.id}">
												<img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
											</button>
										</td>
									</tr>
									<c:set var="counter" value="${counter + 1}" />
								</c:forEach>
							</tbody>
						</table>
						<div class="float-end mt-1">
							<button type="button" class="btn btn-xs btn-warning"
								data-bs-toggle="modal" data-bs-target="#updateQueryInvModal">Add QI Comment</button>
						</div>
					</div>
				</div>
			</div>

			<!-- Section 11: Comments Section-->
			<div class="container-fluid border border-dark p-2 mt-1">
				<table class="table table-sm table-bordered mt-1" id="commentsTable">
					<thead class="table-secondary">
						<tr>
							<th colspan="4">Comments </th>
							<sec:authorize access="hasRole('MANAGER')">
								<th>Action</th>
							</sec:authorize>
						</tr>
					</thead>
					<tbody>
						
						<c:forEach var="comment" items="${allComments}" varStatus="status">
	                        <tr>
	                            <!-- Serial Number -->
	                            <td style="white-space: normal; background-color: #e7f3ff;"
	                                class="comment-block"
	                                data-actiontype="${comment.actionType}">${status.index + 1}</td>
	                            
	                            <!-- Comment Content -->
	                            <td style="width: 79%; background-color: #e7f3ff; white-space: pre-wrap;"
	                                class="${comment.clientMessage ? 'bg-danger bg-opacity-75' : comment.closingComment ? 'bg-success bg-opacity-75' : 'fw-bold comment-block'}"
	                                data-actiontype="${comment.actionType}">${comment.content}</td>
	                            
	                            <!-- Created By -->
	                            <td style="white-space: normal; background-color: #e7f3ff;"
	                                class="comment-block"
	                                data-actiontype="${comment.actionType}">${comment.createdBy}</td>
	                            
	                            <!-- Created Date -->
	                            <td style="white-space: normal; background-color: #e7f3ff;"
	                                class="comment-block"
	                                data-actiontype="${comment.actionType}"><fmt:formatDate value="${comment.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" /></td>
	                            
	                            <!-- Edit Button (Only for Order Comments) -->
	                            <sec:authorize access="hasRole('MANAGER')">
	                                <td style="white-space: normal; background-color: #e7f3ff;">
                                        <button type="button" 
                                                class="btn btn-xs btn-outline-success" title="Edit User"
                                                data-bs-toggle="modal" 
                                                data-bs-target="#updateCommentsModal"
                                                data-comments="${comment.content}"
                                                data-id="${comment.id}">
                                            <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
                                        </button>
	                                <!-- </td>
	                                
	                                Delete Button (Only for Order Comments)
	                                <td style="white-space: normal; background-color: #e7f3ff;"> -->
	                                    <c:if test="${comment.orderComment}">
	                                        <button type="button" 
	                                                class="btn btn-xs btn-outline-danger" title="Delete User" 
	                                                data-bs-toggle="modal" 
	                                                data-bs-target="#deleteCommentsModal"
	                                                data-id="${comment.id}">
	                                            <img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
	                                        </button>
	                                    </c:if>
	                                </td>
	                            </sec:authorize>
	                        </tr>
	                    </c:forEach>
					</tbody>
				</table>
				<div class="d-flex justify-content-end">
					<button type="button" class="btn btn-xs btn-warning float-end"
						data-bs-toggle="modal" data-bs-target="#updateCommentsModal">Add Comments</button>
				</div>
			</div>

			<!-- Section 8: Task Details (sequence is modified)-->
			<div class="container-fluid border border-dark p-2 mt-1">
				<div class="card">
					<div
						class="card-header bg-secondary bg-opacity-25 text-center fw-bold d-flex justify-content-center align-items-center">
						<span>Task Details</span>
					</div>
					<div class="card-body">
						<table
							class="table table-striped table-responsive table-sm table-bordered text-center">
							<thead class="table-primary">
								<tr>
									<th>Sl.No</th>
									<th>Task Description</th>
									<th>Category</th>
									<th>Status</th>
									<th>Created By/Date & Time</th>
									<th>Completed By/Date & Time</th>
									<th>Action</th>
									<%-- <sec:authorize access="hasRole('MANAGER')">
										<th>Delete</th>
									</sec:authorize> --%>
								</tr>
							</thead>
							<tbody>
								<c:set var="counter" value="1" />
								<c:forEach var="task" items="${order.orderTaskDtls}">
									<tr>
										<td>${counter}</td>
										<td>${task.taskDesc}</td>
										<td>${task.category}</td>
										<c:choose>
									        <c:when test="${task.status == 'Close'}">
									            <td class="bg-success bg-opacity-75">${task.status}</td>
									        </c:when>
									        <c:otherwise>
									            <td class="bg-danger bg-opacity-75">${task.status}</td>
									        </c:otherwise>
									    </c:choose>
										<td>${task.createdBy}( <fmt:formatDate value="${task.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" />) </td>
										<td>
											<c:if test="${task.completedBy != null}">
												${task.completedBy}( <fmt:formatDate value="${task.completedTs}" pattern="MM/dd/yyyy HH:mm:ss" />)
											</c:if>
										<td>
											<button type="button" class="btn btn-xs btn-outline-success" title="Edit User"
												 data-bs-toggle="modal" data-bs-target="#updateTaskDtlsModal"
												 data-taskdesc="${task.taskDesc}"
												 data-category="${task.category}"
												 data-status="${task.status}"
												 data-completeddesc="${task.completedDesc}"
												 data-id="${task.id}">
												 <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
											</button>
										<!-- </td> -->
										<sec:authorize access="hasRole('MANAGER')">
											<!-- <td> -->
												<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User" 
													data-bs-toggle="modal" data-bs-target="#deleteTaskDtlsModal"
													data-id="${task.id}">
													<img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
												</button>
										</sec:authorize>
										</td>
									</tr>
									<c:set var="counter" value="${counter + 1}" />
								</c:forEach>
							</tbody>
						</table>
						<div class="d-flex justify-content-end">
							<button type="button" class="btn btn-xs btn-warning"
								data-bs-toggle="modal" data-bs-target="#updateTaskDtlsModal">Create Task</button>
						</div>
					</div>
				</div>
			</div>


			<!-- Section 12: File Path -->
			<div class="container-fluid border border-dark p-2 mt-1">
			    <div class="copy-container">
			         <!-- File Path Input -->
			        <label for="filePath" class="form-label">File Path:</label>
			        <form:input type="text" path="filePath" id="filePath"  style="width: 80%;"
			            class="form-control form-control-sm"  placeholder="Enter a File URL" />
			
			        <!-- Open File Button -->
			        <a href="${order.filePath}" target="_blank" class="btn btn-xs btn-primary ms-2">
			            <i class="fas fa-folder-open"></i>
			        </a> 
			        <button type="button" onclick="copyToClipboard()" class="btn btn-xs btn-secondary ms-2">
			            <i class="fas fa-copy"></i>
			        </button>
			        
			       <!--  <button id="folder-icon" class="btn btn-xs btn-secondary ms-2">
			        	<i class="fas fa-folder-open"></i>
			        </button>
			        <button type="button" onclick="copyToClipboard()" class="btn btn-xs btn-secondary ms-2">      Copy Button
			            <i class="fas fa-copy"></i>
			        </button>
			          Folder Picker (hidden file input)
					<input type="file" id="folderInput" webkitdirectory directory multiple />
					<ul id="fileList"></ul> -->
			    </div>
			</div>

			<!-- Section 13: Notes -->
			<div class="container-fluid border border-dark p-2 mt-1">
				<label for="note" class="form-label">Vendor Comments:</label>
				<form:textarea class="form-control form-control-sm" path="notes" rows="3" />
			</div>


			<!-- Section 14: Invoice Section -->
			<sec:authorize access="hasAnyRole('MANAGER', 'ADMIN')">
				<div class="container-fluid border border-dark p-2 mt-1">
					<div class="card">
						<div class="card-header bg-secondary bg-opacity-25 fw-bold d-flex justify-content-between align-items-center">
							 <div class="flex-grow-1 text-center">
						        <span class="fw-bold">Invoice Details</span>
						    </div> 
							<div class="justify-content-end">
								<c:if test="${not empty order.orderInvoice}">
									<a href="${pageContext.request.contextPath}/orders/invoice/${orderId}/download"
										class="btn btn-xs btn-warning">Download</a>
								</c:if>
								<a href="${pageContext.request.contextPath}/orders/invoice/${orderId}"
									class="btn btn-xs btn-warning">Update</a>
							</div>
						</div>
						<div class="card-body">
							<table class="table table-sm table-bordered text-center table-responsive">
								<thead class="table-primary">
									<tr>
										<th>Cust Ref No</th>
										<th>Received Date</th>
										<th>Due Date</th>
										<th>Sent Date</th>
										<th>Invoice Attached</th>
										<th>Payment Status</th>
										<th>Tot Addl Cost</th>
										<th>Fee Approvals</th>
										<th>Exemptions</th>
										<th>Search Cost</th>
										<th>Copies Cost</th>
										<th>Tot Charges</th>
									</tr>
								</thead>
								<tbody>
									<c:if test="${order.orderInvoice != null}">
										<tr>
											<td>${order.custRefNo}</td>
											<td><fmt:formatDate value="${order.receivedDt}"
													pattern="MM/dd/yyyy" /></td>
											<td><fmt:formatDate value="${order.dueDt}"
													pattern="MM/dd/yyyy" /></td>
											<td><fmt:formatDate value="${order.sentDt}"
													pattern="MM/dd/yyyy" /></td>
											<td><c:choose>
													<c:when test="${order.orderInvoice.invAttached == false}">
																						No</c:when>
													<c:otherwise>Yes</c:otherwise>
												</c:choose></td>
											<td>${order.orderInvoice.payStatus}</td>
											<td>$${order.orderInvoice.totAddlCost}</td>
											<td>$${order.orderInvoice.feeApproval}</td>
											<td><c:choose>
													<c:when test="${order.orderInvoice.exemptions == false}">
																						No</c:when>
													<c:otherwise>Yes</c:otherwise>
												</c:choose></td>
											<td>$${order.orderInvoice.searchCost}</td>
											<td>$${order.orderInvoice.otherCost}</td>
											<td>$${order.orderInvoice.totChg}</td>
										</tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</div>
				</div>

				<div class="container-fluid border border-dark p-2 mt-1">
					<table class="table table-sm table-bordered mt-3" id="invoiceCommentsTable">
						<thead class="table-primary">
							<tr>
								<th colspan="4">Invoice Comments</th>
								<th>Action</th>
							</tr>
						</thead>
						<tbody>
							<c:set var="counter" value="1" />
							<c:forEach var="comment" items="${order.orderInvoice.invoiceComments}">
								<tr>
									<td style="white-space: normal; background-color: #e7f3ff;">${counter}</td>
									<td style="width: 79%; white-space: pre-wrap;
										background-color: #e7f3ff;">${comment.comments}</td>
									
									<%-- <td style="width: 79%; background-color: #e7f3ff; white-space: pre-wrap;"
						        	class="comment-block fw-bold" 
						        	data-actiontype="${comment.actionType}"
						        	>${comment.comments}</td> --%>
										
									<td style="white-space: normal; background-color: #e7f3ff;">${comment.createdBy} </td>
									<td style="white-space: normal; background-color: #e7f3ff;">
										<fmt:formatDate value="${comment.createdTs}" pattern="MM/dd/yyyy HH:mm:ss" /> 
									</td>
									<td style="white-space: normal; background-color: #e7f3ff;">
										<button type="button" class="btn btn-xs btn-outline-success" title="Edit User"
											 data-bs-toggle="modal" data-bs-target="#updateInvCommentsModal"
											 data-comments="${comment.comments}"
											 data-id="${comment.id}">
											 <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" class="edit-del-img">
										</button>
									<!-- </td>
									
									<td style="white-space: normal; background-color: #e7f3ff;"> -->
										<button type="button" class="btn btn-xs btn-outline-danger" title="Delete User"
											data-bs-toggle="modal" data-bs-target="#deleteInvCommentsModal"
											data-id="${comment.id}">
											<img src="${pageContext.request.contextPath}/resources/images/delete.svg" class="edit-del-img">
										</button>
									</td>
								</tr>
								<c:set var="counter" value="${counter + 1}" />
							</c:forEach>
						</tbody>
					</table>
					<c:if test="${order.orderInvoice != null}">
						<div class="d-flex justify-content-end">
							<button class="btn btn-xs btn-warning float-end" type="button"
									data-bs-toggle="modal" data-bs-target="#updateInvCommentsModal">Add Inv Comments</button>
						</div>
					</c:if>
				</div>
			</sec:authorize>

			<!-- Save Button (Bottom) -->
			<div class="container-fluid d-flex justify-content-between align-items-center mt-2">
			    <span class="mx-auto" style="color: #C71585;">${order.propertyType}</span>
			    <button class="btn btn-sm btn-success">Save</button>
			</div>

		</form:form>


		

		<!-- Section 10: Search section Modal -->
		<div class="modal modal-xl fade" id="searchActionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/${orderId}/action" method="post" modelAttribute="userAction">
					<form:hidden id="actionStat" path="status"  />
					<form:hidden id="actionType" path="type"  />
					
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title">Process Order</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							<div id="userActionModalBody">
								<!-- buttons will be added dynamically here -->
							</div>
							<table class="table table-sm table-striped mt-2">
								<thead class="table-primary">
									<tr>
										<th>No</th>
										<th>Status Description</th>
										<th>Done By</th>
										<th>Date Time</th>
									</tr>
								</thead>
								<tbody id="modalTableBody">
									<!-- body will be added dynamically -->
								</tbody>
							</table>
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Close</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>
		
       <!-- Update Special Requirement Modal-->
       <div class="modal modal-xl fade" id="updateSplReqModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
           <div class="modal-dialog">
              <form:form action="/order-management/orders/updateOrderSplRequirement/${order.id}" method="post" modelAttribute="orderSplReq">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Update Special Requirement</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-10">
                                <label class="form-label">Content*</label>
                                <form:textarea rows="3" id="reqContent" class="form-control form-control-sm" path="content" required="true"/>
                                <form:hidden id="splReqIdInput"  path="id"/>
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
	  	    
	  	<!-- SPl Requirement Delete Confirmation Modal -->
		<div class="modal fade" id="deleteSplReqModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/deleteSplRequirement/${order.id}" method="post" modelAttribute="orderSplDelReq">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delSplReqIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>
		
		<!-- Update Order Comments Modal-->
       <div class="modal modal-xl fade" id="updateCommentsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
           <div class="modal-dialog">
              <form:form action="/order-management/orders/${order.id}/updateOrderComments" method="post" modelAttribute="orderComments">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Update Comments</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-10">
                                <label class="form-label">Comments*</label>
                                <form:textarea rows="3" id="comments" class="form-control form-control-sm" path="comments" required="true"/>
                                <form:hidden id="commentsIdInput"  path="id"/>
                                <form:hidden path="actionType" value="${actionType}"/>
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
  	    
  	    
  	    <!-- Order Comments Delete Confirmation Modal -->
		<div class="modal fade" id="deleteCommentsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/${order.id}/deleteOrderComments" method="post" modelAttribute="orderComments">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delCommentsIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>
		
		<!-- Update Invoice Comments Modal-->
       <div class="modal modal-xl fade" id="updateInvCommentsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
           <div class="modal-dialog">
              <form:form action="/order-management/orders/invoice/${order.id}/updateOrderInvoiceComments" method="post" modelAttribute="orderInvoiceComments">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Update Invoice Comments</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-10">
                                <label class="form-label">Comments*</label>
                                <form:textarea rows="3" id="invComments" class="form-control form-control-sm" path="comments" required="true"/>
                                <form:hidden id="invCommentsIdInput"  path="id"/>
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
  	    
  	    <!-- Invoice Comments Delete Modal -->
		<div class="modal fade" id="deleteInvCommentsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/invoice/${order.id}/deleteOrderInvoiceComments" method="post" modelAttribute="orderInvoiceComments">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delInvCommentsIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>
  	    
		
	   <!-- Update PIP Details Modal-->
       <div class="modal modal-xl fade" id="updatePipDtlsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
           <div class="modal-dialog">
              <form:form action="/order-management/orders/updateOrderPIPDtls/${order.id}" method="post" modelAttribute="orderPipDtls">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">PIP Dtls</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-sm-4">
                                <label class="form-label">Pip Issue Type*:</label>
                                <form:input id="issueType" class="form-control form-control-sm" path="issueType" required="true"/>
                                <form:hidden id="pipIdInput"  path="id"/>
                            </div>
                            <div class="col-sm-4">
                                <label class="form-label">Subject:</label>
                                <form:input id="subject" class="form-control form-control-sm" path="subject" required="true"/>
                            </div>
                            <div class="col-sm-2">
                                <label class="form-label">Status*:</label>
									<form:select id="pipStatus" class="form-select form-select-sm" path="status">
										<form:option value="">Select</form:option>
										<form:option value="Open">Open</form:option>
										<form:option value="Close">Close</form:option>
									</form:select>
								</div>
                        </div>
                        <div class="row mt-2">
                            <div class="col-sm-4">
                                <label class="form-label">Message From Client</label>
                                <form:textarea rows="3" id="msgFromClient" class="form-control form-control-sm" path="msgFromClient" />
                            </div>
                            <div class="col-sm-4">
                                <label class="form-label">Closing Comments</label>
                                <form:textarea rows="3" id="closingComments" class="form-control form-control-sm" path="closingComments"/>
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
	  	    
	  	<!-- PIP Delete Confirmation Modal -->
		<div class="modal fade" id="deletePipDtlsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/deleteOrderPIPDtls/${order.id}" method="post" modelAttribute="orderDelPipDtls">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delPipDtlsIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>
		
       <!-- Update Query Involvement Modal-->
       <div class="modal modal-xl fade" id="updateQueryInvModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
           <div class="modal-dialog">
              <form:form action="/order-management/orders/updateOrderQueryInvDtls/${order.id}" method="post" modelAttribute="orderQueryInvDtls">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Query Involvement Details</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-6">
                                <label class="form-label">Query Description*:</label>
                                <form:textarea rows="3" id="queryDesc" class="form-control form-control-sm" path="queryDesc" required="true"/>
                                <form:hidden id="queryInvIdInput"  path="id"/>
                            </div>
                             <div class="col-4">
                                <label class="form-label">Query Type:</label>
                                <form:input id="queryType" class="form-control form-control-sm" path="queryType" required="true"/>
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
	  	    
	  	<!-- Query Involvement Delete Confirmation Modal -->
		<div class="modal fade" id="deleteQueryInvModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/deleteOrderQueryInvDtls/${order.id}" method="post" modelAttribute="orderQueryInvDelDtls">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delQueryInvIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>
		
		
	   <!-- Update Task Details Modal-->
       <div class="modal modal-xl fade" id="updateTaskDtlsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
           <div class="modal-dialog">
              <form:form action="/order-management/orders/updateOrderTaskDtls/${order.id}" method="post" modelAttribute="orderTaskDtls">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel">Task Details</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-sm-4">
                                <label class="form-label">Task Description*:</label>
                                <form:textarea row="2" id="taskDesc" class="form-control form-control-sm" path="taskDesc" required="true"/>
                                <form:hidden id="taskIdInput"  path="id"/>
                            </div>
                            <div class="col-sm-4">
                                <label class="form-label">Category*:</label>
                                <form:input id="category" class="form-control form-control-sm" path="category" required="true"/>
                            </div>
                            <div class="col-sm-2">
                               <label class="form-label">Status*:</label>
								<form:select id="taskStatus" class="form-select form-select-sm" path="status" required="true">
									<form:option value="">Select</form:option>
									<form:option value="Open">Open</form:option>
									<form:option value="Close">Close</form:option>
								</form:select>
							</div>
                        </div>
                        <div class="row mt-2">
                            <div class="col-sm-4">
                                <label class="form-label">Completed Description:</label>
                                <form:textarea row="2" id="taskCompletedDesc" class="form-control form-control-sm" path="completedDesc"/>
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
	  	    
	  	<!-- Task Delete Confirmation Modal -->
		<div class="modal fade" id="deleteTaskDtlsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/deleteOrderTaskDtls/${order.id}" method="post" modelAttribute="orderDelTaskDtls">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delTaskDtlsIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>		
		
		<!-- Add CE Modal -->
		<div class="modal modal-xl fade" id="addCeModal" tabindex="-1"
			aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<div class="modal-content">
					<form:form action="/order-management/orders/${orderId}/saveCEDtls" method="post" modelAttribute="ceDtls">
						<div class="modal-header">
							<h5 class="modal-title w-100 text-center">Add New CE Form</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal"
								aria-label="Close"></button>
						</div>
						<div class="modal-body">
							<div class="container-fluid">
								<div class="row mb-2">
									<div class="col-4">
										Our Ref No:<input id="ceOrderRefNo" type="text" class="form-control" value="${order.orderRefNo}" readonly="readonly" />
									</div>
									<div class="col-4">
										LA Name:
										<form:input id="ceLaName" type="text" class="form-control" path="laName" />
										<form:hidden id="ceId" path="id" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-4">
										Client Order Type: <input type="text" class="form-control" value="${order.orderType}" readonly="readonly"  />
									</div>
									<div class="col-4">
										Product Type:
										<form:select id="ceProductType" class="form-select" path="productType">
											<option value="">Select Product Type</option>
											<option>ALACRITY ABSTRACT AND RESEARCH LLC</option>
											<option>Judgment Lien Search</option>
											<option>Document Retrieval</option>
											<option>Mechanical Lien Search</option>
											<option>Fore Closure Search</option>
											<option>Current Owner Search</option>
											<option>Two Owner Search</option>
											<option>30 Year Search</option>
											<option>40 Year Search</option>
											<option>40 Years Full Search</option>
											<option>Full Search</option>
											<option>Tax Certificate Search</option>
											<option>Closing Update Search</option>
											<option>Bankruptcy Search</option>
											<option>Deed Search</option>
											<option>Mortgage Search</option>
											<option>Property Report Search</option>
											<option>Estate Search</option>
											<option>Tide land Search/Litigation Search/SC and CJ Search</option>
											<option>Tax Search</option>
											<option>Assignment Search</option>
										</form:select>
									</div>
									<div class="col-4">
										LA Order Type: <form:input id="ceLaOrderType" type="text" class="form-control" path="laOrderType" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-4">
										Borrower Name:<input type="text" class="form-control" value="${order.borrowerName}" readonly="readonly" />
									</div>
									<div class="col-4">
										Parcel ID: <input type="text" class="form-control" value="${order.parcelId}" readonly="readonly" />
									</div>
									<div class="col-4">
										Buyer Name: <input type="text" class="form-control" value="${order.buyerName}" readonly="readonly" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-4">
										Township:<form:input type="text" class="form-control" path="townShip" />
									</div>
									<div class="col-4">
										Address 1: <textarea  class="form-control" readonly="readonly">${order.address}</textarea>
									</div>
									<div class="col-4 my-4">
										No Address:<form:checkbox class="form-check-input" path="noAddr" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-3">
										City:<input type="text" class="form-control" value="${order.city}" readonly="readonly" />
									</div>
									<div class="col-3">
										State: <input type="text" class="form-control" value="${order.stateName}" readonly="readonly" />
									</div>
									<div class="col-3">
										Zipcode:<input type="text" class="form-control" value="${order.zipCode}" readonly="readonly" />
									</div>
									<div class="col-3">
										County:<input type="text" class="form-control" value="${order.countyName}" readonly="readonly" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-2">
										Query Email ID: <form:input id="ceQueryEmailId" type="text" class="form-control" path="queryEmailId" />
									</div>
									<div class="col-2 my-4">
										<form:checkbox id="ceRushCheckbox" class="form-check-input" path="rush" />
                                        Rush
									</div>	
									<div class="col-2">
										Status:
										<form:select class="form-select form-select-sm" id="ceStatus" path="status">
			                                <option value="OPEN">Open</option>
			                                <option value="CLOSE">Close</option>
			                            </form:select>
									</div>
									<div class="col-2">
										Need Date: <form:input id="ceNeedDt" type="date" class="form-control" path="needDt" />
									</div>
									<div class="col-2">
										Received Date: <form:input id="ceRcvDt" type="date" class="form-control" path="rcvDt" />
									</div>
									<div class="col-2">
										Amount: <form:input type="number" id="ceAmt"  class="form-control" path="amt" />
									</div>
								</div>
								<div class="row mb-2">
									<div class="col-12">
										Requirement: <form:textarea style="height: 200px;" id="ceSplReq" class="form-control" path="splRequirement" />
										
										<!-- show RUSH in bold after requirement field if rush checkbox is selected -->
										<div id="ceSplReqRushWrapper" class="mt-2">
											<span id="ceSplReqRushText" class="fw-bold text-danger" style="display:none;">RUSH</span>
										</div>
									</div>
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
		
		<!-- CE Delete Confirmation Modal -->
		<div class="modal fade" id="deleteCeModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
			<div class="modal-dialog">
				<form:form action="/order-management/orders/${order.id}/deleteCEDtls" method="post" modelAttribute="ceDtls">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title text-danger">Confirm Deletion</h5>
							<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
						</div>
						<div class="modal-body">
							Are you sure you want to delete this item? This action cannot be undone.
							<form:hidden id="delCeDtlsIdInput" path="id" />
						</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">Cancel</button>
							<button class="btn btn-xs btn-danger">Delete</button>
						</div>
					</div>
				</form:form>
			</div>
		</div>	
		
		
		<!-- View State and County CE Modal -->
	   <div class="modal modal-xl fade" id="viewCEsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
          <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-person-badge me-2"></i>
                        <span id="modalTitle">View CE</span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
				<div class="modal-body">
					<table class="table table-sm table-responsive table-striped table-bordered">
						<thead>
							<tr>
								<th width="3%">Sl. No</th>
								<th width="15%">CE Name</th>
								<th width="5%">Current Owner</th>
								<th width="5%">Two Owner</th>
								<th width="5%">FC Report</th>
								<th width="5%">20 YRS</th>
								<th width="5%">30 YRS</th>
								<th width="5%">40 YRS FS</th>
								<th width="5%">50 YRS</th>
								<th width="5%">60 YRS</th>
								<th width="5%">Full</th>
								<th width="5%">Closing Update</th>
								<th width="5%">Taxes</th>
								<th width="5%">Judgment/Probate</th>
								<th width="5%">DOC Retrieval</th>
								<th width="3%">Copy Cost</th>
								<th width="8%">E&O Date</th>
								<th width="3%">Orders</th>                                    
								<th width="3%">Priority</th>
							</tr>
						</thead>
						<tbody>
							<c:choose>
								<c:when test="${empty ceList}">
									<tr>
										<td colspan="12" class="text-center py-4">
											<i class="bi bi-inbox" style="font-size: 2rem; color: #ccc;"></i>
											<p class="text-muted mt-2 mb-0">No CE records found</p>
										</td>
									</tr>
								</c:when>
								<c:otherwise>
									<c:forEach var="ce" items="${ceList}" varStatus="status">
										<tr>
											<td>${status.index + 1}</td>
											<td><strong>${ce.ceName}</strong></td>
											<td>${ce.costCurrentOwner}</td>
											<td>${ce.costTwoOwner}</td>
											<td>${ce.costFcReport}</td>
											<td>${ce.cost20Yrs}</td>
											<td>${ce.cost30Yrs}</td>
											<td>${ce.cost40YrsFs}</td>
											<td>${ce.cost50Yrs}</td>
											<td>${ce.cost60Yrs}</td>
											<td>${ce.costFull}</td>
											<td>${ce.costClosingUpdate}</td>
											<td>${ce.costTaxes}</td>
											<td>${ce.costJudgmentProbate}</td>
											<td>${ce.costDocRetrieval}</td>
											<td>${ce.costCopyCost}</td>
											<td>${ce.formattedEoDate}</td>
											<td>${ce.numberOfOrders}</td>
											<td>${ce.priority}</td>
										</tr>
									</c:forEach>
								</c:otherwise>
							</c:choose>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	  </div>	
		
		<!-- Arrow Button -->
		<a href="#" id="scrollToTop" class="btn btn-primary position-fixed bottom-0 end-0 m-3 rounded-circle" style="display: none; width: 40px; height: 40px; text-align: center;">
		    <i class="fas fa-arrow-up" style="line-height: 40px; font-size: 20px;"></i>
		</a>
		
	</div>

	<%@ include file="/WEB-INF/includes/footer.jsp"%>


	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

	<script>

		/* const formattedDate = now1.toISOString().slice(0, 19).replace('T', ' '); */
		const loggedInUser = document.getElementById('loggedInUser').value;

		const now = new Date();
		const pad = (n) => (n < 10 ? '0' + n : n);
		const year = now.getFullYear();
		const month = pad(now.getMonth() + 1); // Months are zero-based    
		const day = pad(now.getDate());
		const hours = pad(now.getHours());
		const minutes = pad(now.getMinutes());
		const seconds = pad(now.getSeconds());

		/* const formattedDate = year+'-'+month+'-'+day+ ' '+hours+":"+minutes+":"+seconds; */
		const formattedDate = month + '/' + day + '/' + year + ' ' + hours + ":" + minutes + ":" + seconds;
		console.log("Today's Date: " + formattedDate);
		
		 const actionTypeColorMap = {
		    "SEARCH": "rgba(210, 105, 30, 1)",
		    "FIRST_LEVEL_SEARCH": "rgba(210, 105, 30, 1)",
		    "SEARCH_PROOF": "rgba(210, 105, 30, 1)",
		    "SEARCH_ADDITIONAL": "rgba(210, 105, 30, 1)",

		    "ABSTRACT": "rgba(0, 0, 170,1)",
		    "FIRST_LEVEL_ABSTRACT": "rgba(0, 0, 170, 1)",
		    "ABSTRACT_PROOF": "rgba(0, 0, 170, 1)",
		    "ABSTRACT_REVIEW": "rgba(0, 0, 170, 1)",
		    "ABSTRACT_ADDITIONAL": "rgba(0, 0, 170, 1)",

		    "TAX_CALL": "rgba(128, 0, 128, 1)",
		    "TAX_DL": "rgba(128, 0, 128, 1)",
		    "TAX_PROOF_ONLINE": "rgba(128, 0, 128, 1)",
		    "TAX_PROOF_CALL": "rgba(128, 0, 128, 1)",
		    "TAX_MISC": "rgba(128, 0, 128, 1)",
		    "MISCELLANEOUS": "rgba(128, 0, 128, 1)",

		    "JUD_SEARCH": "rgba(0, 58,0, 1)",
		    "JUD_SEARCH_ABST_PROOF": "rgba(0, 58,0, 1)",
		    "JUD_ABSTRACT": "rgba(0, 58,0, 1)",
		    "JUD_PI_CJ_SC_TL": "rgba(0, 58,0, 1)",
		    "JUD_PI_CJ_SC_TL_RCVD": "rgba(0, 58,0, 1)",
		    "JUD_COPIES": "rgba(0, 58,0, 1)",
		    "JUD_COPIES_RCVD": "rgba(0, 58,0, 1)",
		    "JUD_MISCELLANEOUS": "rgba(0, 58,0, 1)"
		  };

		 $(document).ready(function () {
			    $(".comment-block").each(function () {
			      const actionType = $(this).data("actiontype");
			      const colorClass = actionTypeColorMap[actionType];
			     
			      if (colorClass) {
			    	  $(this).css("color", colorClass);
			      }
			    });
			});

		document.addEventListener("DOMContentLoaded", function () {
			
			const scrollToTopButton = document.getElementById("scrollToTop");

	        // Show the button when scrolling down
	        window.addEventListener("scroll", function () {
	            if (window.scrollY > 200) {
	                scrollToTopButton.style.display = "block";
	            } else {
	                scrollToTopButton.style.display = "none";
	            }
	        });

	        // Scroll to the top when the button is clicked
	        scrollToTopButton.addEventListener("click", function (e) {
	            e.preventDefault();
	            window.scrollTo({ top: 0, behavior: "smooth" });
	        });
			
			$('#searchActionModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	
	        	var actionType = button.data('atype') !== undefined ? button.data('atype') : '';
	        	//alert('aType: '+actionType);
	        	$('#actionType').val(actionType);
	        	
	        	const userActionModalBody = document.getElementById('userActionModalBody');
	        	userActionModalBody.innerHTML= '';

	            // Create the buttons dynamically
	            const rejectButton = document.createElement('button');
	            rejectButton.className = 'btn btn-xs btn-success me-2';
	            rejectButton.textContent = 'REJECT';
	            rejectButton.onclick = function () {
	                setActionStatus('REJECT');
	            };

	            const partialHoldButton = document.createElement('button');
	            partialHoldButton.className = 'btn btn-xs btn-success me-2';
	            partialHoldButton.textContent = 'PARTIAL HOLD';
	            partialHoldButton.onclick = function () {
	                setActionStatus('PARTIAL HOLD');
	            };

	            const completedButton = document.createElement('button');
	            completedButton.className = 'btn btn-xs btn-success me-2';
	            completedButton.textContent = 'COMPLETED';
	            completedButton.onclick = function () {
	                setActionStatus('COMPLETED');
	            };
	            
	            const continueButton = document.createElement('button');
	            continueButton.className = 'btn btn-xs btn-success me-2';
	            continueButton.textContent = 'CONTINUE';
	            continueButton.onclick = function () {
	                setActionStatus('CONTINUE');
	            };
	            
	            const startButton = document.createElement('button');
	            startButton.className = 'btn btn-xs btn-success me-2';
	            startButton.textContent = 'START';
	            startButton.onclick = function () {
	                setActionStatus('START');
	            };
	            
	            const restartButton = document.createElement('button');
	            restartButton.className = 'btn btn-xs btn-success me-2';
	            restartButton.textContent = 'RESTART';
	            restartButton.onclick = function () {
	                setActionStatus('RESTART');
	            };

	            const tableBody = document.getElementById('modalTableBody')
	 background-color: rgba(205, 113, 205, 1);leBody.innerHTML = '';

	            const actions = ${userActions};
	            var counter = 1;
	            var status = '';
 
	            actions.forEach(action => {
	                if (action.type === actionType) {
	                	
	                	if(counter == 1){
	                		status=action.status;
	                	}
	                	
	                    const row = document.createElement('tr');
	                    const td1 = document.createElement('td');
	                    td1.textContent = counter++; 
	                    row.appendChild(td1);

	                    const td2 = document.createElement('td');
	                    td2.textContent = action.status; 
	                    row.appendChild(td2);

	                    const td3 = document.createElement('td');
	                    td3.textContent = action.createdBy;
	                    row.appendChild(td3);
	                    
	                    const td4 = document.createElement('td');
	                    td4.textContent = action.createdTs;
	                    row.appendChild(td4);
	                    
	                    tableBody.appendChild(row);
	                }
	            });
	            
	            //alert('status: '+status);
	            if(status =='START' || status =='RESTART' || status =='CONTINUE') {
	            	userActionModalBody.appendChild(rejectButton);
		            userActionModalBody.appendChild(partialHoldButton);
		            userActionModalBody.appendChild(completedButton);
	            } else if(status =='REJECT') {
	            	userActionModalBody.appendChild(restartButton);
	            } else if(status =='PARTIAL HOLD') {
	            	userActionModalBody.appendChild(continueButton);
	            } else if (status =='COMPLETED') {
	                userActionModalBody.appendChild(restartButton);
	            } else if (status =='') {
	                userActionModalBody.appendChild(startButton);
	            } else {
	            	console.log('status is not matched with the none of conditions: '+status);
	            }
	            
			});
			
			
			$('#updateSplReqModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);

	            $('#reqContent').val(button.data('content') || '');
	            $('#splReqIdInput').val(button.data('id') !== undefined ? button.data('id') : 0);
	        });
			
			$('#deleteSplReqModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	
	        	var splReqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	$('#delSplReqIdInput').val(splReqId);
	        });
			
			$('#updatePipDtlsModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            
	            $('#pipIdInput').val(button.data('id') !== undefined ? button.data('id') : 0);
	            $('#issueType').val(button.data('issuetype') || '');
	            $('#subject').val(button.data('subject') || '');
	            $('#pipStatus').val(button.data('status') || '');
	            $('#msgFromClient').val(button.data('msgfromclient') || '');
	            $('#closingComments').val(button.data('closingcomments') || '');
	        });
			
			$('#deletePipDtlsModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	var reqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	
	        	$('#delPipDtlsIdInput').val(reqId);
	        }); 
			
			$('#addCeModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            
	            $('#ceId').val(button.data('id') !== undefined ? button.data('id') : 0);
	            $('#ceStatus').val(button.data('status') || '');
	            $('#ceAmt').val(button.data('amt') || '');
	            $('#ceQueryEmailId').val(button.data('queryemail') || '');
	            $('#ceLaName').val(button.data('laname') || '');
	            $('#ceLaOrderType').val(button.data('laordertype') || '');
	            $('#ceProductType').val(button.data('producttype') || '');
	            $('#ceSplReq').val(button.data('splreq') || '');
	            
	            const rcvDt = button.data('rcvdt') || '';
	            const needDt = button.data('needdt') || '';
		      	if (rcvDt) {
		      		$('#ceRcvDt').val(rcvDt.split(' ')[0]);
		      	}
		      	if (needDt) {
		      		$('#ceNeedDt').val(needDt.split(' ')[0]);
		      	}
		      	
		      	var rushCheckbox = document.getElementById('ceRushCheckbox');
		        var splReqRushText = document.getElementById('ceSplReqRushText'); // after requirement field
		        var modalEl = document.getElementById('addCeModal');

		        function updateRushDisplay() {
		            var checked = !!(rushCheckbox && rushCheckbox.checked);
		            if (splReqRushText) {
		                splReqRushText.style.display = checked ? 'inline' : 'none';
		            }
		        }

		        if (rushCheckbox) {
		            rushCheckbox.addEventListener('change', updateRushDisplay);
		        }

		        if (modalEl) {
		            // When modal is shown, ensure label reflects current checkbox state
		            modalEl.addEventListener('shown.bs.modal', updateRushDisplay);
		        }

		        // initialize on load in case checkbox is pre-checked from server model
		        updateRushDisplay();
	        });
			
			$('#deleteCeModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	var reqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	
	        	$('#delCeDtlsIdInput').val(reqId);
	        }); 
			
			$('#updateTaskDtlsModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            
	            $('#taskIdInput').val(button.data('id') !== undefined ? button.data('id') : 0);
	            $('#taskDesc').val(button.data('taskdesc') || '');
	            $('#category').val(button.data('category') || '');
	            $('#taskStatus').val(button.data('status') || '');
	            $('#taskCompletedDesc').val(button.data('completeddesc') || '');
	        });
			  
	        $('#deleteTaskDtlsModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	var reqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	$('#delTaskDtlsIdInput').val(reqId);
	        }); 
	        
	        $('#updateQueryInvModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            
	            $('#queryInvIdInput').val(button.data('id') !== undefined ? button.data('id') : 0);
	            $('#queryDesc').val(button.data('querydesc') || '');
	            $('#queryType').val(button.data('querytype') || '');
	        });
			  
	        $('#deleteQueryInvModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	var reqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	$('#delQueryInvIdInput').val(reqId);
	        }); 
	        
	        $('#updateCommentsModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            $('#commentsIdInput').val(button.data('id') !== undefined ? button.data('id') : 0);
	            $('#comments').val(button.data('comments') || '');
	        });
			  
	        $('#deleteCommentsModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	var reqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	$('#delCommentsIdInput').val(reqId);
	        });
	        
	        $('#updateInvCommentsModal').on('show.bs.modal', function(event) {
	            var button = $(event.relatedTarget);
	            $('#invCommentsIdInput').val(button.data('id') !== undefined ? button.data('id') : 0);
	            $('#invComments').val(button.data('comments') || '');
	        });
			  
	        $('#deleteInvCommentsModal').on('show.bs.modal', function(event) {
	        	var button = $(event.relatedTarget);
	        	var reqId = button.data('id') !== undefined ? button.data('id') : 0;
	        	$('#delInvCommentsIdInput').val(reqId);
	        }); 
		});
		

		function addCommentRow(commentText, tableId, pathVar) {
			const tableBody = document.getElementById(tableId).getElementsByTagName('tbody')[0];
			const newRow = tableBody.insertRow();
			const columns = ['sl.no', 'comments', 'createdBy', 'createdTs'];

			columns.forEach((columnName, index) => {
				const cell = newRow.insertCell(index);

				if (index === 0) {
					cell.innerHTML = tableBody.rows.length;
				} else {
					const input = document.createElement('input');
					input.type = 'text';
					input.className = 'form-control form-control-sm';
					input.setAttribute('name', pathVar + '[' + (tableBody.rows.length - 1) + '].' + columnName);
					input.value = commentText;

					if (columnName === 'createdBy') {
						input.value = loggedInUser;
						input.readOnly = true;
					}
					if (columnName === 'createdTs') {
						input.value = formattedDate;
						input.readOnly = true;
					}
					cell.appendChild(input);
				}
			});
		}

		function setActionStatus(status) {
			const actionStatusField = document.getElementById('actionStat');
			//alert('status: '+status);
			if (actionStatusField) {
				actionStatusField.value = status;
			} else {
				console.error('Hidden actionStatus field not found!');
			}
		}


		//Function to copy file URL to clipboard
		function copyToClipboard() {
			const fileUrl = document.getElementById('filePath');
			fileUrl.select();
			fileUrl.setSelectionRange(0, 99999); // For mobile devices
			document.execCommand('copy');

			alert('Copied: ' + fileUrl.value);   // Show alert that the file path is copied
		}
		
		/* $('#state').change(function() {
	        var selectedState = $(this).val(); 
	        var counties = ${stateCountyMap};
	        
	        $('#county').empty();
	        if (selectedState in counties) {
	            var countyList = counties[selectedState];
	            $.each(countyList, function(index, county) {
	                $('#county').append('<option value="' + county + '">' + county + '</option>');
	            });
	        }
	    }); */
	    
	    $('#state').change(function() {
	        
	 	   selectedStateId   = $(this).val();
	        selectedStateName = $(this).find('option:selected').data('name') || '';
	        selectedCountyId  = null;
	        selectedCountyName = '';
	        var baseUrl = '${pageContext.request.contextPath}';
	        var countyCd= '${county}';

	        // Reset county
	        $('#county')
	            .html('<option value="">Select</option>')
	            .prop('disabled', true);

	        if (selectedStateId) {
	            // Load counties via AJAX
	            $.ajax({
	                url: baseUrl + '/state-county/counties/' + selectedStateId,
	                type: 'GET',
	                success: function (counties) {
	                    $('#county').prop('disabled', false);
	                    $.each(counties, function (i, c) {
	                        $('#county').append(
	                            $('<option></option>').val(c.id).text(c.name)
	                        );
	                    });
	                },
	                error: function () {
	                    alert('Failed to load counties. Please try again.');
	                }
	            });
	        }
	     });
		
		$('#moveToStatus').change(function() {
			var selectedStatus = $(this).val();
			$('#orderStatus').val(selectedStatus);
		})
		
		
	/* const folderIcon = document.getElementById('folder-icon');
    const folderInput = document.getElementById('folderInput');
    const fileList = document.getElementById('fileList');

    // Trigger file picker when folder icon is clicked
    folderIcon.addEventListener('click', () => {
      folderInput.click();
    });

    // Display selected files
    folderInput.addEventListener('change', (event) => {
      fileList.innerHTML = '';
      const files = event.target.files;
      for (const file of files) {
        const li = document.createElement('li');
        li.textContent = file.webkitRelativePath || file.name;
        fileList.appendChild(li);
      }
    }); */
		
	</script>
	
	
	<script>
	// Handler for Abstract button: collect checked items from General, J&L and Taxes sections
	(function(){
		function collectCheckedLabels(sectionId){
			const section = document.getElementById(sectionId);
			if(!section) return [];
			const labels = [];
			// find inputs of type checkbox (spring form:checkbox renders input[type=checkbox])
			const checks = section.querySelectorAll('input[type="checkbox"]');
			checks.forEach(function(ch){
				if(ch.checked){
					// find the nearest label sibling or parent label
					let lbl = ch.closest('.form-check') ? ch.closest('.form-check').querySelector('label') : null;
					if(!lbl){
						// try to find a following label
						lbl = ch.nextElementSibling && ch.nextElementSibling.tagName === 'LABEL' ? ch.nextElementSibling : null;
					}
					const text = lbl ? lbl.textContent.trim() : ch.getAttribute('name') || ch.id || 'Checked Item';
					labels.push(text);
				}
			});
			return labels;
		}

		document.addEventListener('DOMContentLoaded', function(){
			const btn = document.getElementById('abstractBtn');
			if(!btn) return;
			btn.addEventListener('click', function(e){
				const gen = collectCheckedLabels('generalChecks');
				const jl = collectCheckedLabels('jlChecks');
				const tax = collectCheckedLabels('taxChecks');
				let message = 'The following checked items will be sent to Abstract:\n\n';
				if(gen.length){ message += 'General:\n' + gen.map((s,i)=> (i+1)+'. '+s).join('\n') + '\n\n'; }
				if(jl.length){ message += 'J & L:\n' + jl.map((s,i)=> (i+1)+'. '+s).join('\n') + '\n\n'; }
				if(tax.length){ message += 'Taxes:\n' + tax.map((s,i)=> (i+1)+'. '+s).join('\n') + '\n\n'; }
				if(!gen.length && !jl.length && !tax.length){ message = 'No items are selected. Proceed to Abstract?'; }
				// use confirm for OK/Cancel
				if(window.confirm(message)){
					const href = btn.getAttribute('data-href');
					if(href){ window.location.href = href; }
				}
			});
		});
	})();
	</script>

</body>

</html>
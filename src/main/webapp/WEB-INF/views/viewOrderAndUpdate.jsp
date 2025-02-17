<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>  
 <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>  
 <%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
 <%@ taglib uri="http://www.springframework.org/security/tags" prefix="fn" %>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
<!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    
    <style>
        /* Custom styles for the background and borders */
        body {
        
            background-color: #e7f3ff;
            /* Light blue background */
        }

        .form-control-sm,
        .form-select-sm {
            font-size: 12px;
            height: auto;
            padding: 5px 10px;
        }
        
        .table-bordered th, .table-bordered td, .table-bordered tr {
            border: 3px solid black; /* Change the thickness and color as needed */
        }

        /*  .custom-panel {
            border: 1px solid lightgray;
            background-color: #f8f9fa;
            padding: 10px;
            margin-bottom: 10px;
        }
        .custom-panel-header {
            font-weight: bold;
            background-color: #e9ecef;
            padding: 5px 10px;
            border-bottom: 1px solid lightgray;
        }
        .custom-button {
            background-color: #f1f1f1;
            border: 1px solid lightgray;
            margin: 2px;
            padding: 5px 10px;
            display: inline-block;
            width: 100%;
            text-align: center;
            color: black;
        }
        .log-text {
            color: red;
            font-weight: bold;
        }
        .person-name {
            color: darkred;
            font-weight: bold;
        }
        .custom-row {
            display: flex;
            justify-content: space-between;
        }
        .custom-col {
            flex: 1;
            padding: 2px;
        } */
        .copy-container {
            display: flex;
            align-items: center;
        }

        .copy-container input[type="text"] {
            width: 300px;
            margin-right: 10px;
        }
        
        .modal-body {
	        max-height: 500px;
	        overflow-y: auto;
      	}
        
    </style>
</head>

<body>
<%@ include file="/WEB-INF/includes/header.jsp" %>

<div class="container mt-2 border border-dark p-3">
<form:form  action="updateOrder" method="post" modelAttribute="order">
     
	<!-- Section 1: Main Details -->
	<div class="container">
		<a href="${pageContext.request.contextPath}/orders/list">Back</a>
	    <div class="d-flex justify-content-end mb-1">
	        <button class="btn btn-sm btn-warning float-end">Save</button>
	    </div>
	    <div class="card">
	        <div class="card-header bg-primary text-white">
	            Intranet Site - Order Main
	        </div>
	        <div class="card-body">
	            <div class="row mb-1">
	           		<form:hidden path="id" />
	           		<form:hidden path="createdBy" />
	            	<form:hidden path="createdTs"/>
	                <div class="col-md-2">
	                    Our Ref No<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="orderRefNo" required="true" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Client ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="clientId" required="true" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="custId" required="true" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust Ref No<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="custRefNo" required="true" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust Order Type:
	                    <form:select class="form-select form-select-sm" path="orderType" style="pointer-events: none; background-color: #e9ecef;">
	                        <option>Received</option>
	                        <option>Closing Update</option>
	                        <option>Current Owner Search</option>
	                        <option>Two Owner Search</option>
	                        <option>Twenty year Search</option>
	                        <option>Forty year Search</option>
	                        <option>For Closure Search</option>
	                        <option>Full Search</option>
	                        <option>Document Retrieval</option>
	                        <option>Judgment Lean Search</option>
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Property Type<span class="text-danger">*</span>:
	                    <form:select class="form-select form-select-sm" path="propertyType">
	                        <option>Residential</option>
	                        <option>Commercial</option>
	                        <option>Condominium</option>
	                    </form:select>
	                </div>
	            </div>
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    Order Category:
	                    <form:select class="form-select form-select-sm" path="orderCategory" style="pointer-events: none; background-color: #e9ecef;">
	                        <option>General</option>
	                        <option>Closing Update</option>
	                        <option>Rush</option>
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Parcel ID:
	                    <form:input type="text" class="form-control form-control-sm" path="parcelId" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Buyer Name:
	                    <form:input type="text" class="form-control form-control-sm" path="buyerName" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Received Date:
	                    <form:input type="date" class="form-control form-control-sm" path="receivedDt" readonly="true"/>
	                </div>
	                 <div class="col-md-2">
	                    Borrower Name:
	                    <form:input type="text" class="form-control form-control-sm" path="borrowerName" />
	                </div>
	                <div class="col-md-2">
	                    Desired Effect Date:
	                    <form:input type="date" class="form-control form-control-sm" path="desiredEffDt" />
	                </div>
	            </div>
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    Received Mode:
	                    <form:input type="text" class="form-control form-control-sm" path="receivedMode" />
	                </div>
	                <div class="col-md-2">
	                    Sent Date:
	                    <form:input type="date" class="form-control form-control-sm" path="sentDt" />
	                </div>
	                <div class="col-md-2">
	                    Sent Mode:
	                    <form:input type="text" class="form-control form-control-sm" path="sentMode" />
	                </div>
	                <div class="col-md-2">
	                    Due Date:
	                    <form:input type="date" class="form-control form-control-sm" path="dueDt" />
	                </div>
	                <div class="col-md-2">
	                    City:
	                    <form:input type="text" class="form-control form-control-sm" path="city" readonly="true"/>
	                </div>
	                <div class="col-md-2">
	                    Zip Code:
	                    <form:input type="text" class="form-control form-control-sm" path="zipCode" readonly="true"/>
	                </div>
	            </div>    
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    State:
	                    <form:select id="state" class="form-select form-select-sm" path="state" style="pointer-events: none;">
	                        <form:option value="">Select a State</form:option>
	                        <form:options items="${states}" />
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    County:<form:input type="text" class="form-control form-control-sm" path="county" readonly="true"/>
	                    <%-- <form:select id="county" class="form-select form-select-sm" path="county" readonly="true">
	                        <form:option value="">Select a County</form:option>
	                        <form:option value="Kern">Kern</form:option>
	                    </form:select> --%>
	                </div>
	                <div class="col-md-2">
	                    Address:
	                    <form:textarea class="form-control form-control-sm" path="address" readonly="true"/>
	                </div>
	                 <div class="col-md-2">
	                    Special Requirement:
	                    <form:textarea class="form-control form-control-sm" path="splReq" />
	                </div>
	                <div class="col-md-2">
	                    Move to Status:
	                    <form:select class="form-select form-select-sm" path="status">
	                        <form:option value="PROCESS">Process</form:option>
	                        <form:option value="TO_BE_PROOF">To be proof</form:option>
	                        <form:option value="WAIT_JUDGMENT">Wait Judgment</form:option>
	                        <form:option value="COPIES">Copies</form:option>
	                        <form:option value="TAXES">Taxes</form:option>
	                        <form:option value="JUDGMENT_ORDERED">Judgment Ordered</form:option>
	                        <form:option value="JUDG_RCVD">Judgment Received</form:option>
	                        <form:option value="MOVE_TO_CE">Move to CE</form:option>
	                        <form:option value="COMPLETED">Completed</form:option>
	                        <form:option value="SENT">SENT</form:option>
	                    </form:select>
	                </div>
	                <div class="col-md-2 mt-5">
	                    <a href="${pageContext.request.contextPath}/orders/abstract/${orderId}"
	                        class="text-dark float-end bg-warning">ABSTRACT</a>
	                </div>
	            </div>
	        </div>    
	    </div>
	</div>
	
	
    <!-- Section 2: General, J&L, and TAX Subsections -->
    <div class="container mt-2 border border-dark mt-2 p-2">
        <div class="row">
       		<div class="col-sm-2">
                <h6>General</h6>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.addlInfo" />
                    <label class="form-check-label">Addl Info</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.buyImgInhouse" />
                    <label class="form-check-label" >Buy Images In House</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.paidInsite"/>
                    <label class="form-check-label" >Paid Insite</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.subscription"/>
                    <label class="form-check-label" >Subscription</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.titlePolicy"/>
                    <label class="form-check-label" >Title Policy</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.problematicFile"/>
                    <label class="form-check-label" >Problematic File</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.dateTrace"/>
                    <label class="form-check-label" >Date Trace</label>
                </div>
            </div>
            <div class="col-sm-2 my-4">
            	<div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.prevSearched"/>
                    <label class="form-check-label">Previously Search Done</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.titlePoint"/>
                    <label class="form-check-label" >Title Point/Black Night</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.pending"/>
                    <label class="form-check-label" >Pending</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.bookSearch"/>
                    <label class="form-check-label" >Book Search</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.continuation"/>
                    <label class="form-check-label" >Continuation</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.devSearch"/>
                    <label class="form-check-label" >Developer Search</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.noOpenMortgage"/>
                    <label class="form-check-label" >No Open Mortgage</label>
                </div>
            </div>
            <div class="col-sm-2 my-4">
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.copiesDownload"/>
                    <label class="form-check-label" >Copies Download</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.reProcess"/>
                    <label class="form-check-label" >Re-Process</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.siteDown"/>
                    <label class="form-check-label" >Site Down</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.troubleToCompleteInhouse"/>
                    <label class="form-check-label" >Trouble to complete In house</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.passwordBusy"/>
                    <label class="form-check-label" >Password Busy</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks.borrowerNotInTitle"/>
                    <label class="form-check-label" >Borrower Not In Title</label>
                </div>
            </div>
            
			
			<!-- JL Section -->
			<div class="col-sm-2">
                <h6>J & L</h6>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.fcl"/>
                    <label class="form-check-label" for="fcl">FCL</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.copies"/>
                    <label class="form-check-label" for="copies">Copies</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.judgeSiteDown"/>
                    <label class="form-check-label" for="judgeSiteDown">Judge Site Down</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.ftl"/>
                    <label class="form-check-label" for="ftl">FTL</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.jlReview"/>
                    <label class="form-check-label" for="forJLReview">For J/L Review</label>
                </div>
            </div>
            <div class="col-sm-2 my-4">
            	<div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.orderJudgement"/>
                    <label class="form-check-label" for="orderCheckJudgement">Order/Check Judgement</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.piCjSc"/>
                    <label class="form-check-label" for="piCjSc">PI/CJ/SC</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.tideland"/>
                    <label class="form-check-label" for="tideland">Tideland</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.judDl"/>
                    <label class="form-check-label" for="judFl">JudDl</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks.judChkd"/>
                    <label class="form-check-label" for="judChkd">JudChkd</label>
                </div>
            </div>

            
            <!-- TAX Sub Section -->
            <div class="col-sm-2">
                <h6>TAX</h6>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.callTaxes"/>
                    <label class="form-check-label">Call Taxes</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.taxSiteDown"/>
                    <label class="form-check-label">Tax Site Down</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.callCopies"/>
                    <label class="form-check-label" >Call Copies/Query</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.taxCertificate"/>
                    <label class="form-check-label" >Tax Certificate</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.download"/>
                    <label class="form-check-label" >Download/Check Tac</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.taxEntered" />
                    <label class="form-check-label" >Tax Entered</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.emailSent" />
                    <label class="form-check-label" >Email Sent</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks.partialWork"/> 
                    <label class="form-check-label" >Partial Work Done</label>
                </div>
            </div>
        </div> 
    </div>


    <!-- Section 3: Additional Buttons -->
    <div class="container border border-dark mt-2 p-1">
        <div class="d-flex justify-content-start">
            <button type="button" class="btn btn-sm btn-warning me-2" data-bs-toggle="modal"
                data-bs-target="#searchLinksModal">View Search Links</button>
            <button type="button" class="btn btn-sm btn-warning me-2" data-bs-toggle="modal"
                data-bs-target="#requirementsModal">Requirements</button>
            <button type="button" class="btn btn-sm btn-warning me-2"  data-bs-toggle="modal"
                data-bs-target="#historyListModal">History List</button>
            <button type="button" class="btn btn-sm btn-warning me-2" data-bs-toggle="modal"
                data-bs-target="#additionalCostsModal">Additional Costs</button>
        </div>
    </div>
    
    <!-- View Search Links -->
    <div class="modal fade" id="searchLinksModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center">Search Links</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                   <div class="container my-4">
				    <table class="table table-striped table-bordered">
				        <thead>
				            <tr>
				                <th>Sl.No</th>
				                <th>Search URL</th>
				                <th>Search Options</th>
				                <th>By</th>
				                <th>URL Link</th>
				                <th>User Name</th>
				                <th>Password</th>
				            </tr>
				        </thead>
				        <tbody>
				            <tr>
				                <td colspan="7">
				                    <p class="text-bg-success text-center">ACCESSORS & MAPS</p>
				                </td>
				            </tr>
				            <tr>
				                <td>1</td>
				                <td>https://example.com/search1</td>
				                <td>Option 1</td>
				                <td>User A</td>
				                <td><a href="https://example.com/link1" target="_blank">Link 1</a></td>
				                <td>user_a</td>
				                <td>pass_a</td>
				            </tr>
				            <!-- Row 2 -->
				            <tr>
				                <td>2</td>
				                <td>https://example.com/search2</td>
				                <td>Option 2</td>
				                <td>User B</td>
				                <td><a href="https://example.com/link2" target="_blank">Link 2</a></td>
				                <td>user_b</td>
				                <td>pass_b</td>
				            </tr>
				            <tr>
				                <td colspan="7">
				                    <p class="text-bg-success text-center">TAX</p>
				                </td>
				            </tr>
				            <tr>
				                <td>3</td>
				                <td>https://example.com/search3</td>
				                <td>Option 3</td>
				                <td>User C</td>
				                <td><a href="https://example.com/link3" target="_blank">Link 3</a></td>
				                <td>user_c</td>
				                <td>pass_c</td>
				            </tr>
				            <tr>
				                <td colspan="7">
				                    <p class="text-bg-success text-center">LAND RECORDS</p>
				                </td>
				            </tr>
				            <tr>
				                <td>4</td>
				                <td>https://example.com/search4</td>
				                <td>Option 4</td>
				                <td>User D</td>
				                <td><a href="https://example.com/link4" target="_blank">Link 4</a></td>
				                <td>user_d</td>
				                <td>pass_d</td>
				            </tr>
							<tr>
				                <td colspan="7">
				                    <p class="text-bg-success text-center">CASE/COURT SEARCH</p>
				                </td>
				            </tr>
				            <tr>
				                <td>5</td>
				                <td>https://example.com/search5</td>
				                <td>Option 5</td>
				                <td>User E</td>
				                <td><a href="https://example.com/link5" target="_blank">Link 5</a></td>
				                <td>user_e</td>
				                <td>pass_e</td>
				            </tr>
				            <tr>
				                <td>6</td>
				                <td>https://example.com/search6</td>
				                <td>Option 6</td>
				                <td>User F</td>
				                <td><a href="https://example.com/link6" target="_blank">Link 6</a></td>
				                <td>user_f</td>
				                <td>pass_f</td>
				            </tr>
				            <tr>
				                <td>7</td>
				                <td>https://example.com/search7</td>
				                <td>Option 7</td>
				                <td>User G</td>
				                <td><a href="https://example.com/link7" target="_blank">Link 7</a></td>
				                <td>user_g</td>
				                <td>pass_g</td>
				            </tr>
				            <tr>
				                <td>8</td>
				                <td>https://example.com/search8</td>
				                <td>Option 8</td>
				                <td>User H</td>
				                <td><a href="https://example.com/link8" target="_blank">Link 8</a></td>
				                <td>user_h</td>
				                <td>pass_h</td>
				            </tr>
				            <!-- Success message after two rows -->
				            <tr>
				                <td colspan="7">
				                    <p class="text-bg-success text-center">PROBATE & ESTATE RECORDS</p>
				                </td>
				            </tr>
				            <tr>
				                <td>9</td>
				                <td>https://example.com/search9</td>
				                <td>Option 9</td>
				                <td>User I</td>
				                <td><a href="https://example.com/link9" target="_blank">Link 9</a></td>
				                <td>user_i</td>
				                <td>pass_i</td>
				            </tr>
				            <tr>
				                <td>10</td>
				                <td>https://example.com/search10</td>
				                <td>Option 10</td>
				                <td>User J</td>
				                <td><a href="https://example.com/link10" target="_blank">Link 10</a></td>
				                <td>user_j</td>
				                <td>pass_j</td>
				            </tr>
				        </tbody>
				    </table>
				</div>
                </div>
            </div>
        </div>
    </div>
    
     <!-- Requirements Modal -->
    <div class="modal fade" id="requirementsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100">Requirements for the order</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                  <div class="container-fluid">
                    <div class="row">
                        <!-- Left side: Tab navigation -->
                        <div class="col-md-3">
                            <ul class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link active" id="tab1-tab" data-bs-toggle="pill" href="#tab1" role="tab" aria-controls="tab1" aria-selected="true">
                                    DEED WITH 24 MONTH COT</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" id="tab2-tab" data-bs-toggle="pill" href="#tab2" role="tab" aria-controls="tab2" aria-selected="false">
                                    DOT/MORTGAGE & ASSOC. DOCS</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" id="tab3-tab" data-bs-toggle="pill" href="#tab3" role="tab" aria-controls="tab3" aria-selected="false">
                                    JUDGMENTS</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab4" role="tab" aria-controls="tab4" aria-selected="false">
                                    ESTATE SEARCH</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab5" role="tab" aria-controls="tab5" aria-selected="false">
                                    TAXES</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab6" role="tab" aria-controls="tab6" aria-selected="false">
                                    PLAT MAP</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab7" role="tab" aria-controls="tab7" aria-selected="false">
                                    C&R ROW</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab8" role="tab" aria-controls="tab8" aria-selected="false">
                                    PUD/HOA</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab9" role="tab" aria-controls="tab9" aria-selected="false">
                                    BANKRUPTCY</a>
                                </li>
                                <li class="nav-item" role="presentation">
                                    <a class="nav-link" data-bs-toggle="pill" href="#tab10" role="tab" aria-controls="tab10" aria-selected="false">
                                    PATRIOT</a>
                                </li>
                            </ul>
                        </div>
                        
                        <!-- Right side: Tab content -->
                        <div class="col-md-9">
                            <div class="tab-content" id="v-pills-tabContent">
                                <div class="tab-pane fade show active" id="tab1" role="tabpanel" aria-labelledby="tab1-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.deed24MonthCot" /> 
                                </div>
                                <div class="tab-pane fade" id="tab2" role="tabpanel" aria-labelledby="tab2-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.mortgageAssocDocs"/> 
                                </div>
                                <div class="tab-pane fade" id="tab3" role="tabpanel" aria-labelledby="tab3-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.judgments"/> 
                                </div>
                                <div class="tab-pane fade" id="tab4" role="tabpanel" aria-labelledby="tab4-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.estateSearch"/> 
                                </div>
                                <div class="tab-pane fade" id="tab5" role="tabpanel" aria-labelledby="tab5-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.taxes"/> 
                                </div>
                                <div class="tab-pane fade" id="tab6" role="tabpanel" aria-labelledby="tab6-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.platMap"/> 
                                </div>
                                <div class="tab-pane fade" id="tab7" role="tabpanel" aria-labelledby="tab7-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.crRow"/> 
                                </div>
                                <div class="tab-pane fade" id="tab8" role="tabpanel" aria-labelledby="tab8-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.pudHoa"/> 
                                </div>
                                <div class="tab-pane fade" id="tab9" role="tabpanel" aria-labelledby="tab9-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.bankruptcy"/> 
                                </div>
                                <div class="tab-pane fade" id="tab10" role="tabpanel" aria-labelledby="tab10-tab">
                                    <form:textarea rows="10" cols="70" path="orderRequirements.patriot" /> 
                                </div>
                            </div>
                        </div>
                    </div>
                  </div>
                </div>
                <div class="modal-footer">
                	<div class="d-flex justify-content-end mt-3">
		                 <button class="btn btn-primary btn-sm" id="reqSaveButton">Save</button>
	                 </div>
                </div>
            </div>
        </div>
    </div>

    <!-- History List Modal -->
    <div class="modal fade" id="historyListModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center" id="historyListModalLabel">History Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-bordered">
                        <thead>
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
                            		<td>${status.index+1}</td>
                            		<td>${order.orderRefNo}</td>
                            		<td>${st.fromStatus}</td>
                            		<td>${st.toStatus}</td>
                            		<td><fmt:formatDate value="${st.createdTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </td>
                            		<td>${st.createdBy}</td>
                            	</tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Additional Costs Modal -->
    <div class="modal fade" id="additionalCostsModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center" id="additionalCostsModalLabel">Additional Costs</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-bordered">
                        <thead>
                            <tr>
                                <th>Sl.No</th>
                                <th>Cost Desc</th>
                                <th>Cost</th>
                                <th>Copies</th>
                                <th>Created By</th>
                                <th>Created Date</th>
                                <th>Modified By</th>
                                <th>Modified Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="addlCost" items="${order.orderAddlCosts}" varStatus="status">
                            <tr>
                              <td>${status.index + 1}</td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].costDesc"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].cost"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].copies"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].createdBy"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].createdTs"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].modifiedBy"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderAddlCosts[${status.index}].modifiedTs"/></td>
					          <td style="display: none;"><form:hidden path="orderAddlCosts[${status.index}].id" /></td>
					        </tr>
					        </c:forEach>
                        </tbody>
                    </table>
                </div>
                <div class="modal-footer">
                	<div class="d-flex justify-content-end mt-3">
                        <button type="button" class="btn btn-secondary btn-sm me-2" id="addRowButton">Add Row</button>
                        <button class="btn btn-primary btn-sm" id="saveButton">Save</button>
                    </div>
                </div>
            </div>
        </div>
    </div>


    <!-- Section 4: PIP List -->
    <div class="container border border-dark p-2 mt-1">
        <div class="card">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <span>PIP List</span>
            </div>
            <div class="card-body">
                <table class="table table-sm table-bordered">
                    <thead>
                        <tr>
                            <th>Sl.No</th>
                            <th>PIP Issue Type</th>
                            <th>Subject</th>
                            <th>Status</th>
                            <th>Created By</th>
                            <th>Created Date</th>
                            <th>Modified By</th>
                            <th>Modified Date</th>
                        </tr>
                    </thead>
                    <tbody>
                       <c:set var="counter" value="1" />
	                   <c:forEach var="pip" items="${order.orderPIPDtls}">
	                      <tr>
	                    	<td>${counter}</td>
					        <td>${pip.issueType}</td>
					        <td>${pip.subject}</td>
					        <td>${pip.status}</td>
					        <td>${pip.createdBy}</td>
					        <td><fmt:formatDate value="${pip.createdTs}" pattern="MM/dd/yyyy HH:mm:ss"/></td>
					        <td>${pip.modifiedBy}</td>
					        <td><fmt:formatDate value="${pip.modifiedTs}" pattern="MM/dd/yyyy HH:mm:ss"/></td>
		       			  </tr>
	      			  	  <c:set var="counter" value="${counter + 1}" />
	      			   </c:forEach>
                    </tbody>
                </table>
                <div class="float-end mt-1">
                    <button type="button" class="btn btn-sm btn-warning"  data-bs-toggle="modal" data-bs-target="#pipModal">Add</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- PIP Modal -->
    <div class="modal fade" id="pipModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center" id="pipModal">PIP Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-bordered table-responsive">
                        <thead>
                            <tr>
                                <th>Sl. No</th>
                                <th>PIP Issue Type</th>
                                <th>Subject</th>
                                <th>Status</th>
                                <th>Created By</th>
                                <th>Created Date</th>
                                <th>Modified By</th>
                                <th>Modified Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="pip" items="${order.orderPIPDtls}" varStatus="status">
                            <tr>
                              <td>${status.index + 1}</td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].issueType"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].subject"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].status"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].createdBy"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].createdTs"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].modifiedBy"/></td>
					          <td><form:input type="text" class="form-control form-control-sm" path="orderPIPDtls[${status.index}].modifiedTs"/></td>
					          <td style="display: none;"><form:hidden path="orderPIPDtls[${status.index}].id" /></td>
					        </tr>
					    </c:forEach>
                        </tbody>
                    </table>
                    <div class="d-flex justify-content-end mt-3">
                        <button type="button" class="btn btn-sm btn-secondary me-2" id="pipAddRowButton">Add Row</button>
                        <button class="btn btn-primary btn-sm" id="pipSaveButton">Save</button>
                   </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Section 7: Query Involvement Details -->
    <div class="container border border-dark p-2 mt-1">
        <div class="card">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <span>Query Involvement Details</span>
            </div>
            <div class="card-body">
                <table class="table table-sm table-bordered">
                    <thead>
                        <tr>
                            <th>Sl.No</th>
                            <th>Query Description</th>
                            <th>Query Type</th>
                            <th>Created By</th>
                            <th>Created Date</th>
                            <th>Modified By</th>
                            <th>Modified Date</th>
                        </tr>
                    </thead>
                    <tbody>
                       <c:set var="counter" value="1" />
	                   <c:forEach var="queryInv" items="${order.orderQueryInvDtls}">
	                      <tr>
	                    	<td>${counter}</td>
					        <td>${queryInv.queryDesc}</td>
					        <td>${queryInv.queryType}</td>
					        <td>${queryInv.createdBy}</td>
					        <td><fmt:formatDate value="${queryInv.createdTs}" pattern="MM/dd/yyyy"/> </td>
					        <td>${queryInv.modifiedBy}</td>
					        <td><fmt:formatDate value="${queryInv.modifiedTs}" pattern="MM/dd/yyyy"/> </td>
		       			  </tr>
	      			  	  <c:set var="counter" value="${counter + 1}" />
	      			   </c:forEach>
                    </tbody>
                </table>
                <div class="float-end mt-1">
                    <button type="button" class="btn btn-sm btn-warning"  data-bs-toggle="modal" data-bs-target="#queryInvDtlsModal">Add</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Section 7: Add new - Query Involvement Details Modal -->
    <div class="modal fade" id="queryInvDtlsModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center" id="queryInvDtlsModal">Query Involvement Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-bordered">
                        <thead>
                            <tr>
                                <th>Sl.No</th>
	                            <th>Query Description</th>
	                            <th>Query Type</th>
	                            <th>Created By</th>
                                <th>Created Date</th>
                                <th>Modified By</th>
                                <th>Modified Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="queryInv" items="${order.orderQueryInvDtls}" varStatus="status">
	                            <tr>
	                              <td>${status.index + 1}</td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderQueryInvDtls[${status.index}].queryDesc"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderQueryInvDtls[${status.index}].queryType"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderQueryInvDtls[${status.index}].createdBy"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderQueryInvDtls[${status.index}].createdTs"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderQueryInvDtls[${status.index}].modifiedBy"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderQueryInvDtls[${status.index}].modifiedTs"/></td>
						          <td style="display: none;"><form:hidden path="orderQueryInvDtls[${status.index}].id" /><td>
						        </tr>
					       </c:forEach>
                        </tbody>
                    </table>
                    <div class="d-flex justify-content-end mt-3">
                        <button type="button" class="btn btn-sm btn-secondary me-2" id="queryAddRowButton">Add Row</button>
                        <button class="btn btn-primary btn-sm" id="querySaveButton">Save</button>
                   </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Section 8: Task Details -->
    <div class="container border border-dark p-2 mt-1">
        <div class="card">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <span>Task Details</span>
            </div>
            <div class="card-body">
                <table class="table table-sm table-bordered">
                    <thead class="">
                        <tr>
                            <th>Sl.No</th>
                            <th>Task Description</th>
                            <th>Category</th>
                            <th>Status</th>
                            <th>Created By</th>
                            <th>Created Date</th>
                            <th>Completed By</th>
                            <th>Completed Date</th>
                        </tr>
                    </thead>
                    <tbody>
                       <c:set var="counter" value="1" />
	                   <c:forEach var="task" items="${order.orderTaskDtls}">
	                      <tr>
	                    	<td>${counter}</td>
					        <td>${task.taskDesc}</td>
					        <td>${task.category}</td>
					        <td>${task.status}</td>
					        <td>${task.createdBy}</td>
					        <td><fmt:formatDate value="${task.createdTs}" pattern="MM/dd/yyyy"/> </td>
					        <td>${task.completedBy}</td>
					        <td><fmt:formatDate value="${task.completedTs}" pattern="MM/dd/yyyy"/> </td>
		       			  </tr>
	      			  	  <c:set var="counter" value="${counter + 1}" />
	      			   </c:forEach>
                    </tbody>
                </table>
                <div class="d-flex justify-content-end">
                	<button type="button" class="btn btn-sm btn-warning " data-bs-toggle="modal" data-bs-target="#taskDtlsModal">Add</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Section 8: Add new - Task Details Modal -->
    <div class="modal fade" id="taskDtlsModal" tabindex="-1"  aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center" id="taskDtlsModal">Task Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-bordered">
                        <thead>
                            <tr>
                                <th>Sl.No</th>
	                            <th>Task Description</th>
	                            <th>Category</th>
	                            <th>Status</th>
	                            <th>Created By</th>
	                            <th>Created Date</th>
	                            <th>Completed By</th>
	                            <th>Completed Date</th>
	                        </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="task" items="${order.orderTaskDtls}" varStatus="status">
	                            <tr>
	                              <td>${status.index + 1}</td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].taskDesc"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].category"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].status"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].createdBy"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].createdTs"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].completedBy"/></td>
						          <td><form:input type="text" class="form-control form-control-sm" path="orderTaskDtls[${status.index}].completedTs"/></td>
						          <td style="display: none;"><form:hidden path="orderTaskDtls[${status.index}].id" /></td>
						        </tr>
					    	</c:forEach>
                        </tbody>
                    </table>
                    <div class="d-flex justify-content-end mt-3">
                        <button type="button" class="btn btn-secondary btn-sm me-2" id="taskAddRowButton">Add Row</button>
                        <button class="btn btn-primary btn-sm" id="taskSaveButton">Save</button>
                   </div>
                </div>
            </div>
        </div>
    </div>

     <!-- Section 9: Courthouse Examiner Order Form Details -->
    <div class="container border border-dark p-2 mt-1">
        <div class="card">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <span>Courthouse Examiner Order Form Details</span>
            </div>
            <div class="card-body">
                <table class="table table-sm table-bordered">
                    <thead>
                        <tr>
                            <th>Sl. No</th>
                            <th>Order Form No</th>
                            <th>Status</th>
                            <th>CE Name</th>
                            <th>Query</th>
                            <th>CE Order Type</th>
                            <th>Order Sent Date</th>
                            <th>Link View Date</th>
                            <th>ETA Date</th>
                            <th>Received</th>
                            <th>Amt.</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Add dynamic rows here -->
                    </tbody>
                </table>
                <div class="d-flex justify-content-end mt-1">
                    <!-- <button type="button" class="btn btn-warning btn-xs me-2" data-bs-toggle="modal" data-bs-target="#viewCeModal">View CEs</button> -->
                   <button type="button" class="btn btn-sm btn-warning"  data-bs-toggle="modal" data-bs-target="#">Add</button>
                </div>
            </div>
        </div>
    </div>
    
   
   

<%--   
    <!-- Section 9: View CE Modal-->
    <div class="modal fade" id="viewCeModal" tabindex="-1" aria-hidden="true">
	    <div class="modal-dialog modal-lg">
	        <div class="modal-content">
	            <form action="">
	                <div class="modal-header">
	                    <h5 class="modal-title w-100 text-center">CE</h5>
	                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	                </div>
	                <div class="modal-body table-responsive">
	                    <table class="table table-bordered">
	                        <thead>
	                            <tr>
	                                <th>Sl.No</th>
	                                <th>LA NAME</th>
	                                <th>DEED/LOV</th>
	                                <th>Current Owner</th>
	                                <th>Two Owner</th>
	                                <th>FC Report</th>
	                                <th>20yr</th>
	                                <th>30yr</th>
	                                <th>40yr</th>
	                                <th>50yr</th>
	                                <th>60yr</th>
	                                <th>FULL</th>
	                                <th>Closing Update</th>
	                                <th>TAXES</th>
	                                <th>JUDG/PROBATE</th>
	                                <th>DOC RETRIVEL</th>
	                                <th>COPY COST</th>
	                                <th>E&O DATE</th>
	                                <th>#Orders</th>
	                                <th>Priority</th>
	                            </tr>
	                        </thead>
	                        <tbody>
	                            <!-- Add dynamic rows here -->
	                        </tbody>
	                 
	                </div>
	                <div class="modal-footer">
	                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
	                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal">Save</button>
	                </div>
	            </form>
	        </div>
	    </div>
	</div>  --%> 
	

	<!-- Section 10: Search Section  -->

	<!-- Section 10: Buttons Section -->
    <div class="container border border-dark p-2 mt-1">
    	<div class="table-responsive">
    		<table class="table table-sm">
    			<tbody class="bg-secondary">
    				<tr>
    					<td><button type="button" class="btn btn-sm btn-primary" id="searchBtnId"
    						 data-bs-toggle="modal" data-bs-target="#searchActionModal">--Search--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="firstlevelsearchBtnId"
    						 data-bs-toggle="modal" data-bs-target="#searchActionModal">--1st Level Search Proof--</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="searchProofBtnId"
    						data-bs-toggle="modal" data-bs-target="#searchActionModal">--Search Proof--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="searchAddlBtnId"
    						 data-bs-toggle="modal" data-bs-target="#searchActionModal">--Search Additional--</button></td>
    				</tr>
    				<tr>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'SEARCH' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'SEARCH' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'FIRST_LEVEL_SEARCH' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'FIRST_LEVEL_SEARCH' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'SEARCH_PROOF' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'SEARCH_PROOF' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'SEARCH_ADDITIONAL' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'SEARCH_ADDITIONAL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    				</tr>
    				<tr>
    					<td><button type="button" class="btn btn-sm btn-primary" id="abstId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--Abst--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="abstfirstlvlId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--1st Level Abst Proof--</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="abstProofId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--Abst Proof--</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="abstReviewId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--Abst Review--</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="abstAddlId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">-Abst Additional-</button></td>
    				</tr>
    				<tr>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'ABSTRACT' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'ABSTRACT' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'FIRST_LEVEL_ABSTRACT' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'FIRST_LEVEL_ABSTRACT' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'ABSTRACT_PROOF' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'ABSTRACT_PROOF' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'ABSTRACT_REVIEW' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'ABSTRACT_REVIEW' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'ABSTRACT_ADDITIONAL' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'ABSTRACT_ADDITIONAL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    				</tr>
    				<tr>
    					<td><button type="button" class="btn btn-sm btn-primary" id="taxId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">TAX Call/Entry</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="taxDlId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">TAX DL/Entry</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="taxProofId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">TAX Proofing(Online)</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="taxProfCallId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">TAX Proofing(Calling)</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="taxMiscId" 
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">TAX Misc/Query/Copies</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="miscId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">Miscellaneous</button></td>
    				</tr>
    				<tr>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'TAX_CALL' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'TAX_CALL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'TAX_DL' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'TAX_DL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'TAX_PROOF_ONLINE' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'TAX_PROOF_ONLINE' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'TAX_PROOF_CALL' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'TAX_PROOF_CALL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'TAX_MISC' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'TAX_MISC' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'MISCELLANEOUS' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'MISCELLANEOUS' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    				</tr>
    				<tr>
    					<td><button type="button" class="btn btn-sm btn-primary" id="judSearchId" 
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD Search--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="judSearchAbstProofId"  
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD Search/Abst Proof--</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="judAbstId" 
    							    data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD Abst--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="judPiCjScId" 
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD(PI/CJ/SC/TL) Order--</button></td>
    				</tr>
    				<tr>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_SEACH' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_SEARCH' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_SEARCH_ABST_PROOF' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_SEARCH_ABST_PROOF' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_ABSTRACT' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_ABSTRACT' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_PI_CJ_SC_TL' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_PI_CJ_SC_TL' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    				</tr>
    				<tr>
    					<td><button type="button" class="btn btn-sm btn-primary" id="judPiCjScRcvdId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD(PI/CJ/SC/TL) Rcvd/Entry--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="judCopiesId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD Copies Ordering--</button></td>
    					<td><button type="button" class="btn btn-sm btn-primary" id="judCopiesRcvdId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD Copies Rcvd/Completed--</button></td>
    					<td colspan="2"><button type="button" class="btn btn-sm btn-primary" id="judMiscId"
    								data-bs-toggle="modal" data-bs-target="#searchActionModal">--JUD Misc--</button></td>
    				</tr>
    				<tr>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_PI_CJ_SC_TL_RCVD' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_PI_CJ_SC_TL_RCVD' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_COPIES' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_COPIES' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td>
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_COPIES_RCVD' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_COPIES_RCVD' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    					<td colspan="2">
    						<c:forEach var="action" items="${order.orderUserActions}">
    							<c:if test="${action.type == 'JUD_MISCELLANEOUS' && action.status == 'START'}">
    								<c:set var="startedByUser" value="${action.createdBy}" />
    								<div class="text-danger">${action.createdBy}</div>
    							</c:if>
    							
    							<c:if test="${action.type == 'JUD_MISCELLANEOUS' && action.status == 'COMPLETE' && action.createdBy != startedByUser}">
							        <div class="text-danger">${action.createdBy} </div>
							    </c:if>
    						</c:forEach>
    					</td>
    				</tr>
    			</tbody>
    		</table>
    	</div>
    </div>


    <!-- Section 11: Comments -->
    <div class="container border border-dark p-2 mt-1">
        <table class="table table-sm table-bordered mt-3" id="commentsTable">
            <thead>
            	<tr>
	                <th>Sl.No</th>
	                <th>Comments</th>
	                <th>Created By</th>
	                <th>Created Time</th>
                </tr>
            </thead>
            <tbody>
                 <c:set var="counter" value="1" />
                 <c:forEach var="comment" items="${order.orderComments}">
                    <tr>
	                  	<td>${counter}</td>
	                  	<td>
			               <form:textarea rows="3" cols="90" class="form-control form-control-sm flex-grow-1" path="orderComments[${counter-1}].comments" readonly="true"/>
			            </td>
				        <td><form:input type="text" class="form-control form-control-sm" path="orderComments[${counter-1}].createdBy" readonly="true"/></td>
				        <td><form:input type="text" class="form-control form-control-sm" path="orderComments[${counter-1}].createdTs" readonly="true"/></td>
				        <td style="display: none;"><form:hidden path="orderComments[${counter-1}].id" /></td>
      			   </tr>
    			  <c:set var="counter" value="${counter + 1}" />
    			  </c:forEach>
            </tbody>
        </table>
        <div class="d-flex justify-content-end">
             <button type="button" class="btn btn-sm btn-warning float-end" id="commentsButton">Comments</button>
         </div>
        <div id="commentsSection" style="display:none;">
            <textarea class="form-control form-control-sm mt-2" rows="3" id="commentInput"
                        placeholder="Add your comment here"></textarea>
            <button type="button" class="btn btn-warning btn-sm mt-2" id="addComment">Add</button>
        </div>
    </div>


    <!-- Section 12: File Path -->
    <div class="container border border-dark p-2 mt-1">
        <div class="copy-container">
	       <!--  <input type="file" id="fileInput" onchange="handleFileSelect(event)"> -->
	        File Path:
	        <form:input type="text" path="filePath"  placeholder="Enter a File URL" />
	        <button type="button" onclick="copyToClipboard()" class="btn"> <i class="fas fa-copy"></i></button>
    	</div>
        
    </div>

    <!-- Section 13: Notes -->
    <div class="container border border-dark p-2 mt-1">
        <label for="note" class="form-label">Note:</label>
        <form:textarea class="form-control form-control-sm" path="notes" rows="3" />
    </div>
    
     <!-- Section 14: Invoice Section -->
    <div class="container border border-dark p-2 mt-1">
        <div class="card">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <span>Invoice Details</span>
			    <div class="bg-secondary bg-secondary bg-opacity-25">
				    <div class="d-flex justify-content-end">
				        <c:if test="${not empty order.orderInvoice}">
				        	<a href="${pageContext.request.contextPath}/orders/${orderId}/invoice/download" class="btn btn-sm btn-warning m-1">Download</a>
				        </c:if>
				        <a href="${pageContext.request.contextPath}/orders/invoice/${orderId}" class="btn btn-sm btn-warning m-1">Update</a>
				    </div>
				</div>
            </div>
            <div class="card-body">
                <table class="table table-sm table-bordered table-responsive">
                    <thead>
                        <tr>
                        	<!-- <th>Our Ref No</th>
                            
                            <th>Client Id</th>
                            <th>Email</th> -->
                            <th>Cust Ref No</th>
                            <th>Received Dt</th>
                            <th>Due Dt</th>
                            <th>Sent Dt</th>
                            <th>Invoice Attached</th>
                            <th>Payment Status</th>
                            <th>Tot Addl Cost</th>
                            <th>Fee Approvals</th>
                            <th>Exemptions</th>
                            <th>Search Cost</th>
                            <th>Other Cost</th>
                            <th>Tot Charges</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${order.orderInvoice != null}">
					        <tr>
					        	<td>${order.custRefNo}</td>
					        	<td><fmt:formatDate value="${order.receivedDt}" pattern="MM/dd/yyyy"/> </td>
					        	<td><fmt:formatDate value="${order.dueDt}" pattern="MM/dd/yyyy"/> </td>
					        	<td><fmt:formatDate value="${order.sentDt}" pattern="MM/dd/yyyy"/> </td>
					            <td>
								    <c:choose>
								        <c:when test="${order.orderInvoice.invAttached == false}">No</c:when>
								        <c:otherwise>Yes</c:otherwise>
								    </c:choose>
								</td>
					            <td>${order.orderInvoice.payStatus}</td>
					            <td>${order.orderInvoice.totAddlCost}$</td>
					            <td>${order.orderInvoice.feeApproval}$</td>
					            <td>
								    <c:choose>
								        <c:when test="${order.orderInvoice.exemptions == false}">No</c:when>
								        <c:otherwise>Yes</c:otherwise>
								    </c:choose>
								</td>
					            <td>${order.orderInvoice.searchCost}$</td>
					            <td>${order.orderInvoice.otherCost}$</td>
					            <td>${order.orderInvoice.totChg}$</td>
					        </tr>
					    </c:if>
                    </tbody>
                </table>
                <c:if test="${order.orderInvoice != null}">
	                <div class="d-flex justify-content-end">
		             	<button type="button" class="btn btn-sm btn-warning float-end" id="invoieCommentsButton">Comments</button>
			         </div>
		         </c:if>
		        <div id="invoiceCommentsSection" style="display:none;">
		            <textarea class="form-control form-control-sm mt-2" rows="3" id="invoiceCommentInput"
		                        placeholder="Add your comment here"></textarea>
		            <button type="button" class="btn btn-sm btn-warning mt-2" id="addInvoiceComment">Add</button>
		        </div>
            </div>
	    </div>
    </div>
    
    <div class="container border border-dark p-2 mt-1">
        <table class="table table-sm table-bordered mt-3" id="invoiceCommentsTable">
            <thead>
            	<tr>
	                <th>Sl.No</th>
	                <th>Comments</th>
	                <th>Created By</th>
	                <th>Created Time</th>
                </tr>
            </thead>
            <tbody>
                 <c:set var="counter" value="1" />
                 <c:forEach var="comment" items="${order.orderInvoice.invoiceComments}">
                    <tr>
	                  	<td>${counter}</td>
	                  	<td>
			               <form:textarea rows="3" cols="90" class="form-control form-control-sm flex-grow-1" path="orderInvoice.invoiceComments[${counter-1}].comments" readonly="true"/>
			            </td>
				        <td><form:input type="text" class="form-control form-control-sm" path="orderInvoice.invoiceComments[${counter-1}].createdBy" readonly="true"/></td>
				        <td><form:input type="text" class="form-control form-control-sm" path="orderInvoice.invoiceComments[${counter-1}].createdTs" readonly="true"/></td>
				        <td style="display: none;"><form:hidden path="orderInvoice.invoiceComments[${counter-1}].id" /></td>
      			   </tr>
    			  <c:set var="counter" value="${counter + 1}" />
    			  </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Save Button (Bottom) -->
    <div class="container d-flex justify-content-end mt-2">
        <button class="btn btn-warning float-end">Save</button>
    </div>
</form:form>


	 <!-- Section 9: Add CE Modal -->
	<div class="modal fade" id="addCeModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	    <div class="modal-dialog modal-lg">
	        <div class="modal-content">
	        	<form:form action="/order-management/orders/${orderId}/saveCEDtls" method="post" modelAttribute="ceDtls">
	                <div class="modal-header">
	                    <h5 class="modal-title w-100 text-center">Add New CE Form</h5>
	                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	                </div>
	                <div class="modal-body">
	                    <div class="container-fluid">
	                        <div class="row">
	                            <div class="col-4">
	                               <!--  LA Help:
	                                <select class="form-select" id="laHelp">
	                                    <option selected>ALACRITY ABSTRACT AND RESEARCH LLC</option>
	                                </select> -->
	                            </div>
	                            <div class="col-4">
	                                LA Name: <form:input type="text" class="form-control" path="laName" />
	                                <form:hidden  path="id" />
	                            </div>
	                            <div class="col-4">
	                                Our Ref No:<input type="text" class="form-control" value="${order.orderRefNo}" readonly="readonly" />
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Client Order Type:<form:input type="text" class="form-control" path="clientOrderType" />
	                            </div>
	                            <div class="col-4">
	                                Product Type:
	                                <form:select class="form-select" path="productType">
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
	                                LA Order Type:<form:input type="text" class="form-control" path="laOrderType" />
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Borrower Name:<input type="text" class="form-control" value="${order.borrowerName}" readonly="readonly"/>
	                            </div>
	                            <div class="col-4">
	                                Parcel ID: <input type="text" class="form-control" value="${order.parcelId}" readonly="readonly" />
	                            </div>
	                            <div class="col-4">
	                                Buyer Name: <input type="text" class="form-control" value="${order.buyerName}" readonly="readonly" />
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Township:<form:input type="text" class="form-control" path="townShip" />
	                            </div>
	                            <div class="col-4">
	                                Address 1:<form:textarea  class="form-control" path="addr1" />
	                            </div>
	                            <div class="col-4 my-4">
				                    No Address: <form:checkbox class="form-check-input" path="noAddr" />
				                </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-3">
	                                City:<input type="text" class="form-control" value="${order.city}" readonly="readonly" />
	                            </div>
	                            <div class="col-3">
	                                State: <input type="text" class="form-control" value="${order.state}" readonly="readonly"/>
	                            </div>
	                            <div class="col-3">
	                                Zipcode:<input type="text" class="form-control" value="${order.zipCode}" readonly="readonly" />
	                            </div>
	                            <div class="col-3">
	                                County:<input type="text" class="form-control" value="${order.county}" readonly="readonly" />
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Query Email ID:<form:input type="text" class="form-control" path="queryEmailId" />
	                            </div>
	                            <%-- <div class="col-4">
	                                Send Time:<form:input type="datetime-local" class="form-control" path="sendTs" />
	                            </div> --%>
	                            <div class="col-4 my-4">
	                                <form:checkbox class="form-check-input" path="rush" /> Rush
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Order Status:<input type="text" class="form-control" value="${order.status}" readonly="readonly" />
	                            </div>
	                            <%-- <div class="col-4">
	                                Create Date: <form:input type="datetime-local" class="form-control" path="createdTs" />
	                            </div> --%>
	                            <div class="col-4">
	                                Need Date:<form:input type="date" class="form-control" path="needDt" />
	                            </div>
	                        </div>
	                        <div class="row">
	
	                        </div>
	                    </div>
	                </div>
	                <div class="modal-footer">
	                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
	                    <button class="btn btn-primary" data-bs-dismiss="modal">Save</button>
	                </div>
	           </form:form>     
	        </div>
	    </div>
	</div>

	<!-- Section 10: Search section Modal -->
	<div class="modal fade" id="searchActionModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	  <div class="modal-dialog modal-lg">
	     <form:form action="/order-management/orders/${orderId}/action" method="post" modelAttribute="userAction">
		    <div class="modal-content">
		      <div class="modal-header">
		        <h5 class="modal-title">Process Order</h5>
		        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
		      </div>
		      <div class="modal-body">
		         <table class="table table-sm table-striped">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Status Desc</th>
                            <th>Done By</th>
                            <th>Date Time</th>
                        </tr>
                    </thead>
                    <tbody>
                    	<c:forEach var="action" items="${order.orderUserActions}" varStatus="status">
				         <tr>
				         	<td>${status.index + 1}</td>
				         	<td>ESTATE SEARCH: ${action.status}</td>
				         	<td>${action.createdBy}</td>
				         	<td><fmt:formatDate value="${action.createdTs}" pattern="MM/dd/yyyy HH:mm:ss"/> </td>
				         </tr>
				        </c:forEach> 
                        <tr>
                       		<c:if test="${not empty order.orderUserActions}">
                        	    <td>${order.orderUserActions.size() +1}</td>
                        		<td>
			                         <c:if test="${order.orderUserActions[order.orderUserActions.size() -1].status == 'START'}">
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('REJECT')">REJECT</button>
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('PARTIAL HOLD')">PARTIAL HOLD</button>
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('COMPLETED')">COMPLETED</button>
				                     </c:if>
				                     <c:if test="${order.orderUserActions[order.orderUserActions.size() - 1].status == 'PARTIAL HOLD'}">
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('CONTINUE')">CONTINUE</button>
				                     </c:if>
				                     <c:if test="${order.orderUserActions[order.orderUserActions.size()-1].status == 'CONTINUE'}">
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('COMPLETED')">COMPLETED</button>
				                     </c:if>
				                     <c:if test="${order.orderUserActions[order.orderUserActions.size() - 1].status == 'COMPLETED'}">
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('RESTART')">RESTART</button>
				                     </c:if>
				                     <c:if test="${order.orderUserActions[order.orderUserActions.size() - 1].status == 'RESTART'}">
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('REJECT')">REJECT</button>
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('PARTIAL HOLD')">PARTIAL HOLD</button>
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('COMPLETED')">COMPLETED</button>
				                     </c:if>
				                      <c:if test="${order.orderUserActions[order.orderUserActions.size() - 1].status == 'REJECT'}">
				                        <button class="btn btn-sm btn-success me-2" onclick="setActionStatus('RESTART')">RESTART</button>
				                     </c:if>
			                    </td>
                        	</c:if>
                        	<c:if test="${empty order.orderUserActions}">
                        		<td>1</td>
                        		<td><button class="btn btn-sm btn-success me-2">START</button></td>
                        	</c:if>
                        	<form:hidden id="actionStatus" path="status" value="START"/>
                        	<form:hidden id="actionType" path="type"  value="SEARCH"/>
                        	<td><form:input path="createdBy" value="${sessionScope.username}" readonly="true" /> </td>
                        	<td><form:input path="createdTs" value="${sessionScope.loggedInTime}" readonly="true"  /> </td>
                        </tr>
                    </tbody>
                </table>
		      </div>
		      <div class="modal-footer">
		        <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Close</button>
		      </div>
		    </div>
	      </form:form>
	  </div>
	</div>
    
</div>

<%@ include file="/WEB-INF/includes/footer.jsp" %>
 
 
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
    const formattedDate = month+'/'+day+'/'+year+' '+hours+":"+minutes+":"+seconds;
    console.log("Today's Date: " + formattedDate);
    
    document.addEventListener("DOMContentLoaded", function() {
    	 
    	$('#firstlevelsearchBtnId').on('click', function () {
    		$('#actionType').val('FIRST_LEVEL_SEARCH');
    	});
    	$('#searchProofBtnId').on('click', function () {
    		$('#actionType').val('SEARCH_PROOF');
        });
        $('#searchAddlBtnId').on('click', function () {
        	$('#actionType').val('SEARCH_ADDITIONAL');
        });
        
        $('#abstId').on('click', function () {
    		$('#actionType').val('ABSTRACT');
    	});
    	$('#abstfirstlvlId').on('click', function () {
    		$('#actionType').val('FIRST_LEVEL_ABSTRACT');
        });
        $('#abstProofId').on('click', function () {
        	$('#actionType').val('ABSTRACT_PROOF');
        });
        $('#abstReviewId').on('click', function () {
    		$('#actionType').val('ABSTRACT_REVIEW');
    	});
    	$('#abstAddlId').on('click', function () {
    		$('#actionType').val('ABSTRACT_ADDITIONAL');
        });

        $('#taxId').on('click', function () {
        	$('#actionType').val('TAX_CALL');
        });
        $('#taxDlId').on('click', function () {
        	$('#actionType').val('TAX_DL');
        });
        $('#taxProofId').on('click', function () {
        	$('#actionType').val('TAX_PROOF_ONLINE');
        });
        $('#taxProofCallId').on('click', function () {
        	$('#actionType').val('TAX_PROOF_CALL');
        });
        $('#taxMiscId').on('click', function () {
        	$('#actionType').val('TAX_MISC');
        });
        $('#miscId').on('click', function () {
        	$('#actionType').val('MISCELLANEOUS');
        });
        
        $('#judSearchId').on('click', function () {
        	$('#actionType').val('JUD_SEARCH');
        });
        $('#judSearchAbstProofId').on('click', function () {
        	$('#actionType').val('JUD_SEARCH_ABST_PROOF');
        });
        $('#judAbstId').on('click', function () {
        	$('#actionType').val('JUD_ABSTRACT');
        }); 
        $('#judPiCjScId').on('click', function () {
        	$('#actionType').val('JUD_PI_CJ_SC_TL');
        });
        
        $('#judPiCjScRcvdId').on('click', function () {
        	$('#actionType').val('JUD_PI_CJ_SC_TL_RCVD');
        });
        $('#judCopiesId').on('click', function () {
        	$('#actionType').val('JUD_COPIES');
        });
        $('#judCopiesRcvdId').on('click', function () {
        	$('#actionType').val('JUD_COPIES_RCVD');
        });
        $('#judMiscId').on('click', function () {
        	$('#actionType').val('JUD_MISCELLANEOUS');
        });
    });
    
    
	
	// Add Row functionality for Additional Costs
    document.getElementById('addRowButton').addEventListener('click', function () {
        const tableBody = document.querySelector('#additionalCostsModal table tbody');
        const newRow = tableBody.insertRow();
	    const columns = [ 'Sl.No', 'costDesc', 'cost',  'copies', 'createdBy', 'createdTs', 'modifiedBy',  'modifiedTs'];
	       
        columns.forEach((columnName, index) => {
           const cell = newRow.insertCell(index);

           if (index === 0) {
               cell.innerHTML = tableBody.rows.length;
           } else {
               const input = document.createElement('input');
               input.type = 'text';
               input.className = 'form-control form-control-sm';
               input.setAttribute('name', 'orderAddlCosts[' + (tableBody.rows.length-1) + '].'+columnName);
               
               if(columnName === 'createdBy' || columnName === 'modifiedBy') {
            	   input.value = loggedInUser;
            	   input.readOnly = true;
               }
               if(columnName === 'createdTs' || columnName === 'modifiedTs') {
            	   input.value = formattedDate;
            	   input.readOnly = true;
               }
               cell.appendChild(input);
           }
       });
   });


    
    // Add Row functionality for PIP
    document.getElementById('pipAddRowButton').addEventListener('click', function () {
        const tableBody = document.querySelector('#pipModal table tbody');
        const newRow = tableBody.insertRow();
	    const columns = [ 'Sl.No', 'issueType', 'subject',  'status', 'createdBy', 'createdTs', 'modifiedBy',  'modifiedTs'];
	       
        columns.forEach((columnName, index) => {
           const cell = newRow.insertCell(index);

           if (index === 0) {
               cell.innerHTML = tableBody.rows.length;
           } else {
               const input = document.createElement('input');
               input.type = 'text';
               input.className = 'form-control form-control-sm';
               input.setAttribute('name', 'orderPIPDtls[' + (tableBody.rows.length-1) + '].'+columnName);
               
               if(columnName === 'createdBy' || columnName === 'modifiedBy') {
            	   input.value = loggedInUser;
            	   input.readOnly = true;
               }
               if(columnName === 'createdTs' || columnName === 'modifiedTs') {
            	   input.value = formattedDate;
            	   input.readOnly = true;
               }
               cell.appendChild(input);
           }
       });
   });

   //Add Row functionality for Query Involvement Detials
   document.getElementById('queryAddRowButton').addEventListener('click', function () {
      const tableBody = document.querySelector('#queryInvDtlsModal table tbody');
      const newRow = tableBody.insertRow();
      const columns = ['Sl.No', 'queryDesc',  'queryType', 'createdBy', 'createdTs', 'modifiedBy',  'modifiedTs'];
      
      columns.forEach((columnName, index) => {
          const cell = newRow.insertCell(index);

          if (index === 0) {
              cell.innerHTML = tableBody.rows.length;
          } else {
              const input = document.createElement('input');
              input.type = 'text';
              input.className = 'form-control form-control-sm';
              input.setAttribute('name', 'orderQueryInvDtls[' + (tableBody.rows.length-1) + '].'+columnName);
              
              if(columnName === 'createdBy' || columnName === 'modifiedBy') {
           	   input.value = loggedInUser;
           	   input.readOnly = true;
              }
              if(columnName === 'createdTs' || columnName === 'modifiedTs') {
           	   input.value = formattedDate;
           	   input.readOnly = true;
              }
              
              cell.appendChild(input);
          }
      });
   });

   //Add Row functionality for Task Detials
   document.getElementById('taskAddRowButton').addEventListener('click', function () {
       const tableBody = document.querySelector('#taskDtlsModal table tbody');
       const newRow = tableBody.insertRow();
       const columns = ['Sl.No', 'taskDesc', 'category','status', 'createdBy', 'createdTs', 'completedBy',  'completedTs'];
		
		columns.forEach((columnName, index) => {
			  const cell = newRow.insertCell(index);
			
			  if (index === 0) {
			      cell.innerHTML = tableBody.rows.length;
			  } else {
			  	   const input = document.createElement('input');
			      input.type = 'text';
			      input.className = 'form-control form-control-sm';
			      input.setAttribute('name', 'orderTaskDtls[' + (tableBody.rows.length-1) + '].'+columnName);
			      
			      if(columnName === 'createdBy' || columnName === 'completedBy') {
	           	   input.value = loggedInUser;
	           	   input.readOnly = true;
	              }
	              if(columnName === 'createdTs' || columnName === 'completedTs') {
	           	   input.value = formattedDate;
	           	   input.readOnly = true;
	              }
			      cell.appendChild(input);
			  }
		});
   });
   
   document.getElementById('commentsButton').addEventListener('click', function () {
       const commentsSection = document.getElementById('commentsSection');
       commentsSection.style.display = commentsSection.style.display === 'none' ? 'block' : 'none';
   });

   document.getElementById('addComment').addEventListener('click', function () {
       const commentInput = document.getElementById('commentInput');
       const commentText = commentInput.value.trim();

       if (commentText !== '') {
           addCommentRow(commentText,"commentsTable", "orderComments");
           commentInput.value = '';
           document.getElementById('commentsSection').style.display='none';
       } else {
           alert('Please enter a comment.');
       }
   });
   
   
   /* document.getElementById('').addEventListener('click', function () {
	   alert(1);
	   const actionType = document.getElementById('actionType');
	   alert("actionType"+ actionType);
	   actionType.value = "SEARCH";
   } */
   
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
			      input.setAttribute('name', pathVar +'[' + (tableBody.rows.length-1) + '].'+columnName);
			      input.value = commentText;
			      
			      if(columnName === 'createdBy') {
	           	   input.value = loggedInUser;
	           	   input.readOnly = true;
	              }
	              if(columnName === 'createdTs') {
	           	   input.value = formattedDate;
	           	   input.readOnly = true;
	              }
			      cell.appendChild(input);
			  }
		});
   }
   
   function setActionStatus(type, status) {
       const actionStatusField = document.getElementById('actionStatus');
       if (actionStatusField) {
           actionStatusField.value = status;
           console.log(`Action status updated to: ${status}`);
       } else {
           console.error('Hidden actionStatus field not found!');
       }
   }
   
   
   //Invoice Comments
   document.getElementById('invoieCommentsButton').addEventListener('click', function () {
       const commentsSection = document.getElementById('invoiceCommentsSection');
       commentsSection.style.display = commentsSection.style.display === 'none' ? 'block' : 'none';
   });

   // Handle comment submission
   document.getElementById('addInvoiceComment').addEventListener('click', function () {
       const commentInput = document.getElementById('invoiceCommentInput');
       const commentText = commentInput.value.trim();

       if (commentText !== '') {
           addCommentRow(commentText,"invoiceCommentsTable","orderInvoice.invoiceComments");
           commentInput.value = ''; // Clear the input field
           document.getElementById('invoiceCommentsSection').style.display='none';
       } else {
           alert('Please enter a comment.');
       }
   });
   
   //Function to handle file input selection and display file URL
   function handleFileSelect(event) {
       const fileInput = event.target;
       const fileUrl = document.getElementById('fileUrl');

       if (fileInput.files.length > 0) {
           const filePath = fileInput.value; // This gets the file path or URL
           fileUrl.value = filePath;         // Display the file path in the text field
       }
   }

   //Function to copy file URL to clipboard
   function copyToClipboard() {
       const fileUrl = document.getElementById('fileUrl');
       fileUrl.select();
       fileUrl.setSelectionRange(0, 99999); // For mobile devices
       document.execCommand('copy');

       alert('Copied: ' + fileUrl.value);   // Show alert that the file path is copied
   }

</script>
	
</body>
</html>
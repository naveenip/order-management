<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>   
    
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

        .btn-xs {
            padding: 1px 4px;
            font-size: 6px;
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

         .custom-panel {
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
        }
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
<%@ include file="/WEB-INF/includes/header.jsp" %>

<div class="container mt-2 border border-dark p-3">
<form:form  action="saveOrder" method="post" modelAttribute="order">
     
	<!-- Section 1: Main Details -->
	<div class="container">
	    <div class="d-flex justify-content-end mb-1">
	        <button class="btn btn-warning btn-xs float-end">Save</button>
	    </div>
	    <div class="card">
	        <div class="card-header bg-primary text-white">
	            Intranet Site - Order Main
	        </div>
	        <div class="card-body">
	            <div class="row mb-1">
	                <div class="col-md-2">
	                    Our Ref No<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="orderRefNo" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Client ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="clientId" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust ID<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="custId" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust Ref No<span class="text-danger">*</span>:
	                    <form:input type="text" class="form-control form-control-sm" path="custRefNo" required="true"/>
	                </div>
	                <div class="col-md-2">
	                    Cust Order Type:
	                    <form:select class="form-select form-select-sm" path="orderType">
	                        <option>Select Order Type</option>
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
	                    <form:select class="form-select form-select-sm" path="propertyType" required="true">
	                        <option>Select Type</option>
	                        <option>Residential</option>
	                        <option>Commercial</option>
	                        <option>Condominium</option>
	                    </form:select>
	                </div>
	            </div>
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    Order Category:
	                    <form:select class="form-select form-select-sm" path="orderCategory">
	                        <option>General</option>
	                        <option>Closing Update</option>
	                        <option>Rush</option>
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Borrower Name:
	                    <form:input type="text" class="form-control form-control-sm" path="borrowerName" />
	                </div>
	                <div class="col-md-2">
	                    Parcel ID:
	                    <form:input type="text" class="form-control form-control-sm" path="parcelId" />
	                </div>
	                <div class="col-md-2">
	                    Buyer Name:
	                    <form:input type="text" class="form-control form-control-sm" path="buyerName" />
	                </div>
	                <div class="col-md-2">
	                    Desired Effect Date:
	                    <form:input type="date" class="form-control form-control-sm" path="desiredEffDt" />
	                </div>
	                <div class="col-md-2">
	                    Received Date:
	                    <form:input type="date" class="form-control form-control-sm" path="receivedDt" />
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
	                    <form:input type="text" class="form-control form-control-sm" path="city" />
	                </div>
	                <div class="col-md-2">
	                    Zip Code:
	                    <form:input type="text" class="form-control form-control-sm" path="zipCode" />
	                </div>
	            </div>    
	            <div class="row mb-1">
	            	<div class="col-md-2">
	                    State:
	                    <form:select id="state" class="form-select form-select-sm" path="state">
	                        <form:option value="">Select a State</form:option>
	                        <form:options items="${states}" />
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    County:
	                    <form:select id="county" class="form-select form-select-sm" path="county">
	                        <form:option value="">Select a County</form:option>
            				<!-- Counties will be populated based on state selection -->
	                    </form:select>
	                </div>
	                <div class="col-md-2">
	                    Address:
	                    <form:textarea class="form-control form-control-sm" path="address" />
	                </div>
	                <div class="col-md-2">
	                    Move to Status:
	                    <form:select class="form-select form-select-sm" path="status">
	                        <option>Select Status</option>
	                        <option>Process</option>
	                        <option>To be proof</option>
	                        <option>Wait Judgment</option>
	                        <option>Copies</option>
	                        <option>Taxes</option>
	                        <option>Judgment Ordered</option>
	                        <option>Judgment Received</option>
	                        <option>Move to CE</option>
	                        <option>Completed</option>
	                        <option>SENT</option>
	                    </form:select>
	                </div>
	                <div class="col-md-2"></div>
	                <div class="col-md-2 mt-5">
	                    <a href="${pageContext.request.contextPath}/orders/abstract"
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
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].addlInfo" />
                    <label class="form-check-label">Addl Info</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].buyImgInhouse" />
                    <label class="form-check-label" >Buy Images In House</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].paidInsite"/>
                    <label class="form-check-label" >Paid Insite</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].subscription"/>
                    <label class="form-check-label" >Subscription</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].titlePolicy"/>
                    <label class="form-check-label" >Title Policy</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].problematicFile"/>
                    <label class="form-check-label" >Problematic File</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].dateTrace"/>
                    <label class="form-check-label" >Date Trace</label>
                </div>
            </div>
            <div class="col-sm-2 my-4">
            	<div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].prevSearched"/>
                    <label class="form-check-label">Previously Search Done</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].titlePoint"/>
                    <label class="form-check-label" >Title Point/Black Night</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].pending"/>
                    <label class="form-check-label" >Pending</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].bookSearch"/>
                    <label class="form-check-label" >Book Search</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].continuation"/>
                    <label class="form-check-label" >Continuation</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].devSearch"/>
                    <label class="form-check-label" >Developer Search</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].noOpenMortgage"/>
                    <label class="form-check-label" >No Open Mortgage</label>
                </div>
            </div>
            <div class="col-sm-2 my-4">
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].copiesDownload"/>
                    <label class="form-check-label" >Copies Download</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].reProcess"/>
                    <label class="form-check-label" >Re-Process</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].siteDown"/>
                    <label class="form-check-label" >Site Down</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].troubleToCompleteInhouse"/>
                    <label class="form-check-label" >Trouble to complete In house</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].passwordBusy"/>
                    <label class="form-check-label" >Password Busy</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderGeneralChecks[0].borrowerNotInTitle"/>
                    <label class="form-check-label" >Borrower Not In Title</label>
                </div>
            </div>
            <div class="col-sm-2">
                <h6>J & L</h6>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].fcl"/>
                    <label class="form-check-label" for="fcl">FCL</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].copies"/>
                    <label class="form-check-label" for="copies">Copies</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].judgeSiteDown"/>
                    <label class="form-check-label" for="judgeSiteDown">Judge Site Down</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].ftl"/>
                    <label class="form-check-label" for="ftl">FTL</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].jlReview"/>
                    <label class="form-check-label" for="forJLReview">For J/L Review</label>
                </div>
            </div>
            <div class="col-sm-2 my-4">
            	<div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].orderJudgement"/>
                    <label class="form-check-label" for="orderCheckJudgement">Order/Check Judgement</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].piCjSc"/>
                    <label class="form-check-label" for="piCjSc">PI/CJ/SC</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].tideland"/>
                    <label class="form-check-label" for="tideland">Tideland</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].judDl"/>
                    <label class="form-check-label" for="judFl">JudDl</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderJLChecks[0].judChkd"/>
                    <label class="form-check-label" for="judChkd">JudChkd</label>
                </div>
            </div>
            <div class="col-sm-2">
                <h6>TAX</h6>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].callTaxes"/>
                    <label class="form-check-label">Call Taxes</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].taxSiteDown"/>
                    <label class="form-check-label">Tax Site Down</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].callCopies"/>
                    <label class="form-check-label" >Call Copies/Query</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].taxCertificate"/>
                    <label class="form-check-label" >Tax Certificate</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].download"/>
                    <label class="form-check-label" >Download/Check Tac</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].taxEntered" />
                    <label class="form-check-label" >Tax Entered</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].emailSent" />
                    <label class="form-check-label" >Email Sent</label>
                </div>
                <div class="form-check">
                    <form:checkbox class="form-check-input" path="orderTaxChecks[0].partialWork"/> 
                    <label class="form-check-label" >Partial Work Done</label>
                </div>
            </div>
        </div>
    </div> 
</form:form>

    <!-- Section 3: Additional Buttons -->
    <div class="container border border-dark mt-2 p-1">
        <div class="d-flex justify-content-start">
            <button type="button" class="btn btn-warning btn-xs me-2" data-bs-toggle="modal"
                data-bs-target="#searchLinksModal">View Search Links</button>
            <button type="button" class="btn btn-warning btn-xs me-2" data-bs-toggle="modal"
                data-bs-target="#requirementsModal">Requirements</button>
            <button type="button" class="btn btn-warning btn-xs me-2"  data-bs-toggle="modal"
                data-bs-target="#historyListModal">History List</button>
            <button type="button" class="btn btn-warning btn-xs me-2" data-bs-toggle="modal"
                data-bs-target="#additionalCostsModal">Additional Costs</button>
        </div>
    </div>
    
    <!-- View Search Links -->
    <div class="modal fade" id="searchLinksModal" tabindex="-1" aria-hidden="true">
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
    <div class="modal fade" id="requirementsModal" tabindex="-1" aria-hidden="true">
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
                                    <textarea rows="10" cols="50" id="orderRequirements.deed24MonthCot"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab2" role="tabpanel" aria-labelledby="tab2-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.mortgageAssocDocs"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab3" role="tabpanel" aria-labelledby="tab3-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.judgments"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab4" role="tabpanel" aria-labelledby="tab4-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.estateSearch"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab5" role="tabpanel" aria-labelledby="tab5-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.taxes"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab6" role="tabpanel" aria-labelledby="tab6-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.platMap"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab7" role="tabpanel" aria-labelledby="tab7-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.crRow"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab8" role="tabpanel" aria-labelledby="tab8-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.pudHoa"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab9" role="tabpanel" aria-labelledby="tab9-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.bankruptcy"> </textarea>
                                </div>
                                <div class="tab-pane fade" id="tab10" role="tabpanel" aria-labelledby="tab10-tab">
                                    <textarea rows="10" cols="50" id="orderRequirements.patriot"> </textarea>
                                </div>
                            </div>
                        </div>
                    </div>
                  </div>
                </div>
                <div class="modal-footer">
                	<div class="d-flex justify-content-end mt-3">
		                 <button class="btn btn-primary btn-xs" id="reqSaveButton">Save</button>
	                 </div>
                </div>
            </div>
        </div>
    </div>

    <!-- History List Modal -->
    <div class="modal fade" id="historyListModal" tabindex="-1" aria-hidden="true">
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
                            <!-- Add dynamic rows here -->
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Additional Costs Modal -->
    <div class="modal fade" id="additionalCostsModal" tabindex="-1" aria-hidden="true">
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
                                <th>Additional Cost Desc</th>
                                <th>Cost</th>
                                <th>Copies</th>
                                <th>Created By/Date</th>
                                <th>Modified By/Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Add dynamic rows here -->
                        </tbody>
                    </table>
                </div>
                <div class="modal-footer">
                	<div class="d-flex justify-content-end mt-3">
                        <button type="button" class="btn btn-secondary btn-xs me-2" id="addRowButton">Add Row</button>
                        <button class="btn btn-primary btn-xs" id="saveButton">Save</button>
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
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Sl. No</th>
                            <th>PIP Issue Type</th>
                            <th>Subject</th>
                            <th>Status</th>
                            <th>Created By/Date</th>
                            <th>Modified By/Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Add dynamic rows here -->
                    </tbody>
                </table>
                <div class="float-end mt-1">
                    <button class="btn btn-warning btn-xs"  data-bs-toggle="modal" data-bs-target="#pipModal">Add</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- PIP Modal -->
    <div class="modal fade" id="pipModal" tabindex="-1"  aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title w-100 text-center" id="pipModal">PIP Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-sm table-bordered">
                        <thead>
                            <tr>
                                <th>Sl. No</th>
                                <th>PIP Issue Type</th>
                                <th>Subject</th>
                                <th>Status</th>
                                <th>Created By/Date</th>
                                <th>Modified By/Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Add dynamic rows here -->
                        </tbody>
                    </table>
                    <div class="d-flex justify-content-end mt-3">
                        <button class="btn btn-secondary btn-xs me-2" id="pipAddRowButton">Add Row</button>
                        <button class="btn btn-primary btn-xs" id="pipSaveButton">Save</button>
                   </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Section 5: Courthouse Examiner Order Form Details -->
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
                    <button class="btn btn-warning btn-xs me-2" data-bs-toggle="modal" data-bs-target="#viewCeModal">View CEs</button>
                   <!--  <button class="btn btn-secondary btn-xs">View PR</button> -->
                   <button class="btn btn-warning btn-xs"  data-bs-toggle="modal" data-bs-target="#addCeModal">Add</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Section 5: Add CE Modal -->
	<div class="modal fade" id="addCeModal" tabindex="-1" aria-hidden="true">
	    <div class="modal-dialog modal-lg">
	        <div class="modal-content">
	            <form action="">
	                <div class="modal-header">
	                    <h5 class="modal-title w-100 text-center">Add New CE Form</h5>
	                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
	                </div>
	                <div class="modal-body">
	                    <div class="container-fluid">
	                        <div class="row">
	                            <div class="col-4">
	                                LA Help:
	                                <select class="form-select" id="laHelp">
	                                    <option selected>ALACRITY ABSTRACT AND RESEARCH LLC</option>
	                                </select>
	                            </div>
	                            <div class="col-4">
	                                LA Name: <input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4">
	                                Our Ref No:<input type="text" class="form-control" id="ourRefNo">
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Client Order Type:<input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4">
	                                Product Type:
	                                <select class="form-select" id="laHelp">
	                                    <option selected>ALACRITY ABSTRACT AND RESEARCH LLC</option>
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
	                                </select>
	                            </div>
	                            <div class="col-4">
	                                LA Order Type:<input type="text" class="form-control" id="laName">
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Borrower Name:<input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4">
	                                Parcel ID: <input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4">
	                                Buyer Name:<input type="text" class="form-control" id="ourRefNo">
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Township:<input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4">
	                                Address 1:<textarea type="text" class="form-control" id="laName"> </textarea>
	                            </div>
	                            <div class="col-4 my-4">
	                                <input type="checkbox" class="form-check-input" id="laName"> No Address
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-3">
	                                City:<input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-3">
	                                State: <input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-3">
	                                Zipcode:<input type="text" class="form-control" id="ourRefNo">
	                            </div>
	                            <div class="col-3">
	                                County:<input type="text" class="form-control" id="laName">
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Query Email ID:<input type="text" class="form-control" id="laName"> </input>
	                            </div>
	                            <div class="col-4">
	                                Send Time:<input type="text" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4 my-4">
	                                <input type="checkbox" class="form-check-input" id="laName"> Rush
	                            </div>
	                        </div>
	                        <div class="row">
	                            <div class="col-4">
	                                Order Status:
	                                <select class="form-select" id="laHelp">
	                                    <option>Select Status</option>
	                                    <option>Process</option>
	                                    <option>To be proof</option>
	                                    <option>Wait Judgment</option>
	                                    <option>Copies</option>
	                                    <option>Taxes</option>
	                                    <option>Judgment Ordered</option>
	                                    <option>Judgment Received</option>
	                                    <option>Move to CE</option>
	                                    <option>Completed</option>
	                                    <option>SENT</option>
	                                </select>
	                            </div>
	                            <div class="col-4">
	                                Create Date: <input type="date" class="form-control" id="laName">
	                            </div>
	                            <div class="col-4">
	                                Need Date:<input type="date" class="form-control" id="ourRefNo">
	                            </div>
	                        </div>
	                        <div class="row">
	
	                        </div>
	                    </div>
	                </div>
	                <div class="modal-footer">
	                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
	                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal">Save</button>
	                </div>
	            </form>
	        </div>
	    </div>
	</div>
    
    <!-- Section 5: View CE Modal-->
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
	                    </table>
	                </div>
	                <div class="modal-footer">
	                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
	                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal">Save</button>
	                </div>
	            </form>
	        </div>
	    </div>
	</div>

	<!-- Section 6: Search Section  -->
    <div class="container border border-dark p-2 mt-1">
        <div class="custom-panel">
            <div class="custom-row">
                <div class="custom-col">
                    <div class="custom-panel-header">--Search--</div>
                   <!--  <div class="custom-button">Log</div>
                    <div class="person-name">Rashika P Naik</div> -->
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">--1st Level Search Proof--</div>
                    <!-- <div class="custom-button">Log</div>
                    <div class="person-name">Numan Shared</div> -->
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">--Search Proof--</div>
                   <!--  <div class="custom-button">Log</div>
                    <div class="person-name">Prasanth P HOP</div> -->
                </div>
                <div class="custom-col">
                	<div class="custom-panel-header">--Search Additional--</div>
                    <!-- <div class="custom-panel-header">Search Additional</div>
                    <div class="custom-button">Log</div> -->
                </div>
            </div>
        </div>
        <div class="custom-panel">
            <div class="custom-row">
                <div class="custom-col">
                    <div class="custom-panel-header">--Abst--</div>
                    <!-- <div class="custom-button">Log</div> -->
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">--1st Level Abst Proof--</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">--Abst Proof--</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">--Abst Review--</div>
                    <!-- <div class="custom-button">Log</div>
                    <div class="person-name">Rakesh V</div> -->
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">--Abst Additional--</div>
                    <!-- <div class="custom-button">Log</div>
                    <div class="person-name">Rakesh V</div> -->
                </div>
            </div>
          </div>
        <div class="custom-panel">
            <div class="custom-row">
                <div class="custom-col">
                    <div class="custom-panel-header">TAX Call/Entry</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">TAX DL/Entry</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">TAX Proofing(Online)</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">TAX Proofing/Calling</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">TAX Misc/Query/Copies</div>
                </div>
                <div class="custom-col">
                    <div class="custom-panel-header">Miscellaneous</div>
                </div>
            </div>
        </div>
        <div class="custom-panel">
           <div class="custom-row">
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD SEARCH--</div>
               </div>
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD SEARCH/ABST PROOF--</div>
               </div>
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD ABSTRACT--</div>
               </div>
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD(PI/CJ/SC/TL) ORDER--</div>
               </div>
           </div>
        </div>
        <div class="custom-panel">
           <div class="custom-row">
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD(PI/CJ/SC/TL) RCVD/ENTRY--</div>
               </div>
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD COPIES ORDERING--</div>
               </div>
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD COPIES RCVD/COMPLETED--</div>
               </div>
               <div class="custom-col">
                   <div class="custom-panel-header">--JUD MISC--</div>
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
                            <th>Created By/Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Add dynamic rows here -->
                    </tbody>
                </table>
                <div class="float-end mt-1">
                    <button class="btn btn-warning btn-xs"  data-bs-toggle="modal" data-bs-target="#queryInvDtlsModal">Add</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Section 7: Add new - Query Involvement Details Modal -->
    <div class="modal fade" id="queryInvDtlsModal" tabindex="-1"  aria-hidden="true">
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
	                            <th>Created By/Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Add dynamic rows here -->
                        </tbody>
                    </table>
                    <div class="d-flex justify-content-end mt-3">
                        <button class="btn btn-secondary btn-xs me-2" id="queryAddRowButton">Add Row</button>
                        <button class="btn btn-primary btn-xs" id="querySaveButton">Save</button>
                   </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Section 8: Comments -->
    <div class="container border border-dark p-2 mt-1">
        <table class="table table-sm table-bordered mt-3" id="commentsTable">
            <thead>
                
            </thead>
            <tbody>
                <!-- Add dynamic rows here -->
            </tbody>
        </table>
        <div class="d-flex justify-content-end">
             <button class="btn btn-warning btn-xs float-end" id="commentsButton">Comments</button>
         </div>
        <div id="commentsSection" style="display:none;">
            <textarea class="form-control form-control-sm mt-2" rows="3" id="commentInput"
                        placeholder="Add your comment here"></textarea>
            <button class="btn btn-warning btn-xs mt-2" id="addComment">Add</button>
        </div>
    </div>

    <!-- Section 9: Task Details -->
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
                            <th>Created By/Date</th>
                            <th>Completed By/Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Add dynamic rows here -->
                    </tbody>
                </table>
                <div class="d-flex justify-content-end">
                	<button class="btn btn-warning btn-xs" data-bs-toggle="modal" data-bs-target="#taskDtlsModal">Add Task</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Section 9: Add new - Task Details Modal -->
    <div class="modal fade" id="taskDtlsModal" tabindex="-1"  aria-hidden="true">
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
	                            <th>Created By/Date</th>
	                            <th>Completed By/Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Add dynamic rows here -->
                        </tbody>
                    </table>
                    <div class="d-flex justify-content-end mt-3">
                        <button class="btn btn-secondary btn-xs me-2" id="taskAddRowButton">Add Row</button>
                        <button class="btn btn-primary btn-xs" id="taskSaveButton">Save</button>
                   </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Section 10: File Path -->
    <div class="container border border-dark p-2 mt-1">
        <div class="copy-container">
	       <!--  <input type="file" id="fileInput" onchange="handleFileSelect(event)"> -->
	        File Path:
	        <input type="text" id="fileUrl"  placeholder="Enter a File URL">
	        <button onclick="copyToClipboard()" class="btn"> <i class="fas fa-copy"></i></button>
    	</div>
        
    </div>

    <!-- Section 11: Notes -->
    <div class="container border border-dark p-2 mt-1">
        <label for="note" class="form-label">Note:</label>
        <textarea class="form-control form-control-sm" id="note" rows="3"></textarea>
    </div>

    <!-- Save Button (Bottom) -->
    <div class="container d-flex justify-content-end mt-2">
        <button class="btn btn-warning btn-xs float-end">Save</button>
    </div>
    
</div>
 
 
 
 
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

    $('#state').change(function() {
        var selectedState = $(this).val();
        var counties = ${stateCountyMap};
        
        $('#county').empty();
        if (selectedState in counties) {
            var countyList = counties[selectedState];
            $.each(countyList, function(index, county) {
                $('#county').append('<option value="' + county + '">' + county + '</option>');
            });
        }
    });
	
    document.getElementById('commentsButton').addEventListener('click', function () {
        const commentsSection = document.getElementById('commentsSection');
        commentsSection.style.display = commentsSection.style.display === 'none' ? 'block' : 'none';
    });

    let commentCount = 0; // Initialize comment count

    // Function to add a new comment row
    function addCommentRow(commentText) {
        const tableBody = document.getElementById('commentsTable').getElementsByTagName('tbody')[0];
        const newRow = tableBody.insertRow();
        commentCount++; // Increment comment count

        // Create cells
        const cell1 = newRow.insertCell(0);
        const cell2 = newRow.insertCell(1);
        const cell3 = newRow.insertCell(2);
        const cell4 = newRow.insertCell(3);

        // Get current date and time
        const now = new Date();
        const formattedDate = now.toLocaleString();

        // Fill cells with content
        cell1.innerHTML = commentCount;
        cell2.innerHTML = commentText;
        cell3.innerHTML = 'User'; // Replace with actual user if available
        cell4.innerHTML = formattedDate;

        document.getElementById('commentsSection').style.display='none';
    }

    // Handle comment submission
    document.getElementById('addComment').addEventListener('click', function () {
        const commentInput = document.getElementById('commentInput');
        const commentText = commentInput.value.trim();

        if (commentText !== '') {
            addCommentRow(commentText);
            commentInput.value = ''; // Clear the input field
        } else {
            alert('Please enter a comment.');
        }
    });
    
    // Add Row functionality for Additional Costs
    document.getElementById('addRowButton').addEventListener('click', function () {
	    const tableBody = document.querySelector('#additionalCostsModal table tbody');
	    const newRow = tableBody.insertRow();
	    const columns = [
	        'Sl.No', 
	        'costDesc', 
	        'cost', 
	        'copies',
	        'Created By/Date', 
	        'Modified By/Date'
	    ];
	
	    columns.forEach((columnName, index) => {
		    const cell = newRow.insertCell(index);
		
		    if (index === 0) {
		        cell.innerHTML = tableBody.rows.length; //Automatically incrementing Sl.No
		    } else if(columnName === 'Created By/Date' || columnName === 'Modified By/Date') {
		    	cell.innerHTML = document.getElementById('loggedInUser').value + '<br>' 
		    							+  new Date().toLocaleString() ;
		    } else {
		    	const input = document.createElement('input');
		        input.type = 'text';
		        input.className = 'form-control form-control-sm';
		        input.setAttribute('path', 'orderAddlCosts[' + (tableBody.rows.length-1) + '].'+columnName);
		        cell.appendChild(input);
		    }
		});
	});
    
    // Save functionality for Additional Costs
    document.getElementById('saveButton').addEventListener('click', function () {
        alert('Additional Costs saved!'); // Dummy save function
    });
    
    // Add Row functionality for PIP
    document.getElementById('pipAddRowButton').addEventListener('click', function () {
        const tableBody = document.querySelector('#pipModal table tbody');
        const newRow = tableBody.insertRow();
	    const columns = [
	           'Sl.No', 
	           'issueType', 
	           'subject', 
	           'status',
	           'Created By/Date', 
	           'Modified By/Date'
	    ];
	       
        columns.forEach((columnName, index) => {
           const cell = newRow.insertCell(index);

           if (index === 0) {
               cell.innerHTML = tableBody.rows.length; //Automatically incrementing Sl.No
           } else if(columnName === 'Created By/Date' || columnName === 'Modified By/Date') {
               cell.innerHTML = document.getElementById('loggedInUser').value + '<br>' 
                                       +  new Date().toLocaleString() ;
           } else {
               const input = document.createElement('input');
               input.type = 'text';
               input.className = 'form-control form-control-sm';
               input.setAttribute('path', 'orderPIPDtls[' + (tableBody.rows.length-1) + '].'+columnName);
               cell.appendChild(input);
           }
       });
   });

   document.getElementById('pipSaveButton').addEventListener('click', function () {
        alert('PIP Details saved!'); // Dummy save function
   });
   
 	// Add Row functionality for Query Involvement Detials
   document.getElementById('queryAddRowButton').addEventListener('click', function () {
      const tableBody = document.querySelector('#queryInvDtlsModal table tbody');
      const newRow = tableBody.insertRow();
   
      const columns = [
          'Sl.No', 
          'queryDesc', 
          'queryType', 
          'Created By/Date'
      ];
      
      columns.forEach((columnName, index) => {
          const cell = newRow.insertCell(index);

          if (index === 0) {
              cell.innerHTML = tableBody.rows.length;
          } else if(columnName === 'Created By/Date') {
              cell.innerHTML = document.getElementById('loggedInUser').value + '<br>' 
                                      +  new Date().toLocaleString() ;
          } else {
              const input = document.createElement('input');
              input.type = 'text';
              input.className = 'form-control form-control-sm';
              input.setAttribute('path', 'orderQueryInvDtls[' + (tableBody.rows.length-1) + '].'+columnName);
              cell.appendChild(input);
          }
      });
   });

  
   document.getElementById('querySaveButton').addEventListener('click', function () {
       alert('Query Involvement Details saved!'); // Dummy save function
   });
   
   // Add Row functionality for Task Detials
   document.getElementById('taskAddRowButton').addEventListener('click', function () {
       const tableBody = document.querySelector('#taskDtlsModal table tbody');
       const newRow = tableBody.insertRow();
       const columns = [
		  'Sl.No', 
		  'taskDesc', 
		  'category',
		  'status',
		  'Created By/Date',
		  'Completed By/Date'
		];
		
		columns.forEach((columnName, index) => {
			  const cell = newRow.insertCell(index);
			
			  if (index === 0) {
			      cell.innerHTML = tableBody.rows.length;
			  } else if(columnName === 'Created By/Date') {
			  	cell.innerHTML = document.getElementById('loggedInUser').value + '<br>' 
			  							+  new Date().toLocaleString() ;
			  } else {
			  	   const input = document.createElement('input');
			      input.type = 'text';
			      input.className = 'form-control form-control-sm';
			      input.setAttribute('path', 'orderTaskDtls[' + (tableBody.rows.length-1) + '].'+columnName);
			      cell.appendChild(input);
			  }
		});
   });
   
   document.getElementById('taskSaveButton').addEventListener('click', function () {
       alert('Task Details saved!'); // Dummy save function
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
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>   
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
    
    <title>CE Management - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .location-badge {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            display: inline-block;
            margin-bottom: 1rem;
        }
        .cost-section {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 1rem;
            margin-top: 1rem;
        }
        .cost-section h6 {
            color: #495057;
            font-weight: 600;
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #43e97b;
        }
        .cost-input {
            font-size: 0.9rem;
        }
        .cost-label {
            font-size: 0.85rem;
            font-weight: 500;
        }
    </style>
</head>

<body>
    <div>
        <a href="${pageContext.request.contextPath}/state-county">
            <i class="bi bi-arrow-left me-1"></i>Back to State/County Management
        </a>
    </div>
    
    <c:if test="${not empty successMessage}">
        <div class="container my-1">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    </c:if>
    
    <c:if test="${not empty errorMessage}">
        <div class="container my-1">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    </c:if>
    
    <div class="content container-fluid">
        <c:if test="${not empty selectedState}">
            <div class="text-center">
                <div class="location-badge">
                    <i class="bi bi-geo-alt-fill me-2"></i>
                    <strong>${selectedState.name} - ${selectedCounty.name}</strong>
                </div>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty selectedStateId or empty selectedCountyId}">
                <div class="alert alert-warning text-center">
                    <i class="bi bi-exclamation-triangle me-2"></i>
                    Please select a State and County from the main page.
                </div>
            </c:when>
            <c:otherwise>
                <button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditCEModal">
                    <i class="bi bi-plus-circle me-1"></i>Add New CE
                </button>
                
                <div class="card mt-1">
                    <div class="card-header bg-primary text-white text-center">
                        <i class="bi bi-person-badge me-2"></i>CE (Contact Examiner) Management
                    </div>
                    <div class="card-body">
                        <table class="table table-sm table-responsive table-striped table-bordered">
                            <thead>
                                <tr>
                                    <th width="4%">Sl. No</th>
                                    <th width="15%">CE Name</th>
                                    <th width="15%">Email</th>
                                    <th width="15%">Address</th>
                                    <th width="10%">Contact No</th>
                                    <th width="8%">Current Owner</th>
                                    <th width="8%">Two Owner</th>
                                    <th width="8%">30 YRS</th>
                                    <th width="8%">Last Updated</th>
                                    <th width="4%">View</th>
                                    <th width="3%">Edit</th>
                                    <th width="2%">Delete</th>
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
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${not empty ce.emailId}">
                                                            <a href="mailto:${ce.emailId}">${ce.emailId}</a>
                                                        </c:when>
                                                        <c:otherwise>-</c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td><small>${not empty ce.address ? ce.address : '-'}</small></td>
                                                <td>${not empty ce.contactNo ? ce.contactNo : '-'}</td>
                                                <td>${not empty ce.costCurrentOwner ? ce.costCurrentOwner : '-'}</td>
                                                <td>${not empty ce.costTwoOwner ? ce.costTwoOwner : '-'}</td>
                                                <td>${not empty ce.cost30Yrs ? ce.cost30Yrs : '-'}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${not empty ce.modifiedBy}">
                                                            <small>${ce.modifiedBy}<br/>${ce.formattedModifiedDateShort}</small>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <small>${ce.createdBy}<br/>${ce.formattedCreatedDateShort}</small>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <button type="button" 
                                                            class="btn btn-xs btn-info" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#viewCEModal"
                                                            onclick="viewCEDetails(${ce.id})">
                                                        <i class="bi bi-eye"></i>
                                                    </button>
                                                </td>
                                                <td>
                                                    <button type="button" 
                                                            class="btn btn-xs btn-success" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#addEditCEModal"
                                                            onclick="editCE(${ce.id})">
                                                        <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" width="12" height="12">
                                                    </button>
                                                </td>
                                                <td>
                                                    <button type="button" 
                                                            class="btn btn-xs btn-danger" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#deleteCEModal"
                                                            data-id="${ce.id}"
                                                            data-name="${ce.ceName}">
                                                        <img src="${pageContext.request.contextPath}/resources/images/delete.svg" width="14" height="14">
                                                    </button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <!-- Add/Edit CE Modal -->
    <div class="modal modal-xl fade" id="addEditCEModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-person-badge me-2"></i>
                        <span id="modalTitle">Add New CE</span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form id="ceForm" action="${pageContext.request.contextPath}/state-county/ce/save" method="post">
                    <input type="hidden" name="stateId" value="${selectedStateId}">
                    <input type="hidden" name="countyId" value="${selectedCountyId}">
                    <input type="hidden" id="ceId" name="id">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    
                    <div class="modal-body">
                        <!-- Basic Information Section -->
                        <h6 class="border-bottom pb-2 mb-3">
                            <i class="bi bi-person-circle me-2"></i>Basic Information
                        </h6>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="ceName" class="form-label">
                                    CE Name <span class="text-danger">*</span>
                                </label>
                                <input type="text" 
                                       class="form-control" 
                                       id="ceName" 
                                       name="ceName" 
                                       maxlength="200"
                                       required 
                                       placeholder="Enter CE name" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="emailId" class="form-label">Email ID</label>
                                <input type="email" 
                                       class="form-control" 
                                       id="emailId" 
                                       name="emailId" 
                                       maxlength="200"
                                       placeholder="Enter email address" />
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="address" class="form-label">Address</label>
                                <textarea class="form-control" 
                                          id="address" 
                                          name="address" 
                                          rows="2"
                                          placeholder="Enter address"></textarea>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="contactNo" class="form-label">Contact Number</label>
                                <input type="text" 
                                       class="form-control" 
                                       id="contactNo" 
                                       name="contactNo" 
                                       maxlength="50"
                                       placeholder="Enter contact number" />
                            </div>
                        </div>

                        <!-- Cost Details Section -->
                        <div class="cost-section">
                            <h6>
                                <i class="bi bi-cash-stack me-2"></i>Cost Details
                            </h6>
                            
                            <!-- Owner Search Costs -->
                            <div class="row">
                                <div class="col-md-3 mb-2">
                                    <label for="costCurrentOwner" class="form-label cost-label">Current Owner</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costCurrentOwner" name="costCurrentOwner" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="costTwoOwner" class="form-label cost-label">Two Owner</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costTwoOwner" name="costTwoOwner" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="costFcReport" class="form-label cost-label">FC Report</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costFcReport" name="costFcReport" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="cost20Yrs" class="form-label cost-label">20 YRS</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="cost20Yrs" name="cost20Yrs" 
                                           placeholder="$0.00" />
                                </div>
                            </div>

                            <!-- Year-based Search Costs -->
                            <div class="row">
                                <div class="col-md-3 mb-2">
                                    <label for="cost30Yrs" class="form-label cost-label">30 YRS</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="cost30Yrs" name="cost30Yrs" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="cost40YrsFs" class="form-label cost-label">40 YRS FS</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="cost40YrsFs" name="cost40YrsFs" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="cost50Yrs" class="form-label cost-label">50 YRS</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="cost50Yrs" name="cost50Yrs" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="cost60Yrs" class="form-label cost-label">60 YRS</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="cost60Yrs" name="cost60Yrs" 
                                           placeholder="$0.00" />
                                </div>
                            </div>

                            <!-- Additional Services -->
                            <div class="row">
                                <div class="col-md-3 mb-2">
                                    <label for="costFull" class="form-label cost-label">FULL</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costFull" name="costFull" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="costClosingUpdate" class="form-label cost-label">Closing Update</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costClosingUpdate" name="costClosingUpdate" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="costTaxes" class="form-label cost-label">Taxes</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costTaxes" name="costTaxes" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="costJudgmentProbate" class="form-label cost-label">Judgment/Probate</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costJudgmentProbate" name="costJudgmentProbate" 
                                           placeholder="$0.00" />
                                </div>
                            </div>

                            <!-- Document & Other Costs -->
                            <div class="row">
                                <div class="col-md-3 mb-2">
                                    <label for="costDocRetrieval" class="form-label cost-label">DOC Retrieval</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costDocRetrieval" name="costDocRetrieval" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="costCopyCost" class="form-label cost-label">Copy Cost</label>
                                    <input type="text" class="form-control cost-input" 
                                           id="costCopyCost" name="costCopyCost" 
                                           placeholder="$0.00" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="eoDate" class="form-label cost-label">E&O Date</label>
                                    <input type="date" class="form-control cost-input" 
                                           id="eoDate" name="eoDate" />
                                </div>
                                <div class="col-md-3 mb-2">
                                    <label for="numberOfOrders" class="form-label cost-label"># Orders</label>
                                    <input type="number" class="form-control cost-input" 
                                           id="numberOfOrders" name="numberOfOrders" 
                                           placeholder="0" min="0" />
                                </div>
                            </div>

                            <!-- Priority -->
                            <div class="row">
                                <div class="col-md-3 mb-2">
                                    <label for="priority" class="form-label cost-label">Priority</label>
                                    <select class="form-select cost-input" id="priority" name="priority">
                                        <option value="">Select Priority</option>
                                        <option value="HIGH">High</option>
                                        <option value="MEDIUM">Medium</option>
                                        <option value="LOW">Low</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="modal-footer">
                        <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">
                            <i class="bi bi-x-circle me-1"></i>Cancel
                        </button>
                        <button type="submit" class="btn btn-sm btn-primary">
                            <i class="bi bi-save me-1"></i>Save
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- View CE Modal -->
    <div class="modal modal-lg fade" id="viewCEModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header bg-info text-white">
                    <h5 class="modal-title">
                        <i class="bi bi-eye me-2"></i>CE Details
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body" id="ceViewContent">
                    <!-- Content loaded dynamically -->
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteCEModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <form action="${pageContext.request.contextPath}/state-county/ce/delete" method="post">
                <input type="hidden" name="stateId" value="${selectedStateId}">
                <input type="hidden" name="countyId" value="${selectedCountyId}">
                <input type="hidden" id="deleteCEId" name="id">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title text-danger">
                            <i class="bi bi-exclamation-triangle me-2"></i>Confirm Deletion
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <p>Are you sure you want to delete the CE:</p>
                        <p class="fw-bold" id="deleteCEName"></p>
                        <p class="text-muted">This action cannot be undone.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-xs btn-secondary" data-bs-dismiss="modal">
                            <i class="bi bi-x-circle me-1"></i>Cancel
                        </button>
                        <button type="submit" class="btn btn-xs btn-danger">
                            <i class="bi bi-trash me-1"></i>Delete
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    
    <script>
        // Store CE data for easy access
        let ceData = [
            <c:forEach var="ce" items="${ceList}" varStatus="status">
            {
                id: ${ce.id},
                ceName: "${fn:escapeXml(ce.ceName != null ? ce.ceName : '')}",
                emailId: "${fn:escapeXml(ce.emailId != null ? ce.emailId : '')}",
                address: "${fn:escapeXml(ce.address != null ? ce.address : '')}",
                contactNo: "${fn:escapeXml(ce.contactNo != null ? ce.contactNo : '')}",
                costCurrentOwner: "${fn:escapeXml(ce.costCurrentOwner != null ? ce.costCurrentOwner : '')}",
                costTwoOwner: "${fn:escapeXml(ce.costTwoOwner != null ? ce.costTwoOwner : '')}",
                costFcReport: "${fn:escapeXml(ce.costFcReport != null ? ce.costFcReport : '')}",
                cost20Yrs: "${fn:escapeXml(ce.cost20Yrs != null ? ce.cost20Yrs : '')}",
                cost30Yrs: "${fn:escapeXml(ce.cost30Yrs != null ? ce.cost30Yrs : '')}",
                cost40YrsFs: "${fn:escapeXml(ce.cost40YrsFs != null ? ce.cost40YrsFs : '')}",
                cost50Yrs: "${fn:escapeXml(ce.cost50Yrs != null ? ce.cost50Yrs : '')}",
                cost60Yrs: "${fn:escapeXml(ce.cost60Yrs != null ? ce.cost60Yrs : '')}",
                costFull: "${fn:escapeXml(ce.costFull != null ? ce.costFull : '')}",
                costClosingUpdate: "${ce.costClosingUpdate}",
                costTaxes: "${ce.costTaxes}",
                costJudgmentProbate: "${ce.costJudgmentProbate}",
                costDocRetrieval: "${ce.costDocRetrieval}",
                costCopyCost: "${ce.costCopyCost}",
                eoDate: "${ce.eoDate}",
                numberOfOrders: "${ce.numberOfOrders}",
                priority: "${ce.priority}"
            }<c:if test="${!status.last}">,</c:if>
            </c:forEach>
        ];

        function editCE(ceId) { 
            const ce = ceData.find(c => c.id === ceId);
            if (!ce) return;

            $('#modalTitle').text('Edit CE');
            $('#ceId').val(ce.id);
            $('#ceName').val(ce.ceName);
            $('#emailId').val(ce.emailId);
            $('#address').val(ce.address);
            $('#contactNo').val(ce.contactNo);
            $('#costCurrentOwner').val(ce.costCurrentOwner);
            $('#costTwoOwner').val(ce.costTwoOwner);
            $('#costFcReport').val(ce.costFcReport);
            $('#cost20Yrs').val(ce.cost20Yrs);
            $('#cost30Yrs').val(ce.cost30Yrs);
            $('#cost40YrsFs').val(ce.cost40YrsFs);
            $('#cost50Yrs').val(ce.cost50Yrs);
            $('#cost60Yrs').val(ce.cost60Yrs);
            $('#costFull').val(ce.costFull);
            $('#costClosingUpdate').val(ce.costClosingUpdate);
            $('#costTaxes').val(ce.costTaxes);
            $('#costJudgmentProbate').val(ce.costJudgmentProbate);
            $('#costDocRetrieval').val(ce.costDocRetrieval);
            $('#costCopyCost').val(ce.costCopyCost);
            $('#eoDate').val(ce.eoDate);
            $('#numberOfOrders').val(ce.numberOfOrders);
            $('#priority').val(ce.priority);
        }

        function viewCEDetails(ceId) { 
            const ce = ceData.find(c => c.id === ceId);
            
            if (!ce) return;

            let html = `
                <div class="row mb-3">
                    <div class="col-md-6">
                        <strong>CE Name:</strong> ${ce.ceName}
                    </div>
                    <div class="col-md-6">
                        <strong>Email:</strong> ${ce.emailId || '-'}
                    </div>
                </div>
                <div class="row mb-3">
                    <div class="col-md-6">
                        <strong>Contact:</strong> ${ce.contactNo || '-'}
                    </div>
                    <div class="col-md-6">
                        <strong>Address:</strong> ${ce.address || '-'}
                    </div>
                </div>
                <hr>
                <h6>Cost Details</h6>
                <div class="table-responsive">
                    <table class="table table-sm table-bordered">
                        <tr><td><strong>Current Owner:</strong></td><td>${ce.costCurrentOwner || '-'}</td><td><strong>Two Owner:</strong></td><td>${ce.costTwoOwner || '-'}</td></tr>
                        <tr><td><strong>FC Report:</strong></td><td>${ce.costFcReport || '-'}</td><td><strong>20 YRS:</strong></td><td>${ce.cost20Yrs || '-'}</td></tr>
                        <tr><td><strong>30 YRS:</strong></td><td>${ce.cost30Yrs || '-'}</td><td><strong>40 YRS FS:</strong></td><td>${ce.cost40YrsFs || '-'}</td></tr>
                        <tr><td><strong>50 YRS:</strong></td><td>${ce.cost50Yrs || '-'}</td><td><strong>60 YRS:</strong></td><td>${ce.cost60Yrs || '-'}</td></tr>
                        <tr><td><strong>FULL:</strong></td><td>${ce.costFull || '-'}</td><td><strong>Closing Update:</strong></td><td>${ce.costClosingUpdate || '-'}</td></tr>
                        <tr><td><strong>Taxes:</strong></td><td>${ce.costTaxes || '-'}</td><td><strong>Judgment/Probate:</strong></td><td>${ce.costJudgmentProbate || '-'}</td></tr>
                        <tr><td><strong>DOC Retrieval:</strong></td><td>${ce.costDocRetrieval || '-'}</td><td><strong>Copy Cost:</strong></td><td>${ce.costCopyCost || '-'}</td></tr>
                        <tr><td><strong>E&O Date:</strong></td><td>${ce.eoDate || '-'}</td><td><strong># Orders:</strong></td><td>${ce.numberOfOrders || '-'}</td></tr>
                        <tr><td><strong>Priority:</strong></td><td colspan="3">${ce.priority || '-'}</td></tr>
                    </table>
                </div>
            `;
            $('#ceViewContent').html(html);
        }

        $(document).ready(function() {
            $('#addEditCEModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                // Only reset if it's a new CE (not triggered by edit button)
                if (!button.attr('onclick') || !button.attr('onclick').includes('editCE')) {
                    $('#modalTitle').text('Add New CE');
                    $('#ceForm')[0].reset();
                    $('#ceId').val('');
                }
            });
            
            $('#deleteCEModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                $('#deleteCEId').val(button.data('id'));
                $('#deleteCEName').text(button.data('name'));
            });
            
            $('#addEditCEModal').on('hidden.bs.modal', function() {
                $('#ceForm')[0].reset();
            });
        });
    </script>
</body>
</html>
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
    
    <title>Disclaimers - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .location-badge {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            display: inline-block;
            margin-bottom: 1rem;
        }
        .disclaimer-card {
            border-left: 4px solid #f5576c;
            margin-bottom: 1rem;
            transition: all 0.3s;
        }
        .disclaimer-card:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .content-preview {
            max-height: 100px;
            overflow: hidden;
            text-overflow: ellipsis;
        }
    </style>
</head>

<body>
    <div class="container my-2">
        <a href="${pageContext.request.contextPath}/state-county">
            <i class="bi bi-arrow-left me-1"></i>Back to State/County Management
        </a>
    </div>
    
    <c:if test="${not empty successMessage}">
        <div class="container my-2">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    </c:if>
    
    <c:if test="${not empty errorMessage}">
        <div class="container my-2">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </div>
    </c:if>
    
    <div class="container my-3">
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
                <button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditDisclaimerModal">
                    <i class="bi bi-plus-circle me-1"></i>Add/Edit Disclaimer
                </button>
                
                <div class="row">
                    <c:choose>
                        <c:when test="${empty disclaimers}">
                            <div class="col-12">
                                <div class="alert alert-info text-center">
                                    <i class="bi bi-info-circle me-2"></i>
                                    No disclaimers found. Click "Add/Edit Disclaimer" to create one.
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${disclaimers}" var="disclaimer">
                                <div class="col-md-6 mb-3">
                                    <div class="card disclaimer-card">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <h5 class="card-title">
                                                    <i class="bi bi-exclamation-triangle text-warning me-2"></i>
                                                    ${disclaimer.disclaimerType}
                                                </h5>
                                                <div>
                                                    <button type="button" 
                                                            class="btn btn-sm btn-outline-primary me-1" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#addEditDisclaimerModal"
                                                            data-id="${disclaimer.id}"
                                                            data-type="${disclaimer.disclaimerType}"
                                                            data-content="${fn:escapeXml(disclaimer.content)}">
                                                        <i class="bi bi-pencil"></i>
                                                    </button>
                                                    <button type="button" 
                                                            class="btn btn-sm btn-outline-danger" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#deleteDisclaimerModal"
                                                            data-id="${disclaimer.id}"
                                                            data-type="${disclaimer.disclaimerType}">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="content-preview">
                                                <p class="card-text">${disclaimer.content}</p>
                                            </div>
                                            <hr>
                                            <small class="text-muted">
                                                <i class="bi bi-person me-1"></i>
                                                ${not empty disclaimer.modifiedBy ? disclaimer.modifiedBy : disclaimer.createdBy}
                                                <i class="bi bi-clock ms-2 me-1"></i>
                                                ${not empty disclaimer.modifiedDate ? disclaimer.formattedModifiedDateShort : ''}
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
    
    <!-- Add/Edit Disclaimer Modal -->
    <div class="modal modal-xl fade" id="addEditDisclaimerModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-exclamation-triangle me-2"></i>
                        <span id="modalTitle">Add/Edit Disclaimer</span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form id="disclaimerForm" action="${pageContext.request.contextPath}/state-county/disclaimers/save" method="post">
                    <input type="hidden" name="stateId" value="${selectedStateId}">
                    <input type="hidden" name="countyId" value="${selectedCountyId}">
                    <input type="hidden" id="disclaimerId" name="id">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="disclaimerType" class="form-label">
                                Disclaimer Type <span class="text-danger">*</span>
                            </label>
                            <select id="disclaimerType" name="disclaimerType" class="form-select" required>
                                <option value="">Select Disclaimer Type</option>
                                <c:forEach items="${disclaimerTypes}" var="type">
                                    <option value="${type}">${type}</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="disclaimerContent" class="form-label">
                                Content <span class="text-danger">*</span>
                            </label>
                            <textarea class="form-control" 
                                      id="disclaimerContent" 
                                      name="content" 
                                      rows="10"
                                      required
                                      placeholder="Enter disclaimer content..."></textarea>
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
    
    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteDisclaimerModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <form action="${pageContext.request.contextPath}/state-county/disclaimers/delete" method="post">
                <input type="hidden" name="stateId" value="${selectedStateId}">
                <input type="hidden" name="countyId" value="${selectedCountyId}">
                <input type="hidden" id="deleteDisclaimerId" name="id">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title text-danger">
                            <i class="bi bi-exclamation-triangle me-2"></i>Confirm Deletion
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <p>Are you sure you want to delete the disclaimer:</p>
                        <p class="fw-bold" id="deleteDisclaimerType"></p>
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
        $(document).ready(function() {
            $('#addEditDisclaimerModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                var disclaimerId = button.data('id') !== undefined ? button.data('id') : '';
                
                if (disclaimerId) {
                    $('#modalTitle').text('Edit Disclaimer');
                    $('#disclaimerId').val(disclaimerId);
                    $('#disclaimerType').val(button.data('type') || '');
                    $('#disclaimerContent').val(button.data('content') || '');
                } else {
                    $('#modalTitle').text('Add/Edit Disclaimer');
                    $('#disclaimerId').val('');
                    $('#disclaimerType').val('');
                    $('#disclaimerContent').val('');
                }
            });
            
            $('#deleteDisclaimerModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                $('#deleteDisclaimerId').val(button.data('id'));
                $('#deleteDisclaimerType').text(button.data('type'));
            });
            
            $('#addEditDisclaimerModal').on('hidden.bs.modal', function() {
                $('#disclaimerForm')[0].reset();
            });
        });
    </script>
</body>
</html>
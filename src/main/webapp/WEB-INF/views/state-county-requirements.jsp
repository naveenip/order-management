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
    
    <title>Requirements - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .location-badge {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            display: inline-block;
            margin-bottom: 1rem;
        }
        .requirement-card {
            border-left: 4px solid #4facfe;
            margin-bottom: 1rem;
            transition: all 0.3s;
        }
        .requirement-card:hover {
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
                <button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditRequirementModal">
                    <i class="bi bi-plus-circle me-1"></i>Add/Edit Requirement
                </button>
                
                <div class="row">
                    <c:choose>
                        <c:when test="${empty requirements}">
                            <div class="col-12">
                                <div class="alert alert-info text-center">
                                    <i class="bi bi-info-circle me-2"></i>
                                    No requirements found. Click "Add/Edit Requirement" to create one.
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${requirements}" var="requirement">
                                <div class="col-md-6 mb-3">
                                    <div class="card requirement-card">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <h5 class="card-title">
                                                    <i class="bi bi-card-checklist text-primary me-2"></i>
                                                    ${requirement.requirementType}
                                                </h5>
                                                <div>
                                                    <button type="button" 
                                                            class="btn btn-sm btn-outline-primary me-1" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#addEditRequirementModal"
                                                            data-id="${requirement.id}"
                                                            data-type="${requirement.requirementType}"
                                                            data-content="${fn:escapeXml(requirement.content)}">
                                                        <i class="bi bi-pencil"></i>
                                                    </button>
                                                    <button type="button" 
                                                            class="btn btn-sm btn-outline-danger" 
                                                            data-bs-toggle="modal" 
                                                            data-bs-target="#deleteRequirementModal"
                                                            data-id="${requirement.id}"
                                                            data-type="${requirement.requirementType}">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </div>
                                            </div>
                                            <div class="content-preview">
                                                <p class="card-text">${requirement.content}</p>
                                            </div>
                                            <hr>
                                            <small class="text-muted">
                                                <i class="bi bi-person me-1"></i>
                                                ${not empty requirement.modifiedBy ? requirement.modifiedBy : requirement.createdBy}
                                                <i class="bi bi-clock ms-2 me-1"></i>
                                                ${not empty requirement.modifiedDate ? requirement.formattedModifiedDateShort : ''}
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
    
    <!-- Add/Edit Requirement Modal -->
    <div class="modal modal-xl fade" id="addEditRequirementModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-card-checklist me-2"></i>
                        <span id="modalTitle">Add/Edit Requirement</span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form id="requirementForm" action="${pageContext.request.contextPath}/state-county/requirements/save" method="post">
                    <input type="hidden" name="stateId" value="${selectedStateId}">
                    <input type="hidden" name="countyId" value="${selectedCountyId}">
                    <input type="hidden" id="requirementId" name="id">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="requirementType" class="form-label">
                                Requirement Type <span class="text-danger">*</span>
                            </label>
                            <select id="requirementType" name="requirementType" class="form-select" required>
                                <option value="">Select Requirement Type</option>
                                <c:forEach items="${requirementTypes}" var="type">
                                    <option value="${type}">${type}</option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label for="requirementContent" class="form-label">
                                Content <span class="text-danger">*</span>
                            </label>
                            <textarea class="form-control" 
                                      id="requirementContent" 
                                      name="content" 
                                      rows="10"
                                      required
                                      placeholder="Enter requirement content..."></textarea>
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
    <div class="modal fade" id="deleteRequirementModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <form action="${pageContext.request.contextPath}/state-county/requirements/delete" method="post">
                <input type="hidden" name="stateId" value="${selectedStateId}">
                <input type="hidden" name="countyId" value="${selectedCountyId}">
                <input type="hidden" id="deleteRequirementId" name="id">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title text-danger">
                            <i class="bi bi-exclamation-triangle me-2"></i>Confirm Deletion
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <p>Are you sure you want to delete the requirement:</p>
                        <p class="fw-bold" id="deleteRequirementType"></p>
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
            $('#addEditRequirementModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                var requirementId = button.data('id') !== undefined ? button.data('id') : '';
                
                if (requirementId) {
                    $('#modalTitle').text('Edit Requirement');
                    $('#requirementId').val(requirementId);
                    $('#requirementType').val(button.data('type') || '');
                    $('#requirementContent').val(button.data('content') || '');
                } else {
                    $('#modalTitle').text('Add/Edit Requirement');
                    $('#requirementId').val('');
                    $('#requirementType').val('');
                    $('#requirementContent').val('');
                }
            });
            
            $('#deleteRequirementModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                $('#deleteRequirementId').val(button.data('id'));
                $('#deleteRequirementType').text(button.data('type'));
            });
            
            $('#addEditRequirementModal').on('hidden.bs.modal', function() {
                $('#requirementForm')[0].reset();
            });
        });
    </script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>   
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>   
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> 
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <!-- CSRF Token Meta Tags - IMPORTANT! -->
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
    
    <title>Common Links - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .draggable-row {
            cursor: move;
            transition: background-color 0.2s;
        }
        .draggable-row:hover {
            background-color: #f8f9fa;
        }
        .draggable-row.dragging {
            opacity: 0.5;
            background-color: #e9ecef;
        }
        .drag-handle {
            cursor: grab;
            color: #6c757d;
        }
        .drag-handle:active {
            cursor: grabbing;
        }
        .link-url {
            max-width: 300px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }
        .password-field {
            font-family: monospace;
            letter-spacing: 2px;
        }
        .notes-preview {
            max-width: 200px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
    </style>
</head>

<body>
    <div class="container my-2">
        <a href="${pageContext.request.contextPath}/orders/dashboard">
            <i class="bi bi-arrow-left me-1"></i>Back to Dashboard
        </a>
    </div>
    
    <!-- Success/Error Messages -->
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
        <!-- Add New Link Button -->
        <button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditLinkModal">
            <i class="bi bi-plus-circle me-1"></i>Add New Common Link
        </button>
        
        <!-- Common Links Table -->
        <div class="card mt-1">
            <div class="card-header bg-primary text-white text-center">
                <i class="bi bi-link-45deg me-2"></i>Common Links Management
                <small class="ms-3 opacity-75">(Drag rows to reorder)</small>
            </div>
            <div class="card-body">
                <table class="table table-sm table-responsive table-striped table-bordered">
                    <thead>
                        <tr>
                            <th width="3%"><i class="bi bi-grip-vertical"></i></th>
                            <th width="5%">Sl. No</th>
                            <th width="15%">Name</th>
                            <th width="22%">URL/Link</th>
                            <th width="10%">User ID</th>
                            <th width="10%">Password</th>
                            <th width="15%">Notes</th>
                            <th width="12%">Last Updated</th>
                            <th width="4%">Edit</th>
                            <th width="4%">Delete</th>
                        </tr>
                    </thead>
                    <tbody id="sortable-links">
                        <c:choose>
                            <c:when test="${empty commonLinks}">
                                <tr>
                                    <td colspan="10" class="text-center py-4">
                                        <i class="bi bi-inbox" style="font-size: 2rem; color: #ccc;"></i>
                                        <p class="text-muted mt-2 mb-0">No common links found</p>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="link" items="${commonLinks}" varStatus="status">
                                    <tr class="draggable-row" data-id="${link.id}" draggable="true">
                                        <td class="text-center">
                                            <i class="bi bi-grip-vertical drag-handle"></i>
                                        </td>
                                        <td>${status.index + 1}</td>
                                        <td><strong>${link.name}</strong></td>
                                        <td>
                                            <div class="link-url">
                                                <a href="${link.url}" target="_blank" title="${link.url}">
                                                    <i class="bi bi-box-arrow-up-right me-1"></i>${link.url}
                                                </a>
                                            </div>
                                        </td>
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
                                                        ${link.formattedModifiedDate}
                                                    </small>
                                                </c:when>
                                                <c:otherwise>
                                                    ${link.createdBy}<br/>
                                                    <small class="text-muted">
                                                        ${link.formattedCreatedDate}
                                                    </small>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <button type="button" 
                                                    class="btn btn-xs btn-success" 
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#addEditLinkModal"
                                                    data-id="${link.id}"
                                                    data-name="${link.name}"
                                                    data-url="${link.url}"
                                                    data-userid="${link.userId}"
                                                    data-password="${link.password}"
                                                    data-notes="${link.notes}">
                                                <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" width="12" height="12">
                                            </button>
                                        </td>
                                        <td>
                                            <button type="button" 
                                                    class="btn btn-xs btn-danger" 
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#deleteLinkModal"
                                                    data-id="${link.id}"
                                                    data-name="${link.name}">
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
    </div>
    
    <!-- Add/Edit Link Modal -->
    <div class="modal modal-xl fade" id="addEditLinkModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-link-45deg me-2"></i>
                        <span id="modalTitle">Add New Common Link</span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form:form id="linkForm" action="${pageContext.request.contextPath}/common-links/save" method="post" modelAttribute="commonLinkDto">
                    <div class="modal-body">
                        <form:input type="hidden" id="linkId" path="id" />
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="linkName" class="form-label">
                                    Name <span class="text-danger">*</span>
                                </label>
                                <form:input type="text" 
                                           class="form-control" 
                                           id="linkName" 
                                           path="name" 
                                           maxlength="200"
                                           required="true" 
                                           placeholder="Enter link name" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="linkUrl" class="form-label">
                                    URL/Link <span class="text-danger">*</span>
                                </label>
                                <form:input type="url" 
                                           class="form-control" 
                                           id="linkUrl" 
                                           path="url" 
                                           maxlength="500"
                                           required="true" 
                                           placeholder="https://example.com" />
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="linkUserId" class="form-label">User ID</label>
                                <form:input type="text" 
                                           class="form-control" 
                                           id="linkUserId" 
                                           path="userId" 
                                           maxlength="100"
                                           placeholder="Enter user ID (optional)" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="linkPassword" class="form-label">Password</label>
                                <form:input type="text" 
                                           class="form-control" 
                                           id="linkPassword" 
                                           path="password" 
                                           maxlength="100"
                                           placeholder="Enter password (optional)" />
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-12 mb-3">
                                <label for="linkNotes" class="form-label">Notes</label>
                                <form:textarea class="form-control" 
                                              id="linkNotes" 
                                              path="notes" 
                                              rows="4"
                                              placeholder="Enter any additional notes (optional)" />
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
                </form:form>
            </div>
        </div>
    </div>
    
    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteLinkModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <form:form action="${pageContext.request.contextPath}/common-links/delete" method="post" modelAttribute="commonLinkDto">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title text-danger">
                            <i class="bi bi-exclamation-triangle me-2"></i>Confirm Deletion
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <p>Are you sure you want to delete the link:</p>
                        <p class="fw-bold" id="deleteLinkName"></p>
                        <p class="text-muted">This action cannot be undone.</p>
                        <form:hidden id="deleteLinkId" path="id"/>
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
            </form:form>
        </div>
    </div>
    
    <%@ include file="/WEB-INF/includes/footer.jsp" %>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            
            // Add/Edit Link Modal
            $('#addEditLinkModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                var linkId = button.data('id') !== undefined ? button.data('id') : '';
                
                if (linkId) {
                    // Edit mode
                    $('#modalTitle').text('Edit Common Link');
                    $('#linkId').val(linkId);
                    $('#linkName').val(button.data('name') || '');
                    $('#linkUrl').val(button.data('url') || '');
                    $('#linkUserId').val(button.data('userid') || '');
                    $('#linkPassword').val(button.data('password') || '');
                    $('#linkNotes').val(button.data('notes') || '');
                } else {
                    // Add mode
                    $('#modalTitle').text('Add New Common Link');
                    $('#linkId').val('');
                    $('#linkName').val('');
                    $('#linkUrl').val('');
                    $('#linkUserId').val('');
                    $('#linkPassword').val('');
                    $('#linkNotes').val('');
                }
            });
            
            // Delete Link Modal
            $('#deleteLinkModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                var linkId = button.data('id');
                var name = button.data('name');
                
                $('#deleteLinkId').val(linkId);
                $('#deleteLinkName').text(name);
            });
            
            // Clear form on modal close
            $('#addEditLinkModal').on('hidden.bs.modal', function() {
                $('#linkForm')[0].reset();
            });
            
            // Drag and Drop functionality
            const sortableList = document.getElementById('sortable-links');
            let draggedElement = null;
            
            if (sortableList) {
                const rows = sortableList.querySelectorAll('.draggable-row');
                
                rows.forEach(row => {
                    row.addEventListener('dragstart', function(e) {
                        draggedElement = this;
                        this.classList.add('dragging');
                        e.dataTransfer.effectAllowed = 'move';
                    });
                    
                    row.addEventListener('dragend', function(e) {
                        this.classList.remove('dragging');
                        
                        // Update order after drag
                        updateDisplayOrder();
                    });
                    
                    row.addEventListener('dragover', function(e) {
                        e.preventDefault();
                        
                        if (draggedElement !== this) {
                            const bounding = this.getBoundingClientRect();
                            const offset = e.clientY - bounding.top;
                            
                            if (offset > bounding.height / 2) {
                                this.parentNode.insertBefore(draggedElement, this.nextSibling);
                            } else {
                                this.parentNode.insertBefore(draggedElement, this);
                            }
                        }
                    });
                });
            }
            
            function updateDisplayOrder() {
                const rows = sortableList.querySelectorAll('.draggable-row');
                const orderData = [];
                
                rows.forEach((row, index) => {
                    const linkId = row.getAttribute('data-id');
                    orderData.push({
                        id: linkId,
                        order: index + 1
                    });
                    
                    // Update the serial number in the UI
                    row.querySelector('td:nth-child(2)').textContent = index + 1;
                });
                
                // Get CSRF token
                const csrfToken = $("meta[name='_csrf']").attr("content");
                const csrfHeader = $("meta[name='_csrf_header']").attr("content");
                
                // Send AJAX request using jQuery
                $.ajax({
                    url: '${pageContext.request.contextPath}/common-links/reorder',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify(orderData),
                    beforeSend: function(xhr) {
                        // Add CSRF token to header
                        xhr.setRequestHeader(csrfHeader, csrfToken);
                    },
                    success: function(data) {
                        if (data.success) {
                            console.log('Order updated successfully');
                            // Optional: Show brief success message
                            showToast('Order updated successfully', 'success');
                        } else {
                            console.error('Failed to update order:', data.message);
                            alert('Failed to update order. Please refresh the page.');
                        }
                    },
                    error: function(xhr, status, error) {
                        console.error('Error:', error);
                        alert('An error occurred while updating order. Please refresh the page.');
                    }
                });
            }

            // Optional: Toast notification function
            function showToast(message, type) {
                const alertClass = type === 'success' ? 'alert-success' : 'alert-danger';
                const icon = type === 'success' ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill';
                
                const toast = $('<div class="alert ' + alertClass + ' alert-dismissible fade show position-fixed top-0 end-0 m-3" role="alert" style="z-index: 9999; min-width: 300px;">' +
                    '<i class="bi ' + icon + ' me-2"></i>' + message +
                    '<button type="button" class="btn-close" data-bs-dismiss="alert"></button>' +
                    '</div>');
                
                $('body').append(toast);
                
                setTimeout(function() {
                    toast.fadeOut(400, function() {
                        $(this).remove();
                    });
                }, 3000);
            }
            
        });
    </script>
</body>
</html>
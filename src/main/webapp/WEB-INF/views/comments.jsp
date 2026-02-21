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
    <title>Comments Management - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .category-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 12px;
            font-size: 0.75rem;
            font-weight: 500;
        }
        .category-TAXES { background-color: #ff6b6b; color: white; }
        .category-SEARCH { background-color: #4ecdc4; color: white; }
        .category-JUDGMENT_LIEN { background-color: #45b7d1; color: white; }
        .category-ABSTRACT { background-color: #f9ca24; color: #2c3e50; }
        .category-CRS_ADDITIONAL { background-color: #6c5ce7; color: white; }
        .category-PI_CJ_SC { background-color: #a29bfe; color: white; }
        .category-GENERAL { background-color: #74b9ff; color: white; }
        
        .content-preview {
            max-width: 300px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        .modal-xl .modal-dialog {
            max-width: 900px;
        }
    </style>
</head>

<body>
    <div class="container my-2">
        <a href="${pageContext.request.contextPath}/orders/orderManagement">
            <i class="bi bi-arrow-left me-1"></i>Back to Order Management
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
        <!-- Filter Section -->
        <div class="card mb-3">
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/comments" method="get" class="row g-3">
                    <div class="col-md-5">
                        <label class="form-label fw-bold">
                            <i class="bi bi-search me-1"></i>Search Comments
                        </label>
                        <input type="text" 
                               name="search" 
                               class="form-control" 
                               placeholder="Search by title or content..."
                               value="${searchKeyword}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">
                            <i class="bi bi-funnel me-1"></i>Filter by Category
                        </label>
                        <select name="category" class="form-select">
                            <option value="">All Categories</option>
                            <c:forEach items="${categories}" var="cat">
                                <option value="${cat}" ${selectedCategory == cat ? 'selected' : ''}>
                                    ${fn:replace(cat, '_', ' ')}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-3 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary me-2">
                            <i class="bi bi-search me-1"></i>Search
                        </button>
                        <a href="${pageContext.request.contextPath}/comments" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-clockwise me-1"></i>Clear
                        </a>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Add New Comment Button -->
        <button type="button" class="btn btn-sm btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addEditCommentModal">
            <i class="bi bi-plus-circle me-1"></i>Add New Comment
        </button>
        
        <!-- Comments Table -->
        <div class="card mt-1">
            <div class="card-header bg-primary text-white text-center">
                <i class="bi bi-chat-left-text me-2"></i>Comments Management
            </div>
            <div class="card-body">
                <table class="table table-sm table-responsive table-striped table-bordered">
                    <thead>
                        <tr>
                            <th width="5%">Sl. No</th>
                            <th width="10%">Category</th>
                            <!-- <th width="20%">Title</th> -->
                            <th width="30%">Content</th>
                            <th width="10%">Created By</th>
                            <th width="10%">Last Updated</th>
                            <th width="5%">View</th>
                            <th width="5%">Edit</th>
                            <th width="5%">Delete</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty comments}">
                                <tr>
                                    <td colspan="9" class="text-center py-4">
                                        <i class="bi bi-inbox" style="font-size: 2rem; color: #ccc;"></i>
                                        <p class="text-muted mt-2 mb-0">No comments found</p>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="comment" items="${comments}" varStatus="status">
                                    <tr>
                                        <td>${status.index + 1}</td>
                                        <td>
                                            <span class="category-badge category-${comment.category}">
                                                ${fn:replace(comment.category, '_', ' ')}
                                            </span>
                                        </td>
                                       <%--  <td>${comment.title}</td> --%>
                                        <td>
                                            <div class="content-preview" title="${comment.content}">
                                                ${comment.content}
                                            </div>
                                        </td>
                                        <td>
                                            ${comment.createdBy}<br/>
                                            <small class="text-muted">
                                                ${comment.formattedCreatedDate}
                                            </small>
                                        </td>
                                        <td>
                                            <c:if test="${not empty comment.modifiedBy}">
                                                ${comment.modifiedBy}<br/>
                                                <small class="text-muted">
                                                    ${comment.formattedModifiedDate}
                                                </small>
                                            </c:if>
                                            <c:if test="${empty comment.modifiedBy}">
                                                <span class="text-muted">-</span>
                                            </c:if>
                                        </td>
                                        <td>
                                            <button type="button" 
                                                    class="btn btn-xs btn-info" 
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#viewCommentModal"
                                                    data-id="${comment.id}"
                                                    data-category="${comment.category}"
                                                   
                                                    data-content="${comment.content}"
                                                    data-createdby="${comment.createdBy}"
                                                    data-createddate="${comment.formattedCreatedDate}"
                                                    data-modifiedby="${comment.modifiedBy}"
                                                    data-modifieddate="${comment.formattedModifiedDate}">
                                                <i class="bi bi-eye"></i>
                                            </button>
                                        </td>
                                        <td>
                                            <button type="button" 
                                                    class="btn btn-xs btn-success" 
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#addEditCommentModal"
                                                    data-id="${comment.id}"
                                                    data-category="${comment.category}"
                                                    
                                                    data-content="${comment.content}">
                                                <img src="${pageContext.request.contextPath}/resources/images/pencil-square.svg" width="12" height="12">
                                            </button>
                                        </td>
                                        <td>
                                            <button type="button" 
                                                    class="btn btn-xs btn-danger" 
                                                    data-bs-toggle="modal" 
                                                    data-bs-target="#deleteCommentModal"
                                                    data-id="${comment.id}"
                                                    >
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
    
    <!-- Add/Edit Comment Modal -->
    <div class="modal modal-xl fade" id="addEditCommentModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">
                        <i class="bi bi-chat-left-text me-2"></i>
                        <span id="modalTitle">Add New Comment</span>
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form:form id="commentForm" action="${pageContext.request.contextPath}/comments/save" method="post" modelAttribute="commentDto">
                    <div class="modal-body">
                        <form:input type="hidden" id="commentId" path="id" />
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="category" class="form-label">
                                    Category <span class="text-danger">*</span>
                                </label>
                                <form:select id="category" class="form-select" path="category" required="true">
                                    <form:option value="">Select Category</form:option>
                                    <form:option value="TAXES">Taxes Section</form:option>
                                    <form:option value="SEARCH">Search Comments</form:option>
                                    <form:option value="JUDGMENT_LIEN">Judgment/Lien Comments</form:option>
                                    <form:option value="ABSTRACT">Abstract Comments</form:option>
                                    <form:option value="CRS_ADDITIONAL">CRs/Additional Comments</form:option>
                                    <form:option value="PI_CJ_SC">PI/CJ/SC Comments</form:option>
                                    <form:option value="GENERAL">General Comments</form:option>
                                </form:select>
                            </div>
                            <%-- <div class="col-md-6 mb-3">
                                <label for="title" class="form-label">
                                    Title <span class="text-danger">*</span>
                                </label>
                                <form:input type="text" 
                                           class="form-control" 
                                           id="title" 
                                           path="title" 
                                           maxlength="200"
                                           required="true" 
                                           placeholder="Enter comment title" />
                                <small class="text-muted">
                                    <span id="titleCount">0</span>/200 characters
                                </small>
                            </div> --%>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-12 mb-3">
                                <label for="content" class="form-label">
                                    Comments Description <span class="text-danger">*</span>
                                </label>
                                <form:textarea class="form-control" 
                                              id="content" 
                                              path="content" 
                                              rows="8"
                                              required="true"
                                              placeholder="Enter comment content..." />
                                <small class="text-muted">
                                    <span id="contentCount">0</span>/5000 characters
                                </small>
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
    
    <!-- View Comment Modal -->
    <div class="modal modal-xl fade" id="viewCommentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-info text-white">
                    <h5 class="modal-title">
                        <i class="bi bi-eye me-2"></i>View Comment
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="fw-bold text-muted">Category</label>
                            <div>
                                <span id="viewCategory" class="category-badge"></span>
                            </div>
                        </div>
                        <!-- <div class="col-md-6">
                            <label class="fw-bold text-muted">Title</label>
                            <p id="viewTitle" class="mb-0"></p>
                        </div> -->
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label class="fw-bold text-muted">Comments</label>
                            <div id="viewContent" class="p-3 bg-light rounded" style="white-space: pre-wrap; word-wrap: break-word;"></div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <label class="fw-bold text-muted">Created By</label>
                            <p id="viewCreatedBy" class="mb-0"></p>
                            <small id="viewCreatedDate" class="text-muted"></small>
                        </div>
                        <div class="col-md-6">
                            <label class="fw-bold text-muted">Last Modified</label>
                            <p id="viewModifiedBy" class="mb-0"></p>
                            <small id="viewModifiedDate" class="text-muted"></small>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-1"></i>Close
                    </button>
                    <button type="button" 
                            class="btn btn-sm btn-primary" 
                            id="editFromView"
                            data-bs-dismiss="modal">
                        <i class="bi bi-pencil me-1"></i>Edit
                    </button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteCommentModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
        <div class="modal-dialog">
            <form:form action="${pageContext.request.contextPath}/comments/delete" method="post" modelAttribute="commentDto">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title text-danger">
                            <i class="bi bi-exclamation-triangle me-2"></i>Confirm Deletion
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <p>Are you sure you want to delete the comment:</p>
                        <p class="fw-bold" id="deleteCommentTitle"></p>
                        <p class="text-muted">This action cannot be undone.</p>
                        <form:hidden id="deleteCommentId" path="id"/>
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
            
            // Character counter function
          /*   function updateCharCount(inputId, counterId, maxLength) {
                const input = document.getElementById(inputId);
                const counter = document.getElementById(counterId);
                
                input.addEventListener('input', function() {
                    const currentLength = input.value.length;
                    counter.textContent = currentLength;
                    
                    if (currentLength > maxLength * 0.9) {
                        counter.style.color = '#dc3545';
                    } else if (currentLength > maxLength * 0.7) {
                        counter.style.color = '#ffc107';
                    } else {
                        counter.style.color = '#6c757d';
                    }
                });
                
                // Trigger initial count
                input.dispatchEvent(new Event('input'));
            }
            
            // Initialize character counters
            updateCharCount('title', 'titleCount', 200);
            updateCharCount('content', 'contentCount', 5000); */
            
            // Add/Edit Comment Modal
            $('#addEditCommentModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                var commentId = button.data('id') !== undefined ? button.data('id') : '';
                
                if (commentId) {
                    // Edit mode
                    $('#modalTitle').text('Edit Comment');
                    $('#commentId').val(commentId);
                    $('#category').val(button.data('category') || '');
                    $('#content').val(button.data('content') || '');
                } else {
                    // Add mode
                    $('#modalTitle').text('Add New Comment');
                    $('#commentId').val('');
                    $('#category').val('');
                    $('#content').val('');
                }
                
                // Update character counts
                //document.getElementById('title').dispatchEvent(new Event('input'));
                document.getElementById('content').dispatchEvent(new Event('input'));
            });
            
            // View Comment Modal
            $('#viewCommentModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                
                var category = button.data('category') || '';
                var categoryText = category.replace(/_/g, ' ');
                
                $('#viewCategory').text(categoryText)
                    .removeClass()
                    .addClass('category-badge category-' + category);
               /*  $('#viewTitle').text(button.data('title') || ''); */
                $('#viewContent').text(button.data('content') || '');
                $('#viewCreatedBy').text(button.data('createdby') || '');
                $('#viewCreatedDate').text(button.data('createddate') || '');
                
                var modifiedBy = button.data('modifiedby');
                if (modifiedBy) {
                    $('#viewModifiedBy').text(modifiedBy);
                    $('#viewModifiedDate').text(button.data('modifieddate') || '');
                } else {
                    $('#viewModifiedBy').text('-');
                    $('#viewModifiedDate').text('');
                }
                
                // Store data for edit button
                $('#editFromView').data('id', button.data('id'));
                $('#editFromView').data('category', category);
                //$('#editFromView').data('title', button.data('title'));
                $('#editFromView').data('content', button.data('content'));
            });
            
            // Edit from View Modal
            $('#editFromView').on('click', function() {
                var id = $(this).data('id');
                var category = $(this).data('category');
                //var title = $(this).data('title');
                var content = $(this).data('content');
                
                // Open edit modal with data
                $('#modalTitle').text('Edit Comment');
                $('#commentId').val(id);
                $('#category').val(category);
                //$('#title').val(title);
                $('#content').val(content);
                
                // Update character counts
                document.getElementById('title').dispatchEvent(new Event('input'));
                document.getElementById('content').dispatchEvent(new Event('input'));
                
                $('#addEditCommentModal').modal('show');
            });
            
            // Delete Comment Modal
            $('#deleteCommentModal').on('show.bs.modal', function(event) {
                var button = $(event.relatedTarget);
                var commentId = button.data('id');
                //var title = button.data('title');
                
                $('#deleteCommentId').val(commentId);
                //$('#deleteCommentTitle').text(title);
            });
            
            // Clear form on modal close
            $('#addEditCommentModal').on('hidden.bs.modal', function() {
                $('#commentForm')[0].reset();
            });
        });
    </script>
</body>
</html>
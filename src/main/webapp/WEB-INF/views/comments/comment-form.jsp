<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${editMode ? 'Edit' : 'Add'} Comment - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .form-container {
            max-width: 800px;
            margin: 50px auto;
        }
        .card {
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            border: none;
            border-radius: 10px;
        }
        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 10px 10px 0 0 !important;
            padding: 1.5rem;
        }
        .form-label {
            font-weight: 500;
            color: #495057;
            margin-bottom: 0.5rem;
        }
        .required-asterisk {
            color: #dc3545;
        }
        .char-counter {
            font-size: 0.875rem;
            color: #6c757d;
        }
    </style>
</head>
<body class="bg-light">

<div class="container">
    <div class="form-container">
        <div class="card">
            <div class="card-header">
                <div class="d-flex align-items-center">
                    <a href="${pageContext.request.contextPath}/comments" 
                       class="btn btn-outline-light me-3">
                        <i class="bi bi-arrow-left"></i>
                    </a>
                    <div>
                        <h4 class="mb-0">
                            <i class="bi ${editMode ? 'bi-pencil-square' : 'bi-plus-circle'} me-2"></i>
                            ${editMode ? 'Edit Comment' : 'Add New Comment'}
                        </h4>
                        <p class="mb-0 mt-2 small opacity-75">
                            ${editMode ? 'Update comment information' : 'Create a new comment'}
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="card-body p-4">
                <!-- Error Messages -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form:form method="post"
                           action="${editMode ? 
                                   pageContext.request.contextPath.concat('/comments/update/').concat(commentDto.id) : 
                                   pageContext.request.contextPath.concat('/comments/create')}"
                           modelAttribute="commentDto">

                    <!-- Category Selection -->
                    <div class="mb-3">
                        <label for="category" class="form-label">
                            Category <span class="required-asterisk">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-folder"></i></span>
                            <form:select path="category" 
                                        id="category"
                                        class="form-select" 
                                        required="true">
                                <option value="">Select Category</option>
                                <c:forEach items="${categories}" var="cat">
                                    <option value="${cat}" ${commentDto.category == cat ? 'selected' : ''}>
                                        ${fn:replace(cat, '_', ' ')}
                                    </option>
                                </c:forEach>
                            </form:select>
                        </div>
                    </div>

                    <!-- Title -->
                    <div class="mb-3">
                        <label for="title" class="form-label">
                            Title <span class="required-asterisk">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-card-heading"></i></span>
                            <form:input path="title" 
                                       id="title"
                                       class="form-control" 
                                       placeholder="Enter comment title"
                                       maxlength="200"
                                       required="true"
                                       oninput="updateCharCount('title', 'titleCount', 200)"/>
                        </div>
                        <div class="d-flex justify-content-end mt-1">
                            <small class="char-counter">
                                <span id="titleCount">0</span>/200 characters
                            </small>
                        </div>
                    </div>

                    <!-- Content -->
                    <div class="mb-4">
                        <label for="content" class="form-label">
                            Content <span class="required-asterisk">*</span>
                        </label>
                        <form:textarea path="content" 
                                      id="content"
                                      class="form-control"
                                      rows="8"
                                      placeholder="Enter comment content..."
                                      required="true"
                                      oninput="updateCharCount('content', 'contentCount', 5000)"/>
                        <div class="d-flex justify-content-end mt-1">
                            <small class="char-counter">
                                <span id="contentCount">0</span>/5000 characters
                            </small>
                        </div>
                    </div>

                    <!-- Submit Buttons -->
                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="bi ${editMode ? 'bi-check-circle' : 'bi-save'} me-2"></i>
                            ${editMode ? 'Update Comment' : 'Save Comment'}
                        </button>
                        <a href="${pageContext.request.contextPath}/comments" 
                           class="btn btn-outline-secondary">
                            <i class="bi bi-x-circle me-2"></i>Cancel
                        </a>
                    </div>

                </form:form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function updateCharCount(inputId, counterId, maxLength) {
        const input = document.getElementById(inputId);
        const counter = document.getElementById(counterId);
        const currentLength = input.value.length;
        counter.textContent = currentLength;
        
        if (currentLength > maxLength * 0.9) {
            counter.style.color = '#dc3545';
        } else if (currentLength > maxLength * 0.7) {
            counter.style.color = '#ffc107';
        } else {
            counter.style.color = '#6c757d';
        }
    }

    // Initialize character counts on page load
    window.addEventListener('DOMContentLoaded', function() {
        updateCharCount('title', 'titleCount', 200);
        updateCharCount('content', 'contentCount', 5000);
    });
</script>
</body>
</html>
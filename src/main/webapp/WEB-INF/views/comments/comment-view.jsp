<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Comment - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .view-container {
            max-width: 900px;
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
        .category-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.875rem;
            font-weight: 500;
        }
        .category-TAXES { background-color: #ff6b6b; color: white; }
        .category-SEARCH { background-color: #4ecdc4; color: white; }
        .category-JUDGMENT_LIEN { background-color: #45b7d1; color: white; }
        .category-ABSTRACT { background-color: #f9ca24; color: #2c3e50; }
        .category-CRS_ADDITIONAL { background-color: #6c5ce7; color: white; }
        .category-PI_CJ_SC { background-color: #a29bfe; color: white; }
        .category-GENERAL { background-color: #74b9ff; color: white; }
        .info-label {
            font-weight: 600;
            color: #495057;
        }
        .content-section {
            background-color: #f8f9fa;
            padding: 1.5rem;
            border-radius: 8px;
            white-space: pre-wrap;
            word-wrap: break-word;
        }
    </style>
</head>
<body class="bg-light">

<div class="container">
    <div class="view-container">
        <div class="card">
            <div class="card-header">
                <div class="d-flex align-items-center justify-content-between">
                    <div class="d-flex align-items-center">
                        <a href="${pageContext.request.contextPath}/comments" 
                           class="btn btn-outline-light me-3">
                            <i class="bi bi-arrow-left"></i>
                        </a>
                        <div>
                            <h4 class="mb-0">
                                <i class="bi bi-eye me-2"></i>View Comment
                            </h4>
                            <p class="mb-0 mt-2 small opacity-75">Comment details and information</p>
                        </div>
                    </div>
                    <span class="category-badge category-${comment.category}">
                        ${fn:replace(comment.category, '_', ' ')}
                    </span>
                </div>
            </div>
            
            <div class="card-body p-4">
                <!-- Title -->
                <div class="mb-4">
                    <h3>${comment.title}</h3>
                </div>

                <!-- Content -->
                <div class="mb-4">
                    <label class="info-label mb-2">
                        <i class="bi bi-file-text me-1"></i>Content
                    </label>
                    <div class="content-section">
                        ${comment.content}
                    </div>
                </div>

                <!-- Metadata -->
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="info-label">
                            <i class="bi bi-person me-1"></i>Created By
                        </label>
                        <p class="mb-0">${comment.createdBy}</p>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="info-label">
                            <i class="bi bi-calendar-event me-1"></i>Created Date
                        </label>
                        <p class="mb-0">
                            ${comment.createdDate.toString().replace('T', ' ').substring(0, 19)}
                        </p>
                    </div>
                    <c:if test="${not empty comment.modifiedBy}">
                        <div class="col-md-6 mb-3">
                            <label class="info-label">
                                <i class="bi bi-person-check me-1"></i>Modified By
                            </label>
                            <p class="mb-0">${comment.modifiedBy}</p>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="info-label">
                                <i class="bi bi-calendar-check me-1"></i>Modified Date
                            </label>
                            <p class="mb-0">
                                ${comment.modifiedDate.toString().replace('T', ' ').substring(0, 19)}
                            </p>
                        </div>
                    </c:if>
                </div>

                <!-- Action Buttons -->
                <div class="d-flex gap-2 mt-4 pt-3 border-top">
                    <a href="${pageContext.request.contextPath}/comments/edit/${comment.id}" 
                       class="btn btn-primary">
                        <i class="bi bi-pencil me-1"></i>Edit
                    </a>
                    <form action="${pageContext.request.contextPath}/comments/delete/${comment.id}" 
                          method="post" 
                          style="display: inline;">
                        <button type="submit" 
                                class="btn btn-danger"
                                onclick="return confirm('Are you sure you want to delete this comment?')">
                            <i class="bi bi-trash me-1"></i>Delete
                        </button>
                    </form>
                    <a href="${pageContext.request.contextPath}/comments" 
                       class="btn btn-outline-secondary ms-auto">
                        <i class="bi bi-arrow-left me-1"></i>Back to List
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
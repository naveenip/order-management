<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Comments Management - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
            border-radius: 10px;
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
        
        .comment-card {
            transition: all 0.3s ease;
            border: none;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .comment-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        .filter-section {
            background-color: #f8f9fa;
            padding: 1.5rem;
            border-radius: 10px;
            margin-bottom: 2rem;
        }
        .search-box {
            border-radius: 50px;
            border: 2px solid #e9ecef;
            padding: 0.75rem 1.5rem;
        }
        .search-box:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .comment-content {
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-overflow: ellipsis;
        }
    </style>
</head>
<body class="bg-light">

<div class="container-fluid mt-4 mb-5">
    
    <!-- Page Header -->
    <div class="page-header">
        <div class="container-fluid">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <div class="d-flex align-items-center">
                        <a href="${pageContext.request.contextPath}/dashboard" 
                           class="btn btn-outline-light me-3">
                            <i class="bi bi-arrow-left"></i>
                        </a>
                        <div>
                            <h2 class="mb-0">
                                <i class="bi bi-chat-left-text-fill me-2"></i>Comments Management
                            </h2>
                            <p class="mb-0 mt-2 opacity-75">Manage comments across different categories</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 text-end">
                    <a href="${pageContext.request.contextPath}/comments/create" 
                       class="btn btn-light btn-lg">
                        <i class="bi bi-plus-circle me-2"></i>Add New Comment
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Success/Error Messages -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Filter Section -->
    <div class="filter-section">
        <form action="${pageContext.request.contextPath}/comments" method="get">
            <div class="row g-3 align-items-end">
                <div class="col-md-5">
                    <label class="form-label fw-bold">
                        <i class="bi bi-search me-1"></i>Search Comments
                    </label>
                    <input type="text" 
                           name="search" 
                           class="form-control search-box" 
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
                <div class="col-md-3">
                    <button type="submit" class="btn btn-primary w-100">
                        <i class="bi bi-search me-1"></i>Search
                    </button>
                    <a href="${pageContext.request.contextPath}/comments" 
                       class="btn btn-outline-secondary w-100 mt-2">
                        <i class="bi bi-arrow-clockwise me-1"></i>Clear
                    </a>
                </div>
            </div>
        </form>
    </div>

    <!-- Comments Grid -->
    <div class="row">
        <c:choose>
            <c:when test="${empty comments}">
                <div class="col-12">
                    <div class="card text-center py-5">
                        <div class="card-body">
                            <i class="bi bi-inbox" style="font-size: 4rem; color: #ccc;"></i>
                            <h4 class="mt-3 text-muted">No Comments Found</h4>
                            <p class="text-muted">Start by adding your first comment</p>
                            <a href="${pageContext.request.contextPath}/comments/create" 
                               class="btn btn-primary mt-3">
                                <i class="bi bi-plus-circle me-2"></i>Add Comment
                            </a>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${comments}" var="comment">
                    <div class="col-md-6 col-lg-4 mb-4">
                        <div class="card comment-card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start mb-3">
                                    <span class="category-badge category-${comment.category}">
                                        ${fn:replace(comment.category, '_', ' ')}
                                    </span>
                                    <div class="dropdown">
                                        <button class="btn btn-sm btn-link text-muted" 
                                                type="button" 
                                                data-bs-toggle="dropdown">
                                            <i class="bi bi-three-dots-vertical"></i>
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li>
                                                <a class="dropdown-item" 
                                                   href="${pageContext.request.contextPath}/comments/view/${comment.id}">
                                                    <i class="bi bi-eye me-2"></i>View
                                                </a>
                                            </li>
                                            <li>
                                                <a class="dropdown-item" 
                                                   href="${pageContext.request.contextPath}/comments/edit/${comment.id}">
                                                    <i class="bi bi-pencil me-2"></i>Edit
                                                </a>
                                            </li>
                                            <li><hr class="dropdown-divider"></li>
                                            <li>
                                                <form action="${pageContext.request.contextPath}/comments/delete/${comment.id}" 
                                                      method="post" 
                                                      style="margin: 0;">
                                                    <button type="submit" 
                                                            class="dropdown-item text-danger"
                                                            onclick="return confirm('Are you sure you want to delete this comment?')">
                                                        <i class="bi bi-trash me-2"></i>Delete
                                                    </button>
                                                </form>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                
                                <h5 class="card-title mb-3">${comment.title}</h5>
                                
                                <p class="card-text comment-content text-muted">
                                    ${comment.content}
                                </p>
                                
                                <div class="mt-3 pt-3 border-top">
                                    <small class="text-muted">
                                        <i class="bi bi-person me-1"></i>${comment.createdBy}
                                    </small>
                                    <br>
                                    <small class="text-muted">
                                        <i class="bi bi-calendar me-1"></i>
                                        ${comment.createdDate.toString().replace('T', ' ').substring(0, 16)}
                                    </small>
                                    <c:if test="${not empty comment.modifiedDate}">
                                        <br>
                                        <small class="text-muted">
                                            <i class="bi bi-pencil me-1"></i>Modified: 
                                            ${comment.modifiedDate.toString().replace('T', ' ').substring(0, 16)}
                                        </small>
                                    </c:if>
                                </div>
                            </div>
                            <div class="card-footer bg-transparent border-top-0">
                                <a href="${pageContext.request.contextPath}/comments/view/${comment.id}" 
                                   class="btn btn-sm btn-outline-primary w-100">
                                    <i class="bi bi-eye me-1"></i>View Details
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Summary -->
    <c:if test="${not empty comments}">
        <div class="card mt-4">
            <div class="card-body">
                <div class="row text-center">
                    <div class="col-md-12">
                        <h5 class="text-muted">
                            <i class="bi bi-info-circle me-2"></i>
                            Showing ${comments.size()} 
                            <c:choose>
                                <c:when test="${not empty selectedCategory}">
                                    ${fn:replace(selectedCategory, '_', ' ')}
                                </c:when>
                                <c:otherwise>
                                    Total
                                </c:otherwise>
                            </c:choose>
                            ${comments.size() == 1 ? 'Comment' : 'Comments'}
                        </h5>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
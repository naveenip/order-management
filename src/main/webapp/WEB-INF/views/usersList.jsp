<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users Management - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 0.75rem;
        }
        .role-badge {
            font-size: 0.7rem;
            padding: 0.25rem 0.5rem;
            margin: 0.1rem;
        }
        .badge-status {
            font-size: 0.75rem;
            padding: 0.35rem 0.65rem;
        }
        .action-buttons .btn {
            padding: 0.25rem 0.5rem;
            font-size: 0.8rem;
        }
        .table thead th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-size: 0.85rem;
            padding: 0.6rem 0.75rem;
            font-weight: 600;
        }
        .table tbody td {
            padding: 0.6rem 0.75rem;
            font-size: 0.85rem;
            vertical-align: middle;
        }
    </style>
</head>
<body class="bg-light">

<div class="container-fluid my-2">
    
    <div class="page-header">
        <div class="d-flex align-items-center justify-content-between">
            <div class="d-flex align-items-center gap-3">
                <a href="${pageContext.request.contextPath}/orders/dashboard" class="back-link">
                    <i class="bi bi-arrow-left me-1"></i>
                </a>
                <div class="vr" style="opacity: 0.5;"></div>
                <div>
                    <h5 class="mb-0">
                        <i class="bi bi-clock-history me-2"></i>Users Management
                    </h5>
                    <small class="opacity-75">Manage system users and their roles</small>
                </div>
            </div>
            <div>
                <a href="${pageContext.request.contextPath}/admin/registerUser"
                   class="btn btn-light btn-sm">
                    <i class="bi bi-person-plus me-1"></i>Add New User
                </a>
            </div>
        </div>
    </div>

    <!-- Success/Error Messages -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show py-2" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i><small>${successMessage}</small>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show py-2" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i><small>${errorMessage}</small>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Statistics Bar -->
    <div class="stats-bar">
        <div class="d-flex gap-3 justify-content-start flex-wrap">
            <div class="stat-item">
                <i class="bi bi-people-fill stat-icon text-primary"></i>
                <div>
                    <div class="text-muted" style="font-size:0.7rem;">Total Users</div>
                    <div class="stat-value text-primary">${users.size()}</div>
                </div>
            </div>
            
            <div class="stat-item">
                <i class="bi bi-person-check-fill stat-icon text-success"></i>
                <div>
                    <div class="text-muted" style="font-size:0.7rem;">Active</div>
                    <c:set var="activeCount" value="0" />
                    <c:forEach items="${users}" var="user">
                        <c:if test="${user.enabled}">
                            <c:set var="activeCount" value="${activeCount + 1}" />
                        </c:if>
                    </c:forEach>
                    <div class="stat-value text-success">${activeCount}</div>
                </div>
            </div>
            
            <div class="stat-item">
                <i class="bi bi-person-x-fill stat-icon text-danger"></i>
                <div>
                    <div class="text-muted" style="font-size:0.7rem;">Inactive</div>
                    <div class="stat-value text-danger">${users.size() - activeCount}</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Users Table -->
    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-sm table-hover table-striped table-bordered mb-0">
                    <thead>
                        <tr>
                            <th width="4%">ID</th>
                            <th width="18%">User</th>
                            <th width="22%">Email</th>
                            <th width="20%">Roles</th>
                            <th width="10%" class="text-center">Status</th>
                            <th width="26%" class="text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty users}">
                                <tr>
                                    <td colspan="6" class="text-center py-4">
                                        <i class="bi bi-inbox" style="font-size: 2rem; color: #ccc;"></i>
                                        <p class="text-muted mt-2 mb-0">No users found</p>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${users}" var="user">
                                    <tr>
                                        <td>${user.id}</td>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="user-avatar">
                                                    ${user.username.substring(0, 1).toUpperCase()}
                                                </div>
                                                <strong style="font-size:0.85rem;">${user.username}</strong>
                                            </div>
                                        </td>
                                        <td>
                                            <i class="bi bi-envelope me-1 text-muted"></i>${user.email}
                                        </td>
                                        <td>
                                            <c:forEach items="${user.roles}" var="role">
                                                <span class="badge bg-info role-badge">${role.roleName}</span>
                                            </c:forEach>
                                        </td>
                                        <td class="text-center">
                                            <c:choose>
                                                <c:when test="${user.enabled}">
                                                    <span class="badge bg-success badge-status">
                                                        <i class="bi bi-check-circle me-1"></i>Active
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-danger badge-status">
                                                        <i class="bi bi-x-circle me-1"></i>Inactive
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-center">
                                            <div class="action-buttons d-inline-flex gap-1">
                                                <!-- Edit Button -->
                                                <a href="${pageContext.request.contextPath}/admin/users/edit/${user.id}" 
                                                   class="btn btn-sm btn-outline-primary"
                                                   title="Edit User">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                                
                                                <!-- Toggle Status Button -->
                                                <form action="${pageContext.request.contextPath}/admin/users/toggle-status/${user.id}" 
                                                      method="post" 
                                                      class="d-inline">
                                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>    
                                                    <button type="submit" 
                                                            class="btn btn-sm ${user.enabled ? 'btn-outline-warning' : 'btn-outline-success'}"
                                                            title="${user.enabled ? 'Deactivate' : 'Activate'}"
                                                            onclick="return confirm('Are you sure you want to ${user.enabled ? 'deactivate' : 'activate'} this user?')">
                                                        <i class="bi ${user.enabled ? 'bi-pause-circle' : 'bi-play-circle'}"></i>
                                                    </button>
                                                </form>
                                                
                                                <!-- Delete Button -->
                                                <form action="${pageContext.request.contextPath}/admin/users/delete/${user.id}" 
                                                      method="post" 
                                                      class="d-inline">
                                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>  
                                                    <button type="submit" 
                                                            class="btn btn-sm btn-outline-danger"
                                                            title="Delete User"
                                                            onclick="return confirm('Are you sure you want to delete this user? This action cannot be undone.')">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </form>
                                            </div>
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

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
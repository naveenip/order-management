<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Modification/Update - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .registration-container {
            max-width: 600px;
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
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .form-check {
            padding: 0.5rem;
            margin-bottom: 0.5rem;
            border-radius: 5px;
            transition: background-color 0.2s;
        }
        .form-check:hover {
            background-color: #f8f9fa;
        }
        .form-check-input:checked {
            background-color: #667eea;
            border-color: #667eea;
        }
        .btn-register {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 0.75rem 2rem;
            font-weight: 500;
            transition: transform 0.2s;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        .required-asterisk {
            color: #dc3545;
        }
        .role-section {
            background-color: #f8f9fa;
            padding: 1rem;
            border-radius: 8px;
            border: 1px solid #e9ecef;
        }
    </style>
</head>
<body class="bg-light">

<div class="container">
    <div class="registration-container">
        <div class="card">
            <div class="card-header">
                <h4 class="mb-0">
                    <i class="bi bi-person-plus-fill me-2"></i>User Modification/Update
                </h4>
                <p class="mb-0 mt-2 small opacity-75">Update a users account</p>
            </div>
            
            
            <div class="card-body p-4">
            
            	<!-- Success Message -->
			    <c:if test="${not empty successMessage}">
			        <div class="alert alert-success alert-dismissible fade show" role="alert">
			            <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
			            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			        </div>
			    </c:if>
    
			    <!-- Error Message -->
			    <c:if test="${not empty errorMessage}">
			        <div class="alert alert-danger alert-dismissible fade show" role="alert">
			            <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
			            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			        </div>
			    </c:if>
			    
                <form:form method="post" action="${pageContext.request.contextPath}/admin/users/update/${userDto.id}"
                           modelAttribute="userDto">

                    <!-- Name Field -->
                    <div class="mb-3">
                        <label for="username" class="form-label">
                            Full Name <span class="required-asterisk">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                            <form:input path="username" 
                                        id="username"
                                        class="form-control" 
                                        placeholder="Enter full name"
                                        required="true"/>
                        </div>
                    </div>

                    <!-- Email Field -->
                    <div class="mb-3">
                        <label for="email" class="form-label">
                            Email Address <span class="required-asterisk">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                            <form:input path="email" 
                                        id="email"
                                        class="form-control" 
                                        type="email"
                                        placeholder="Enter email address"
                                        required="true"/>
                        </div>
                    </div>

                    <!-- Role Selection -->
                    <div class="mb-4">
                        <label class="form-label">
                            Assign Roles <span class="required-asterisk">*</span>
                        </label>
                        <div class="role-section">
                            <c:forEach items="${roles}" var="role">
                                <div class="form-check">
                                    <form:checkbox path="roleIds" 
                                                   value="${role.id}" 
                                                   class="form-check-input" 
                                                   id="role_${role.id}" />
                                    <label class="form-check-label" for="role_${role.id}">
                                        <i class="bi bi-shield-check me-1"></i>${role.roleName}
                                    </label>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <!-- Password Field -->
                    <div class="mb-3">
                        <label for="password" class="form-label">
                            Password <span class="required-asterisk">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-lock"></i></span>
                            <form:password path="password" 
                                          id="password"
                                          class="form-control"
                                          placeholder="Enter password"
                                          required="true"/>
                        </div>
                        <small class="form-text text-muted">
                            <i class="bi bi-info-circle"></i> Password must be at least 8 characters
                        </small>
                    </div>

                    <!-- Submit Button -->
                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary btn-register">
                            <i class="bi bi-person-check me-2"></i>Update User
                        </button>
                        <a href="${pageContext.request.contextPath}/orders/dashboard" 
                           class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left me-2"></i>Cancel
                        </a>
                    </div>

                </form:form>
            </div>
        </div>
        
        <!-- Footer Note -->
        <div class="text-center mt-3">
            <small class="text-muted">
                <i class="bi bi-shield-lock"></i> All information is securely encrypted
            </small>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
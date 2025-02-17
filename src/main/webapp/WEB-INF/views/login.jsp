<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>     
    
    
<!DOCTYPE html>
<html>
<head>
	<meta charset="ISO-8859-1">
	<title>Order Management</title>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"> 
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">
	
	<link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" 
		  sizes="64x64" type="image/icon type">
</head>

<body>
    
    <div class="container vh-100 d-flex justify-content-center align-items-center">
        <div class="row w-100">
            <div class="col-md-4 offset-md-4">
                <div class="card">
                    <div class="card-body">
                        <h3 class="card-title text-center">Login</h3>
                        <c:url value="/login" var="loginUrl"/>  
						<form action="${loginUrl}" method="post">
                        	<c:if test="${param.error != null}">          
						        <p class="text-danger">  
						            Invalid username and password.  
						        </p>  
						    </c:if>  
						    <c:if test="${param.logout != null}">         
						        <p class="text-danger">  
						            You have been logged out.  
						        </p>  
						    </c:if> 
                            <div class="mb-3">
                                <label for="user" class="form-label">Username</label>
                                <input type="text" class="form-control" id="username" name="username"
                                		placeholder="Enter your user name" required>
                            </div>
                            <div class="mb-3">
                                <label for="password" class="form-label">Password</label>
                                <input type="password" class="form-control"  id="password" name="password"
                                    	placeholder="Enter your password" required>
                            </div>
                            <input type="hidden" name="${_csrf.parameterName}"  value="${_csrf.token}"/>  
                            <button type="submit" class="btn btn-primary w-100">Login</button>
                        </form>
                       <!--  <div class="text-center mt-3">
                            <a href="#">Forgot Password?</a>
                        </div>
                        <div class="text-center mt-1">
                            <a href="#">Sign Up</a>
                        </div> -->
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>


<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring" %>

<!DOCTYPE html>
<html>
<head>
    <title>Header</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
</head>
<body>
	 <nav class="navbar navbar-expand-md bg-dark navbar-dark">
      <div class="container-fluid">
        <a href="${pageContext.request.contextPath}/orders/orderManagement" class="navbar-brand">
        		<img src="${pageContext.request.contextPath}/resources/images/logo.png"
										 width="80" height="80" class="ms-2"></a>
		<h1 class="text-white">GN² Solutions</h1>
        <div class="collapse navbar-collapse" id="navbarNav">
          <ul class="navbar-nav ms-auto">
            <li class="nav-item border border-white p-1 active">
	            <span class="navbar-text se-3 text-white text-capitalize" id="welcome-message">
	            					Welcome ${sessionScope.username} </span>
	            <p class="navbar-text se-3 text-white">
	            					Login Time: <span>${sessionScope.loggedInTime}</span></p>
	            <input type="hidden" id="loggedInUser" value="${sessionScope.username}" />
            </li>
            <li class="nav-item ms-2">
               <button class="btn btn-danger" onclick="confirmLogout(event)">
               Logout</button>
            </li>
          </ul>
        </div>
      </div>
    </nav>


<script type="text/javascript">
		function confirmLogout(event) {
            event.preventDefault();
            var confirmLogout = confirm("Are you sure you want to logout?");
            if (confirmLogout) {
                // If the user clicks "OK", redirect to the logout URL
                window.location.href = "${pageContext.request.contextPath}/logout?logout"; 
            }
            // If the user clicks "Cancel", do nothing
        }
</script>
</body>
</html>

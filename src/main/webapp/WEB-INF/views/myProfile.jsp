<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
</head>
<body>
	<%@ include file="/WEB-INF/includes/header.jsp" %>
	
<div class="container mt-2">
	<a href="${pageContext.request.contextPath}/orders/dashboard">Home</a>
	
	<div class="border border-dark p-2 mt-2">
	
		<div class="row">
		
            <!-- Profile Picture Section -->
            <div class="col-md-4 text-center">
                <img src="https://via.placeholder.com/150" class="rounded-circle img-fluid" alt="Profile Picture">
            </div>
            <!-- Profile Information Section -->
            
            <div class="col-md-8">
                <h2 class="display-5">John Doe</h2>
                <p class="lead">Software Developer</p>
                <p>
                    <strong>Email:</strong> johndoe@example.com <br>
                    <strong>Location:</strong> San Francisco, USA
                </p>
                <hr>
                <h4>About Me</h4>
                <p>
                    I am a passionate software developer with over 5 years of experience in web development,
                    specializing in Java, Spring, and frontend technologies. I love solving complex problems and
                    building scalable applications.
                </p>
            </div>
        </div>

        <!-- Additional Information Section -->
        <div class="row mt-5">
            <div class="col-md-6">
                <h4>Skills</h4>
                <ul class="list-group">
                    <li class="list-group-item">Java</li>
                    <li class="list-group-item">Spring Boot</li>
                </ul>
            </div>
            <div class="col-md-6">
                <h4>Contact</h4>
                <ul class="list-group">
                    <li class="list-group-item">
                        <strong>Phone:</strong> +123456789
                    </li>
                    <li class="list-group-item">
                        <strong>LinkedIn:</strong> <a href="#">linkedin.com/in/johndoe</a>
                    </li>
                    <li class="list-group-item">
                        <strong>GitHub:</strong> <a href="#">github.com/johndoe</a>
                    </li>
                </ul>
            </div>
        </div>
	</div>
	
</div>
	
	
</body>
</html>
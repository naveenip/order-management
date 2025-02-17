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
	
   <section class="py-1">
    <div class="container">
      <h2 class="text-center mb-4">Contact Us</h2>
      <div class="row justify-content-center">
        <div class="col-md-6">
          <div class="card shadow">
            <div class="card-body">
              <h5 class="card-title">Get in Touch</h5>
              <p class="card-text">Feel free to reach out to us using the following details:</p>

              <ul class="list-group list-group-flush">
                <li class="list-group-item">
                  <strong>Address:</strong> <br>
                  1234 Company St., Business City, Country
                </li>
                <li class="list-group-item">
                  <strong>Email:</strong> <br>
                  contact@companyname.com
                </li>
                <li class="list-group-item">
                  <strong>Phone:</strong> <br>
                  +123 456 7890
                </li>
                <li class="list-group-item">
                  <strong>Working Hours:</strong> <br>
                  Mon-Fri, 9 AM - 5 PM
                </li>
              </ul>

              <div class="mt-4 text-center">
                <a href="mailto:contact@companyname.com" class="btn btn-primary">Email Us</a>
                <!-- replace mail id with the company mail id -->
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</div>
</body>
</html>
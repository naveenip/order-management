<!-- WEB-INF/views/error.jsp -->
<%@ page isErrorPage="true" %>
<html>
<head>
    <title>Error Page</title>
</head>
<body>
    <h1>An error occurred</h1>
    <p>Sorry, something went wrong. Please try again later.</p>
    <a href="${pageContext.request.contextPath}/orders/orderManagement"> Refresh </a>
</body>
</html>

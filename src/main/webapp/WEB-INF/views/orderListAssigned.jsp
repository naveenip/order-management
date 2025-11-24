<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
 <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
</head>

<body>
	<%@ include file="/WEB-INF/includes/header.jsp" %>
	
	<!-- Main Container -->
    <div class="container mt-5">
        <!-- Panel: Assigned Order List -->
        <div class="card">
            <div class="card-header bg-success text-white">
                Assigned Order List
            </div>
            <div class="card-body">
                <table class="table table-striped table-bordered">
                    <thead class="table-primary">
                        <tr>
                            <th>Sl. No</th>
                            <!-- <th>Cust ID</th> -->
                            <th>Cust Ref No</th>
                            <th>Received Date</th>
                            <th>Order Type</th>
                            <th>XYZ</th>
                            <th>State</th>
                            <th>Country</th>
                            <th>Send Date</th>
                            <th>Status</th>
                            <th>Due Date</th>
                            <th>Q-Time</th>
                        </tr>
                    </thead>
                    <tbody id="assigned-orders">
                        <!-- Rows with order data will be inserted here -->
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Example data for the table
        const orderData = [
            { slNo: 1, custId: 'C001', custRefNo: 'CR001', receivedDate: '2024-08-01', orderType: 'Type A', xyz: 'XYZ1', state: 'CA', country: 'USA', sendDate: '2024-08-05', status: 'Pending', dueDate: '2024-08-15', qTime: '48 hrs' },
            { slNo: 2, custId: 'C002', custRefNo: 'CR002', receivedDate: '2024-08-02', orderType: 'Type B', xyz: 'XYZ2', state: 'NY', country: 'USA', sendDate: '2024-08-06', status: 'Completed', dueDate: '2024-08-16', qTime: '72 hrs' },
            { slNo: 3, custId: 'C003', custRefNo: 'CR003', receivedDate: '2024-08-03', orderType: 'Type C', xyz: 'XYZ3', state: 'TX', country: 'USA', sendDate: '2024-08-07', status: 'In Progress', dueDate: '2024-08-17', qTime: '24 hrs' }
        ];

        // Populate table with data
        const tableBody = document.getElementById('assigned-orders');
        orderData.forEach((order, index) => {
            const row = `<tr>
                <td>${index + 1}</td>
                <td>${order.custId}</td>
                <td>${order.custRefNo}</td>
                <td>${order.receivedDate}</td>
                <td>${order.orderType}</td>
                <td>${order.xyz}</td>
                <td>${order.state}</td>
                <td>${order.country}</td>
                <td>${order.sendDate}</td>
                <td>${order.status}</td>
                <td>${order.dueDate}</td>
                <td>${order.qTime}</td>
            </tr>`;
            tableBody.innerHTML += row;
        });
    </script>
</body>
</html>
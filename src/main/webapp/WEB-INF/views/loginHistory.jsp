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
    <title>Login History - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .filter-bar {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 0.75rem 1rem;
            margin-bottom: 1rem;
        }
        .badge-status {
            font-size: 0.75rem;
            padding: 0.35rem 0.65rem;
        }
        .session-duration {
            font-size: 0.8rem;
            color: #6c757d;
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
        .pagination {
            font-size: 0.85rem;
        }
        .pagination .page-link {
            padding: 0.4rem 0.65rem;
        }
    </style>
</head>
<body class="bg-light">

<div class="container-fluid my-2">

    <!-- Page Header with Back Link -->
    <div class="page-header">
        <div class="d-flex align-items-center justify-content-between">
            <div class="d-flex align-items-center gap-3">
                <a href="${pageContext.request.contextPath}/orders/dashboard" class="back-link">
                    <i class="bi bi-arrow-left me-1"></i>
                </a>
                <div class="vr" style="opacity: 0.5;"></div>
                <div>
                    <h5 class="mb-0">
                        <i class="bi bi-clock-history me-2"></i>Login History
                    </h5>
                    <small class="opacity-75">Track user login and logout activities</small>
                </div>
            </div>
            <div>
                <a href="${pageContext.request.contextPath}/admin/users" 
                   class="btn btn-light btn-sm">
                    <i class="bi bi-people me-1"></i>Manage Users
                </a>
            </div>
        </div>
    </div>

    <!-- Statistics Bar -->
    <div class="stats-bar">
        <div class="d-flex gap-3 justify-content-start flex-wrap">
            <div class="stat-item">
                <i class="bi bi-box-arrow-in-right stat-icon text-primary"></i>
                <div>
                    <div class="text-muted" style="font-size:0.7rem;">Total Logins</div>
                    <div class="stat-value text-primary">${totalLogins}</div>
                </div>
            </div>
            
            <div class="stat-item">
                <i class="bi bi-clock-fill stat-icon text-success"></i>
                <div>
                    <div class="text-muted" style="font-size:0.7rem;">Active Sessions</div>
                    <div class="stat-value text-success">${activeSessions}</div>
                </div>
            </div>
            
            <div class="stat-item">
                <i class="bi bi-shield-exclamation stat-icon text-danger"></i>
                <div>
                    <div class="text-muted" style="font-size:0.7rem;">Failed Attempts</div>
                    <div class="stat-value text-danger">${failedAttempts}</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter Bar -->
    <div class="filter-bar">
        <form action="${pageContext.request.contextPath}/admin/login-history" method="get">
            <div class="row g-2 align-items-end">
                <div class="col-md-3">
                    <label class="form-label mb-1 fw-bold" style="font-size:0.82rem;">
                        <i class="bi bi-person me-1"></i>Username
                    </label>
                    <input type="text" 
                           name="username" 
                           class="form-control form-control-sm" 
                           placeholder="Filter by username..."
                           value="${username}">
                </div>
                <div class="col-md-2">
                    <label class="form-label mb-1 fw-bold" style="font-size:0.82rem;">
                        <i class="bi bi-calendar me-1"></i>Start Date
                    </label>
                    <input type="datetime-local" 
                           name="startDate" 
                           class="form-control form-control-sm"
                           value="${not empty startDate ? startDate.toString().substring(0, 16) : ''}">
                </div>
                <div class="col-md-2">
                    <label class="form-label mb-1 fw-bold" style="font-size:0.82rem;">
                        <i class="bi bi-calendar me-1"></i>End Date
                    </label>
                    <input type="datetime-local" 
                           name="endDate" 
                           class="form-control form-control-sm"
                           value="${not empty endDate ? endDate.toString().substring(0, 16) : ''}">
                </div>
                <div class="col-md-2">
                    <label class="form-label mb-1 fw-bold" style="font-size:0.82rem;">
                        <i class="bi bi-list-ol me-1"></i>Per Page
                    </label>
                    <select name="size" class="form-select form-select-sm" onchange="this.form.submit()">
                        <option value="25" ${pageSize == 25 ? 'selected' : ''}>25</option>
                        <option value="50" ${pageSize == 50 ? 'selected' : ''}>50</option>
                        <option value="100" ${pageSize == 100 ? 'selected' : ''}>100</option>
                        <option value="200" ${pageSize == 200 ? 'selected' : ''}>200</option>
                    </select>
                </div>
                <div class="col-md-3 d-flex gap-1">
                    <button type="submit" class="btn btn-sm btn-primary flex-fill">
                        <i class="bi bi-funnel me-1"></i>Apply
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/login-history" 
                       class="btn btn-sm btn-outline-secondary flex-fill">
                        <i class="bi bi-arrow-clockwise me-1"></i>Reset
                    </a>
                </div>
            </div>
        </form>
    </div>

    <!-- Login History Table -->
    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-sm table-hover table-striped table-bordered mb-0">
                    <thead>
                        <tr>
                            <th width="5%">ID</th>
                            <th width="18%">Username</th>
                            <th width="18%">Login Time</th>
                            <th width="18%">Logout Time</th>
                            <th width="13%">Duration</th>
                            <th width="13%" class="text-center">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty loginHistories}">
                                <tr>
                                    <td colspan="6" class="text-center py-4">
                                        <i class="bi bi-inbox" style="font-size: 2rem; color: #ccc;"></i>
                                        <p class="text-muted mt-2 mb-0">No login history found</p>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${loginHistories}" var="history">
                                    <tr>
                                        <td>${history.id}</td>
                                        <td>
                                            <i class="bi bi-person-circle me-1"></i>
                                            <strong>${history.username}</strong>
                                        </td>
                                        <td>
                                            <i class="bi bi-calendar-event me-1 text-muted"></i>
                                            <small>${history.formattedLoginTime}</small>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty history.logoutTime}">
                                                    <i class="bi bi-calendar-event me-1 text-muted"></i>
                                                    <small>${history.formattedLogoutTime}</small>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted"><small>Still Active</small></span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty history.logoutTime}">
                                                    <span class="session-duration">
                                                        <i class="bi bi-hourglass-split me-1"></i>
                                                        ${history.sessionDuration}
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">-</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-center">
										    <c:choose>
										        <c:when test="${history.status == 'ACTIVE'}">
										            <span class="badge bg-success" title="Currently logged in">
										                <i class="bi bi-circle-fill"></i> Active
										            </span>
										        </c:when>
										        <c:when test="${history.status == 'LOGGED_OUT'}">
										            <span class="badge bg-secondary" title="Explicitly logged out">
										                <i class="bi bi-box-arrow-right"></i> Logged Out
										            </span>
										        </c:when>
										        <c:when test="${history.status == 'TIMED_OUT'}">
										            <span class="badge bg-warning text-dark" title="Session expired due to inactivity">
										                <i class="bi bi-clock-history"></i> Timed Out
										            </span>
										        </c:when>
										        <c:when test="${history.status == 'FAILED'}">
										            <span class="badge bg-danger" title="${history.failureReason}">
										                <i class="bi bi-x-circle-fill"></i> Failed
										            </span>
										        </c:when>
										        <c:otherwise>
										            <span class="badge bg-light text-dark">${history.status}</span>
										        </c:otherwise>
										    </c:choose>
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

    <!-- Pagination -->
    <c:if test="${totalPages > 1}">
        <div class="card mt-2">
            <div class="card-body py-2">
                <div class="row align-items-center">
                    <div class="col-md-5">
                        <p class="mb-0 text-muted" style="font-size:0.85rem;">
                            Showing page ${currentPage + 1} of ${totalPages} 
                            (${totalRecords} total records)
                        </p>
                    </div>
                    <div class="col-md-7">
                        <nav aria-label="Page navigation">
                            <ul class="pagination justify-content-end mb-0">
                                <!-- First Page -->
                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link" 
                                       href="?page=0&size=${pageSize}${not empty username ? '&username='.concat(username) : ''}${not empty startDate ? '&startDate='.concat(startDate.toString().substring(0, 16)) : ''}${not empty endDate ? '&endDate='.concat(endDate.toString().substring(0, 16)) : ''}">
                                        <i class="bi bi-chevron-double-left"></i>
                                    </a>
                                </li>
                                
                                <!-- Previous Page -->
                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link" 
                                       href="?page=${currentPage - 1}&size=${pageSize}${not empty username ? '&username='.concat(username) : ''}${not empty startDate ? '&startDate='.concat(startDate.toString().substring(0, 16)) : ''}${not empty endDate ? '&endDate='.concat(endDate.toString().substring(0, 16)) : ''}">
                                        <i class="bi bi-chevron-left"></i>
                                    </a>
                                </li>
                                
                                <!-- Page Numbers -->
                                <c:forEach begin="${currentPage > 2 ? currentPage - 2 : 0}" 
                                          end="${currentPage + 2 < totalPages ? currentPage + 2 : totalPages - 1}" 
                                          var="i">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link" 
                                           href="?page=${i}&size=${pageSize}${not empty username ? '&username='.concat(username) : ''}${not empty startDate ? '&startDate='.concat(startDate.toString().substring(0, 16)) : ''}${not empty endDate ? '&endDate='.concat(endDate.toString().substring(0, 16)) : ''}">
                                            ${i + 1}
                                        </a>
                                    </li>
                                </c:forEach>
                                
                                <!-- Next Page -->
                                <li class="page-item ${currentPage >= totalPages - 1 ? 'disabled' : ''}">
                                    <a class="page-link" 
                                       href="?page=${currentPage + 1}&size=${pageSize}${not empty username ? '&username='.concat(username) : ''}${not empty startDate ? '&startDate='.concat(startDate.toString().substring(0, 16)) : ''}${not empty endDate ? '&endDate='.concat(endDate.toString().substring(0, 16)) : ''}">
                                        <i class="bi bi-chevron-right"></i>
                                    </a>
                                </li>
                                
                                <!-- Last Page -->
                                <li class="page-item ${currentPage >= totalPages - 1 ? 'disabled' : ''}">
                                    <a class="page-link" 
                                       href="?page=${totalPages - 1}&size=${pageSize}${not empty username ? '&username='.concat(username) : ''}${not empty startDate ? '&startDate='.concat(startDate.toString().substring(0, 16)) : ''}${not empty endDate ? '&endDate='.concat(endDate.toString().substring(0, 16)) : ''}">
                                        <i class="bi bi-chevron-double-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
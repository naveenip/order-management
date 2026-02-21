<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="_csrf" content="${_csrf.token}"/>
    <meta name="_csrf_header" content="${_csrf.headerName}"/>
    
    <title>State/County Management - Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
    <style>
        .filter-card {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 0.75rem 1rem;
            margin-bottom: 1rem;
        }
        .section-btn {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.4rem 0.85rem;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 500;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
            text-decoration: none;
            white-space: nowrap;
        }
        .section-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
        }
        .section-btn.disabled {
            opacity: 0.45;
            pointer-events: none;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        .btn-search-links  { background: #667eea; color: white; }
        .btn-search-links:hover  { background: #5a6fd6; color: white; }
        .btn-disclaimers   { background: #f5576c; color: white; }
        .btn-disclaimers:hover   { background: #e04358; color: white; }
        .btn-requirements  { background: #4facfe; color: white; }
        .btn-requirements:hover  { background: #3a9dee; color: white; }
        .btn-ce            { background: #43e97b; color: white; }
        .btn-ce:hover            { background: #35cc68; color: white; }

        .selection-info {
            background: #e8f4fd;
            border: 1px solid #bee5eb;
            border-radius: 6px;
            padding: 0.4rem 0.85rem;
            font-size: 0.85rem;
            color: #0c5460;
            display: none;
        }
        .selection-warning {
            background: #fff3cd;
            border: 1px solid #ffc107;
            border-radius: 6px;
            padding: 0.4rem 0.85rem;
            font-size: 0.82rem;
            color: #856404;
        }
        .form-select-sm, .form-control-sm {
            font-size: 0.85rem;
        }
        .section-divider {
            border: 0;
            border-top: 1px solid #dee2e6;
            margin: 0.6rem 0;
        }
    </style>
</head>

<body class="bg-light">

    <div class="container-fluid my-2">
        <!-- Page Header -->
        <div class="page-header">
            <div class="d-flex align-items-center justify-content-between">
                <div class="d-flex align-items-center gap-3">
	                <a href="${pageContext.request.contextPath}/orders/dashboard" class="back-link">
	                    <i class="bi bi-arrow-left me-1"></i>
	                </a>
	                <div class="vr" style="opacity: 0.5;"></div>
	                <div>
	                    <h5 class="mb-0">
	                        <i class="bi bi-geo-alt-fill me-2"></i>State &amp; County Management
	                    </h5>
	                    <small class="opacity-75">Manage search links, disclaimers, requirements and CE by state &amp; county</small>
	                </div>
	            </div>
            </div>
        </div>
        
        <!-- State & County Selection + Action Buttons - All in one row -->
        <div class="filter-card">
            <div class="row g-2 align-items-end">

                <!-- State Dropdown -->
                <div class="col-md-3">
                    <label for="stateSelect" class="form-label mb-1 fw-bold" style="font-size:0.82rem;">
                        <i class="bi bi-map me-1"></i>State
                    </label>
                    <select id="stateSelect" class="form-select form-select-sm">
                        <option value="">-- Select State --</option>
                        <c:forEach items="${states}" var="state">
                            <option value="${state.id}" data-name="${state.name}">
                                ${state.name} (${state.code})
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <!-- County Dropdown -->
                <div class="col-md-3">
                    <label for="countySelect" class="form-label mb-1 fw-bold" style="font-size:0.82rem;">
                        <i class="bi bi-geo me-1"></i>County
                    </label>
                    <select id="countySelect" class="form-select form-select-sm" disabled>
                        <option value="">-- Select County --</option>
                    </select>
                </div>

                <!-- Action Buttons -->
                <div class="col-md-6">
                    <label class="form-label mb-1 fw-bold d-block" style="font-size:0.82rem;">
                        <i class="bi bi-grid me-1"></i>Manage Section
                    </label>
                    <div class="d-flex gap-2 flex-wrap">
                        <a id="btnSearchLinks" href="#" 
                           class="section-btn btn-search-links disabled">
                            <i class="bi bi-link-45deg"></i>Search Links
                        </a>
                        <a id="btnDisclaimers" href="#" 
                           class="section-btn btn-disclaimers disabled">
                            <i class="bi bi-exclamation-triangle"></i>Disclaimers
                        </a>
                        <a id="btnRequirements" href="#" 
                           class="section-btn btn-requirements disabled">
                            <i class="bi bi-card-checklist"></i>Requirements
                        </a>
                        <a id="btnCE" href="#" 
                           class="section-btn btn-ce disabled">
                            <i class="bi bi-person-badge"></i>CE
                        </a>
                    </div>
                </div>
            </div>

            <!-- Selection Info / Warning -->
            <div class="row mt-2">
                <div class="col-12">
                    <div id="selectionInfo" class="selection-info">
                        <i class="bi bi-check-circle-fill me-1 text-success"></i>
                        <strong>Selected:</strong> <span id="selectedStateCountyText"></span>
                        &nbsp;|&nbsp; Click any button above to manage that section.
                    </div>
                    <div id="selectionWarning" class="selection-warning">
                        <i class="bi bi-exclamation-triangle-fill me-1"></i>
                        Please select a <strong>State</strong> and <strong>County</strong> to enable the management sections.
                    </div>
                </div>
            </div>
        </div>

        <!-- Info Table -->
        <div class="card">
            <div class="card-header bg-primary text-white py-2">
                <div class="d-flex align-items-center justify-content-between">
                    <span>
                        <i class="bi bi-info-circle me-2"></i>Section Overview
                    </span>
                </div>
            </div>
            <div class="card-body p-0">
                <table class="table table-sm table-striped table-bordered mb-0">
                    <thead class="table-light">
                        <tr>
                            <th width="5%">#</th>
                            <th width="20%">Section</th>
                            <th width="50%">Description</th>
                            <th width="25%">Fields Managed</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>1</td>
                            <td>
                                <span class="badge" style="background:#667eea;">
                                    <i class="bi bi-link-45deg me-1"></i>Search Links
                                </span>
                            </td>
                            <td>Manage search URLs and credentials for quick access to county resources</td>
                            <td>
                                <small class="text-muted">Category, Name, URL, UserID, Password, Notes</small>
                            </td>
                        </tr>
                        <tr>
                            <td>2</td>
                            <td>
                                <span class="badge" style="background:#f5576c;">
                                    <i class="bi bi-exclamation-triangle me-1"></i>Disclaimers
                                </span>
                            </td>
                            <td>Configure legal, tax, judgment &amp; general disclaimers per county</td>
                            <td>
                                <small class="text-muted">Judgment &amp; Lien, Tax, General, Legal</small>
                            </td>
                        </tr>
                        <tr>
                            <td>3</td>
                            <td>
                                <span class="badge" style="background:#4facfe;">
                                    <i class="bi bi-card-checklist me-1"></i>Requirements
                                </span>
                            </td>
                            <td>Define document and search requirements for deeds, taxes, judgments and more</td>
                            <td>
                                <small class="text-muted">Deed, DOT/Mortgage, Judgments, Taxes, Plat Map, etc.</small>
                            </td>
                        </tr>
                        <tr>
                            <td>4</td>
                            <td>
                                <span class="badge" style="background:#43e97b; color:#1a1a1a;">
                                    <i class="bi bi-person-badge me-1"></i>CE
                                </span>
                            </td>
                            <td>Manage contact examiner information and cost details per county</td>
                            <td>
                                <small class="text-muted">CE Name, Email, Address, Contact No, Cost Details</small>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

    </div><!-- end container -->

    <%@ include file="/WEB-INF/includes/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <script>
        $(document).ready(function () {

            var selectedStateId   = null;
            var selectedCountyId  = null;
            var selectedStateName = '';
            var selectedCountyName = '';

            var baseUrl = '${pageContext.request.contextPath}';

            // State change
            $('#stateSelect').on('change', function () {
                selectedStateId   = $(this).val();
                selectedStateName = $(this).find('option:selected').data('name') || '';
                selectedCountyId  = null;
                selectedCountyName = '';

                // Reset county
                $('#countySelect')
                    .html('<option value="">-- Select County --</option>')
                    .prop('disabled', true);

                disableButtons();

                if (selectedStateId) {
                    // Load counties via AJAX
                    $.ajax({
                        url: baseUrl + '/state-county/counties/' + selectedStateId,
                        type: 'GET',
                        success: function (counties) {
                            $('#countySelect').prop('disabled', false);
                            $.each(counties, function (i, c) {
                                $('#countySelect').append(
                                    $('<option></option>').val(c.id).text(c.name)
                                );
                            });
                        },
                        error: function () {
                            alert('Failed to load counties. Please try again.');
                        }
                    });
                }

                updateInfoBar();
            });

            // County change
            $('#countySelect').on('change', function () {
                selectedCountyId   = $(this).val();
                selectedCountyName = $(this).find('option:selected').text();

                if (selectedCountyId) {
                    enableButtons();
                } else {
                    disableButtons();
                }

                updateInfoBar();
            });

            function enableButtons() {
                var params = '?stateId=' + selectedStateId + '&countyId=' + selectedCountyId;
                $('#btnSearchLinks').attr('href', baseUrl + '/state-county/search-links' + params).removeClass('disabled');
                $('#btnDisclaimers').attr('href', baseUrl + '/state-county/disclaimers'   + params).removeClass('disabled');
                $('#btnRequirements').attr('href', baseUrl + '/state-county/requirements' + params).removeClass('disabled');
                $('#btnCE').attr('href', baseUrl + '/state-county/ce'                     + params).removeClass('disabled');
            }

            function disableButtons() {
                $('#btnSearchLinks, #btnDisclaimers, #btnRequirements, #btnCE')
                    .attr('href', '#')
                    .addClass('disabled');
            }

            function updateInfoBar() {
                if (selectedStateId && selectedCountyId) {
                    $('#selectedStateCountyText').text(selectedStateName + ' › ' + selectedCountyName);
                    $('#selectionInfo').show();
                    $('#selectionWarning').hide();
                } else {
                    $('#selectionInfo').hide();
                    $('#selectionWarning').show();
                }
            }

            // Initialize
            disableButtons();
            updateInfoBar();
        });
    </script>
</body>
</html>
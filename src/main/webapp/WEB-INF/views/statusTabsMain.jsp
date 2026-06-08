<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
	<link rel="icon" href="${pageContext.request.contextPath}/resources/images/logo.png" type="image/icon type">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/gnstyles.css">
</head>
<body>

<a href="/order-management/orders/orderManagement">Back</a>

<div class="container-fluid mt-2 mb-5">
       	
	<ul class="nav nav-tabs" id="statusTabs" role="tablist">
	    <c:forEach var="tab" items="${tabs}" varStatus="loop">
	        <li class="nav-item" role="presentation">
	            <button class="nav-link ${loop.first ? 'active' : ''}" 
	                    id="${tab.id}-tab" 
	                    data-bs-toggle="tab" 
	                    data-bs-target="#${tab.id}" 
	                    type="button" 
	                    role="tab"
	                    aria-controls="${tab.id}" 
	                    aria-selected="${loop.first}">
	                ${tab.title}
	            </button>
	        </li>
	    </c:forEach>
	</ul>
	
	<div class="tab-content mt-3" id="statusTabContent">
	    <c:forEach var="tab" items="${tabs}"  varStatus="loop">
	    	<c:set var="id" value="${tab.id}" scope="request" />
	    	<c:set var="status" value="${tab.status}" scope="request" />
	    	<c:set var="title" value="${tab.title}" scope="request" />
		    <c:set var="orders" value="${tab.orders}" scope="request" />
		    
	        <div class="tab-pane fade border border-dark p-2 ${loop.first ? 'active show' : ''}"
	             id="${tab.id}" 
	             role="tabpanel">
	           <%--  <jsp:include page="/WEB-INF/includes/orderTable.jsp">
	                 <jsp:param name="title" value="${tab.title}" />
	                <jsp:param name="orders" value="${tab.orders}" />
	                <jsp:param name="state" value="${state}" />
	                <jsp:param name="county" value="${county}" />
	            </jsp:include> --%>
	            
	            <%@ include file="/WEB-INF/includes/orderTable.jsp" %>
	        </div>
	    </c:forEach>
	</div>

</div>
</body>

<%@ include file="/WEB-INF/includes/footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>

	$(document).ready(function () {
	    
		// Activate the tab that was last selected (from sessionStorage)
	    var activeTab = sessionStorage.getItem("activeTab");
	    if (!activeTab) {
	        activeTab = "open";
	        sessionStorage.setItem("activeTab", activeTab);
	    }
        var tabButton = document.querySelector(`[data-bs-target="#${activeTab}"]`);
        if (tabButton) {
            const tab = new bootstrap.Tab(tabButton);
            tab.show();
        }
	    // When user clicks a tab, store it in sessionStorage
	    var tabButtons = document.querySelectorAll('[data-bs-toggle="tab"]');
	    tabButtons.forEach(button => {
	        button.addEventListener('shown.bs.tab', function (event) {
	            const selectedId = event.target.getAttribute('data-bs-target').substring(1);
	            sessionStorage.setItem("activeTab", selectedId);
	            
	        });
	    });
	    
	    /* $('.state-select').each(function() {
	        $(this).change(function() {
	            var selectedState = $(this).val();
	            var counties = ${stateCountyMap};
	            var $countySelect = $(this).closest('form').find('.county-select'); // get corresponding county select

	            $countySelect.empty();
	            if (selectedState in counties) {
	                var countyList = counties[selectedState];
	                $.each(countyList, function(index, county) {
	                    $countySelect.append('<option value="' + county + '">' + county + '</option>');
	                });
	            }
	            $countySelect.append('<option value="">Select</option>');
	        });
	    }); */
	    
	    /* $('.state-select').change(function() {
	        alert(1);
	 	   selectedStateId   = $(this).val();
	        selectedStateName = $(this).find('option:selected').data('name') || '';
	        selectedCountyId  = null;
	        selectedCountyName = '';
	        var baseUrl = '${pageContext.request.contextPath}';
	        var countyCd= '${county}';

	        // Reset county
	        $('.county-select')
	            .html('<option value="">Select</option>')
	            .prop('disabled', true);

	        if (selectedStateId) { alert(1);
	            // Load counties via AJAX
	            $.ajax({
	                url: baseUrl + '/state-county/counties/' + selectedStateId,
	                type: 'GET',
	                success: function (counties) {
	                    $('#county').prop('disabled', false);
	                    $.each(counties, function (i, c) {
	                        $('#county').append(
	                            $('<option></option>').val(c.id).text(c.name)
	                        );
	                    });
	                },
	                error: function () {
	                    alert('Failed to load counties. Please try again.');
	                }
	            });
	        }
	     }); */
	     
	     $('.state-select').change(function() {
			var $stateSelect = $(this);
			var selectedStateId = $stateSelect.val();
			var $form = $stateSelect.closest('form');
			var $countySelect = $form.find('.county-select');
			var baseUrl = '${pageContext.request.contextPath}';

			// Reset only the county select within the same form/tab
			$countySelect.html('<option value="">Select</option>').prop('disabled', true);

			if (selectedStateId) {
			// Load counties via AJAX scoped to this form
				$.ajax({
						url: baseUrl + '/state-county/counties/' + selectedStateId,
						type: 'GET',
						success: function (counties) {
							$countySelect.prop('disabled', false);
							$.each(counties, function (i, c) {
								$countySelect.append($('<option></option>').val(c.id).text(c.name));
							});
						},
						error: function () {
							// Log or show a non-blocking message
							console.error('Failed to load counties for state ' + selectedStateId);
						}
					});
				}
			});
	    
	});  
	
	
</script>

</html>

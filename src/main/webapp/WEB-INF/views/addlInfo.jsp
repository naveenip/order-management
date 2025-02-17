<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>
<style type="text/css">
	.table-bordered th, .table-bordered td, .table-bordered tr {
            border: 3px solid black; /* Change the thickness and color as needed */
        }
</style>

</head>
<body>
	<%@ include file="/WEB-INF/includes/header.jsp" %>
	
	<div class="container mt-2">
		<a href="${pageContext.request.contextPath}/orders/dashboard">Home</a>
		<br></br>
		
		<div class="d-flex justify-content-middle bg-secondary bg-opacity-25">
			<h3>Common Links</h3>
		</div>
		
		   <table class="table table-striped table-bordered mt-2">
	        <thead>
	            <tr>
	                <th>Sl.No</th>
	                <th>Name/URL Link</th>
	                <th></th>
	            </tr>
	        </thead>
	        <tbody>
	            <tr>
	                <td>1</td>
	                <td>FULL SEARCH STATE STATUES</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>2</td>
	                <td>iDocMarket.com(CO,KS,MI,MN)</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>3</td>
	                <td>FANPS-VTS</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>4</td>
	                <td>DEVELOPER PROJECT COMPLETD SUBDIVISIONS</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>5</td>
	                <td>RESTRICTED NAMES</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>6</td>
	                <td>PATRIOT</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>7</td>
	                <td>Bankruptcy/Pacer</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>8</td>
	                <td>Netronline</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>9</td>
	                <td>SiteXPro</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>10</td>
	                <td>DocEdge/Datatree</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>11</td>
	                <td>Property Insight</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>12</td>
	                <td>Death Information(Family Search)</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>13</td>
	                <td>Death Information(Obituary Search)</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>14</td>
	                <td>Death Information(Obituary Search) Legacy</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>15</td>
	                <td>Death Information(Family Search)</td>
	                <td></td>
	            </tr>
	            <tr>
	                <td>16</td>
	                <td>NJ State Capital Judgment Search</td>
	                <td></td>
	            </tr>
	        </tbody>
	    </table>
	</div>
</body>
</html>
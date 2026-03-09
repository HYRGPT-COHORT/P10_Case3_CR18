<%-- <%@ page import="java.util.List"%>
<%@ page import="com.deloitte.model.Flight"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>View Flights</title>
</head>

<body>

	<h2>All Flights</h2>

	<a href="add">Add Flight</a>

	<br>
	<br>

	<table border="1">

		<tr>
			<th>ID</th>
			<th>Flight Number</th>
			<th>Source</th>
			<th>Destination</th>
			<th>Departure</th>
			<th>Arrival</th>
			<th>Capacity</th>
			<th>Price</th>
			<th>Action</th>
		</tr>

		<c:forEach var="f" items="${flights}">

			<tr>
				<td>${f.flightId}</td>
				<td>${f.flightNumber}</td>
				<td>${f.source}</td>
				<td>${f.destination}</td>
				<td>${f.departureTime}</td>
				<td>${f.arrivalTime}</td>
				<td>${f.capacity}</td>
				<td>${f.pricePerSeat}</td>

				<td><a href="edit/id/${f.flightId}">EditByFlightId</a> | <a
					href="edit/number/${f.flightNumber}">EditByFlightNumber</a> | <a
					href="delete/${f.flightId}">Delete</a></td>

			</tr>

		</c:forEach>

	</table>

</body>
</html> --%>
<%@ page import="java.util.List"%>
<%@ page import="com.deloitte.model.Flight"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!doctype html>
<html>
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>View Flights</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
.app-bg {
	min-height: 100vh;
	background: radial-gradient(900px 520px at 15% 10%, rgba(13, 110, 253, .20),
		transparent 60%),
		radial-gradient(700px 420px at 85% 20%, rgba(13, 110, 253, .12),
		transparent 55%),
		linear-gradient(180deg, #eef5ff 0%, #f6f8fc 55%, #ffffff 100%);
}

.app-shell {
	max-width: 1180px;
}

.app-topbar {
	background: rgba(255, 255, 255, .88);
	border: 1px solid rgba(16, 24, 40, .08);
	border-radius: 18px;
	backdrop-filter: blur(8px);
	box-shadow: 0 12px 26px rgba(2, 6, 23, .08);
}

.app-mark {
	width: 44px;
	height: 44px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	border-radius: 14px;
	background: rgba(13, 110, 253, .10);
	border: 1px solid rgba(13, 110, 253, .18);
	font-weight: 800;
	color: #0d6efd;
	user-select: none;
}

.app-card {
	background: rgba(255, 255, 255, .88);
	border: 1px solid rgba(16, 24, 40, .08);
	border-radius: 18px;
	backdrop-filter: blur(8px);
	box-shadow: 0 18px 40px rgba(2, 6, 23, .10);
}

table[border] {
	border: 0 !important;
}

.table {
	margin-bottom: 0;
}

.table thead th {
	background: rgba(13, 110, 253, .06);
	border-bottom: 1px solid rgba(16, 24, 40, .10) !important;
	color: rgba(15, 23, 42, .82);
	font-weight: 700;
	white-space: nowrap;
}

.table td {
	color: rgba(15, 23, 42, .86);
	vertical-align: middle;
}

.table td, .table th {
	border-color: rgba(16, 24, 40, .08) !important;
}

.btn-soft {
	background: rgba(13, 110, 253, .10);
	border: 1px solid rgba(13, 110, 253, .18);
	color: #0d6efd;
}

.btn-soft:hover {
	background: rgba(13, 110, 253, .14);
	border-color: rgba(13, 110, 253, .24);
	color: #0b5ed7;
}

.action-links a {
	text-decoration: none;
}

.action-links a:hover {
	text-decoration: underline;
}

.pill {
	display: inline-flex;
	align-items: center;
	gap: .45rem;
	padding: .25rem .55rem;
	border-radius: 999px;
	border: 1px solid rgba(16, 24, 40, .10);
	background: rgba(255, 255, 255, .75);
	color: rgba(15, 23, 42, .72);
	font-size: .875rem;
	white-space: nowrap;
}
</style>
</head>

<body class="app-bg">
	<div class="container app-shell py-4 py-md-5">

		<!-- Top bar -->
		<div
			class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
			<div class="d-flex align-items-center gap-3">
				<div class="app-mark">FB</div>
				<div>
					<div class="fw-bold fs-5">Flight Booking</div>
					<div class="text-secondary small">Admin • Manage flights</div>
				</div>
			</div>

			<div class="d-flex align-items-center gap-2">
				<a href="add" class="btn btn-primary">Add Flight</a> <a
					href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-soft">Back
					</a>
			</div>
		</div>

		<!-- Main card -->
		<div class="app-card p-3 p-md-4 p-lg-5">
			<div
				class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-3">
				<h2 class="fw-bold mb-0">All Flights</h2>
				<span class="pill"> Total: <strong> <c:choose>
							<c:when test="${empty flights}">0</c:when>
							<c:otherwise>${flights.size()}</c:otherwise>
						</c:choose>
				</strong>
				</span>
			</div>

			<div class="table-responsive">
				<table border="1" class="table table-hover align-middle">
					<thead>
						<tr>
							<th>ID</th>
							<th>Flight Number</th>
							<th>Source</th>
							<th>Destination</th>
							<th>Departure</th>
							<th>Arrival</th>
							<th>Capacity</th>
							<th>Price</th>
							<th>Action</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="f" items="${flights}">
							<tr>
								<td>${f.flightId}</td>
								<td class="fw-semibold">${f.flightNumber}</td>
								<td>${f.source}</td>
								<td>${f.destination}</td>
								<td>${f.departureTime}</td>
								<td>${f.arrivalTime}</td>
								<td>${f.capacity}</td>
								<td>${f.pricePerSeat}</td>
								<td class="action-links"><a
									class="btn btn-soft btn-sm me-1" href="edit/id/${f.flightId}">Edit
										by ID</a> <a class="btn btn-soft btn-sm me-1"
									href="edit/number/${f.flightNumber}">Edit by Number</a> <a
									class="btn btn-outline-danger btn-sm"
									href="delete/${f.flightId}">Delete</a></td>
							</tr>
						</c:forEach>

						<c:if test="${empty flights}">
							<tr>
								<td colspan="9" class="text-center text-secondary py-4">No
									flights found. Click <a href="add">Add Flight</a> to create
									one.
								</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

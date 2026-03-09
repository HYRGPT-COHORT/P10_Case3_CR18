<%-- <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<html>
<head>
<title>Add Flight</title>
</head>

<body>

	<h2>Add Flight</h2>

	<form:form action="${pageContext.request.contextPath}/flight/update"
		method="post" modelAttribute="flight">

		<!-- Hidden Id -->
		<form:hidden path="flightId" />

Flight Number:
<form:input path="flightNumber" />
		<br>
		<br>

Source:
<form:input path="source" />
		<br>
		<br>

Destination:
<form:input path="destination" />
		<br>
		<br>

Departure Time:
<form:input path="departureTime" />
		<br>
		<br>

Arrival Time:
<form:input path="arrivalTime" />
		<br>
		<br>

Capacity:
<form:input path="capacity" />
		<br>
		<br>

Price Per Seat:
<form:input path="pricePerSeat" />
		<br>
		<br>

		<input type="submit" value="Add Flight" />

	</form:form>

</body>
</html> --%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Add Flight</title>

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
	max-width: 980px;
}

.app-card {
	background: rgba(255, 255, 255, .88);
	border: 1px solid rgba(16, 24, 40, .08);
	border-radius: 18px;
	backdrop-filter: blur(8px);
	box-shadow: 0 18px 40px rgba(2, 6, 23, .10);
}

.app-title {
	letter-spacing: -.2px;
}

.app-sub {
	color: rgba(15, 23, 42, .62);
}

.field-label {
	font-weight: 600;
	color: rgba(15, 23, 42, .85);
	margin-bottom: .35rem;
}

.form-control {
	border-radius: 12px;
	border-color: rgba(15, 23, 42, .14);
	padding: .70rem .85rem;
}

.form-control:focus {
	border-color: rgba(13, 110, 253, .55);
	box-shadow: 0 0 0 .25rem rgba(13, 110, 253, .15);
}

.btn-primary {
	border-radius: 12px;
	padding: .70rem 1.25rem;
	box-shadow: 0 12px 22px rgba(13, 110, 253, .18);
}
/* Keeps old <br> spacing from creating huge gaps if any remain */
br {
	display: none;
}
</style>
</head>

<body class="app-bg">
	<div class="container app-shell py-4 py-md-5">
		<div class="row justify-content-center">
			<div class="col-12 col-lg-9 col-xl-8">

				<div class="app-card p-3 p-md-4 p-lg-5">
					<h2 class="app-title fw-bold mb-1">Add Flight</h2>
					<div class="app-sub mb-4">All fields required</div>

					<form:form
						action="${pageContext.request.contextPath}/flight/save"
						method="post" modelAttribute="flight" cssClass="row g-3">

						<!-- Hidden Id -->
						<form:hidden path="flightId" />

						<div class="col-12 col-md-6">
							<div class="field-label">Flight Number:</div>
							<form:input path="flightNumber" cssClass="form-control" />
						</div>

						<div class="col-12 col-md-6">
							<div class="field-label">Source:</div>
							<form:input path="source" cssClass="form-control" />
						</div>

						<div class="col-12 col-md-6">
							<div class="field-label">Destination:</div>
							<form:input path="destination" cssClass="form-control" />
						</div>

						<div class="col-12 col-md-6">
							<div class="field-label">Departure Time:</div>
							<form:input path="departureTime" cssClass="form-control" />
						</div>

						<div class="col-12 col-md-6">
							<div class="field-label">Arrival Time:</div>
							<form:input path="arrivalTime" cssClass="form-control" />
						</div>

						<div class="col-12 col-md-6">
							<div class="field-label">Capacity:</div>
							<form:input path="capacity" cssClass="form-control" />
						</div>

						<div class="col-12 col-md-6">
							<div class="field-label">Price Per Seat:</div>
							<form:input path="pricePerSeat" cssClass="form-control" />
						</div>

						<div class="col-12 pt-2">
							<input type="submit" value="Add Flight"
								class="btn btn-primary btn-lg px-4" />
						</div>

					</form:form>
				</div>

			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

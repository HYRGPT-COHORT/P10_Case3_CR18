<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<div>
		<form action="" method="post">

			<input type="hidden" name="flightId" value="${flightId}" />

			<div class="mb-3">
				<label class="form-label">Journey Date</label> <input type="date"
					name="journeyDate" required value="${travelDate}">
			</div>

			<div class="mb-3">
				<label class="form-label">Seats</label> <input type="number"
					name="seats" min="1" required>
			</div>

			<button>Confirm Booking</button>

		</form>
	</div>
</body>
</html> --%>

<!-- After Adding the Bootstrap & CSS -->

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Confirm Booking</title>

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

.btn-soft {
	background: rgba(13, 110, 253, .10);
	border: 1px solid rgba(13, 110, 253, .18);
	color: #0d6efd;
	border-radius: 12px;
	padding: .65rem 1.0rem;
}

.btn-soft:hover {
	background: rgba(13, 110, 253, .14);
	border-color: rgba(13, 110, 253, .24);
	color: #0b5ed7;
}
</style>
</head>

<body class="app-bg">
	<div class="container app-shell py-4 py-md-5">

		<!-- Top bar (same style as other pages) -->
		<div
			class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
			<div class="d-flex align-items-center gap-3">
				<div class="app-mark">FB</div>
				<div class="fw-bold fs-5">Flight Booking</div>
			</div>

			<a class="btn btn-soft" href="${pageContext.request.contextPath}/user/dashBoard">Back
				</a>
		</div>

		<!-- Booking card -->
		<div class="app-card p-3 p-md-4 p-lg-5">
			<div
				class="d-flex align-items-baseline justify-content-between flex-wrap gap-2 mb-3">
				<h2 class="fw-bold mb-0">Continue Booking</h2>
				<div class="text-secondary small">
					Flight ID: <span class="fw-semibold text-dark">${flightId}</span>
				</div>
			</div>

			<p class="text-secondary mb-4">Review your journey date and seat
				count, then confirm.</p>

			<form action="${pageContext.request.contextPath}/booking/bookFlight/${flightId}/${travelDate}" method="post" class="row g-3">
				<input type="hidden" name="flightId" value="${flightId}" />

				<div class="col-12 col-md-6">
					<label class="form-label fw-semibold">Journey Date</label> <input
						class="form-control" type="date" name="journeyDate" required
						value="${travelDate}">
					<div class="form-text">We’ll use this date for the booking.</div>
				</div>

				<div class="col-12 col-md-6">
					<label class="form-label fw-semibold">Seats</label> <input
						class="form-control" type="number" name="seats" min="1" required
						placeholder="e.g., 2">
					<div class="form-text">Minimum 1 seat.</div>
				</div>

				<div class="col-12 pt-2">
					<button type="submit" class="btn btn-primary btn-lg">Add
						Passenger</button>
					<a class="btn btn-soft ms-2" href="javascript:history.back()">Go
						Back</a>
				</div>
			</form>
		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

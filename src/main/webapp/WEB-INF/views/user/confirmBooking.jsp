<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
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
	max-width: 1160px;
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
	background: rgba(255, 255, 255, .90);
	border: 1px solid rgba(16, 24, 40, .08);
	border-radius: 18px;
	backdrop-filter: blur(8px);
	box-shadow: 0 18px 40px rgba(2, 6, 23, .10);
}

.pill {
	display: inline-flex;
	align-items: center;
	gap: .5rem;
	padding: .35rem .75rem;
	border-radius: 999px;
	background: rgba(13, 110, 253, .10);
	border: 1px solid rgba(13, 110, 253, .18);
	color: #0d6efd;
	font-weight: 600;
	font-size: .9rem;
	white-space: nowrap;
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


		<div
			class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
			<div class="d-flex align-items-center gap-3">
				<div class="app-mark">FB</div>
				<div class="fw-bold fs-5">Flight Booking</div>
			</div>

			<div class="d-flex gap-2">
				<a class="btn btn-outline-primary"
					href="${pageContext.request.contextPath}/login">Login</a> <a
					class="btn btn-primary"
					href="${pageContext.request.contextPath}/signup">Sign Up</a>
			</div>
		</div>

		<!-- Content -->
		<div class="row g-4">
			<div class="col-12">
				<div class="app-card p-3 p-md-4 p-lg-5">

					<div
						class="d-flex align-items-start justify-content-between flex-wrap gap-3">
						<div>
							<h1 class="fw-bold mb-2">Booking confirmed</h1>
							<p class="text-secondary mb-0">
								<c:choose>
									<c:when test="${not empty message}">${message}</c:when>
									<c:otherwise>Booking successful!</c:otherwise>
								</c:choose>
							</p>
						</div>

						<div class="d-flex flex-wrap gap-2">
							<c:if test="${not empty bookingId}">
								<span class="pill">Booking ID: <span
									class="text-dark fw-bold">${bookingId}</span></span>
							</c:if>
							<c:if test="${not empty seats}">
								<span class="pill">Seats: <span class="text-dark fw-bold">${seats}</span></span>
							</c:if>
						</div>
					</div>

					<hr class="my-4" style="border-color: rgba(16, 24, 40, .10);" />

					<div class="row g-3">
						<div class="col-12 col-md-8">
							<div class="p-3 rounded-4"
								style="background: rgba(13, 110, 253, .06); border: 1px solid rgba(13, 110, 253, .14);">
								<div class="fw-semibold mb-1">Next steps</div>
								<div class="text-secondary">You can view your ticket
									details using your Booking ID.</div>
							</div>
						</div>
						<div class="col-12 col-md-4">
							<div class="d-grid gap-2">
								<a class="btn btn-primary btn-lg"
									href="${pageContext.request.contextPath}/booking/ticket/${bookingId}">
									View Tickets </a> <a class="btn btn-soft btn-lg"
									href="${pageContext.request.contextPath}/booking/searchFlight">
									Book Another Flight </a> <a
									class="btn btn-outline-secondary btn-lg"
									href="${pageContext.request.contextPath}/"> Go to Home </a>
							</div>
						</div>
					</div>

				</div>
			</div>
		</div>

		<div class="text-center text-secondary small mt-4">Tip: Save
			your Booking ID for future reference.</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

</div>

</div>
</div>
</div>

<div class="text-center text-secondary small mt-4">Tip: Save your
	Booking ID for future reference.</div>

</div>

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

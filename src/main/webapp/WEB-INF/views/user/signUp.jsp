<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<div>${SignUpMsg}</div>
	<form action="${pageContext.request.contextPath}/user/signUp"
		method="post" modelAttribute="user" novalidate="novalidate">
		<div>
			<label for="email">Email</label> <input id="email" name="email"
				type="email" autocomplete="email" required />
			<!-- <label>Email</label>
			<form:input type="email" path="customerEmail"/>
			<div>
				<form:errors path="customerEmail" cssClass="error"/>
			</div> -->
		</div>

		<div>
			<label for="password">Password</label> <input id="password"
				name="password" type="password" autocomplete="new-password" required />
			<!-- <label>Password</label>
			<form:input type="password" path="customerPassword"/>
			<div>
				<form:errors path="customerPassword" cssClass="error"/>
			</div> -->
		</div>

		<div class="actions">
			<input type="submit" value="Submit" />
		</div>
	</form>
</body>
</html> --%>

<!-- After Adding the Bootstrap & CSS -->

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!doctype html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Sign Up</title>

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
	max-width: 1100px;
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

.btn-soft {
	background: rgba(13, 110, 253, .10);
	border: 1px solid rgba(13, 110, 253, .18);
	color: #0d6efd;
	border-radius: 12px;
	padding: .55rem .95rem;
}

.btn-soft:hover {
	background: rgba(13, 110, 253, .14);
}


.flash:empty {
	display: none;
}
.error{
    	color:red;
    }
</style>
</head>

<body class="app-bg">
	<div class="container app-shell py-4 py-md-5">

		<!-- Header -->
		<div
			class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
			<div class="d-flex align-items-center gap-3">
				<div class="app-mark">FB</div>
				<div class="fw-bold fs-5">Flight Booking</div>
			</div>

			<div class="d-flex align-items-center gap-2">
				<a class="btn btn-outline-secondary btn-sm"
					href="${pageContext.request.contextPath}/user/login">Login</a> <a
					class="btn btn-primary btn-sm"
					href="${pageContext.request.contextPath}/user/signUp">Sign Up</a>
			</div>
		</div>

		<!-- Sign up card -->
		<div class="row justify-content-center">
			<div class="col-12 col-md-7 col-lg-5">
				<div class="app-card p-3 p-md-4 p-lg-5">
					<h2 class="fw-bold mb-1">Create account</h2>
					<p class="text-secondary mb-4">Use your email and a password.</p>

					<div class="alert alert-info py-2 flash">${SignUpMsg}</div>

					<form:form action="${pageContext.request.contextPath}/user/signUp"
						method="post" modelAttribute="user" novalidate="novalidate"
						class="d-grid gap-3">

						<div>
							<label for="email" class="form-label fw-semibold">Email</label>
							<form:input id="email" type="email" path="email"
								class="form-control" autocomplete="email" required="required" />
							<div>
								<form:errors path="email" cssClass="error" />
							</div>
						</div>

						<div>
							<label for="password" class="form-label fw-semibold">Password</label>
							<form:input id="password" type="password" path="password"
								class="form-control" autocomplete="new-password"
								required="required" />
							<div>
								<form:errors path="password" cssClass="error" />
							</div>
						</div>

						<button type="submit" class="btn btn-primary btn-lg">Submit</button>

						<div class="text-center text-secondary small">
							Already have an account? <a
								href="${pageContext.request.contextPath}/user/login">Login</a>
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

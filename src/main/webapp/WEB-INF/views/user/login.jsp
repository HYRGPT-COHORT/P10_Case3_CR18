<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<div>${LoginMsg}</div>
	<form class="form-card"
		action="${pageContext.request.contextPath}/user/login" method="post">

		<div class="form-row">
			<label for="email">Email</label> <input id="email" name="email"
				type="email" autocomplete="email" required />
		</div>

		<div class="form-row">
			<label for="password">Password</label> <input id="password"
				name="password" type="password" autocomplete="new-password" required />
		</div>
		<div class="actions">
			<input type="submit" value="Submit" />
		</div>

	</form>
</body>
</html> --%>

<!-- After Adding the Bootstrap & CSS -->

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Login</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    .app-bg{
      min-height: 100vh;
      background:
        radial-gradient(900px 520px at 15% 10%, rgba(13,110,253,.20), transparent 60%),
        radial-gradient(700px 420px at 85% 20%, rgba(13,110,253,.12), transparent 55%),
        linear-gradient(180deg, #eef5ff 0%, #f6f8fc 55%, #ffffff 100%);
    }
    .app-shell{ max-width: 1100px; }
    .app-topbar{
      background: rgba(255,255,255,.88);
      border: 1px solid rgba(16,24,40,.08);
      border-radius: 18px;
      backdrop-filter: blur(8px);
      box-shadow: 0 12px 26px rgba(2, 6, 23, .08);
    }
    .app-mark{
      width: 44px; height: 44px;
      display: inline-flex; align-items: center; justify-content: center;
      border-radius: 14px;
      background: rgba(13,110,253,.10);
      border: 1px solid rgba(13,110,253,.18);
      font-weight: 800;
      color: #0d6efd;
      user-select: none;
    }
    .app-card{
      background: rgba(255,255,255,.88);
      border: 1px solid rgba(16,24,40,.08);
      border-radius: 18px;
      backdrop-filter: blur(8px);
      box-shadow: 0 18px 40px rgba(2, 6, 23, .10);
    }
    .form-control{
      border-radius: 12px;
      border-color: rgba(15, 23, 42, .14);
      padding: .70rem .85rem;
    }
    .form-control:focus{
      border-color: rgba(13,110,253,.55);
      box-shadow: 0 0 0 .25rem rgba(13,110,253,.15);
    }
    .btn-soft{
      background: rgba(13,110,253,.10);
      border: 1px solid rgba(13,110,253,.18);
      color: #0d6efd;
      border-radius: 12px;
      padding: .55rem .95rem;
    }
    .btn-soft:hover{ background: rgba(13,110,253,.14); }
  </style>
</head>

<body class="app-bg">
  <div class="container app-shell py-4 py-md-5">

    <!-- Header like your screenshot -->
    <div class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
      <div class="d-flex align-items-center gap-3">
        <div class="app-mark">FB</div>
        <div class="fw-bold fs-5">Flight Booking</div>
      </div>

      <div class="d-flex align-items-center gap-2">
      	<a class="btn btn-primary btn-sm"" href="${pageContext.request.contextPath}/">Home</a>
        <a class="btn btn-outline-secondary btn-sm" href="${pageContext.request.contextPath}/user/login">Login</a>
        <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/user/signUp">Sign Up</a>
      </div>
    </div>

    <!-- Login card -->
    <div class="row justify-content-center">
      <div class="col-12 col-md-7 col-lg-5">
        <div class="app-card p-3 p-md-4 p-lg-5">

          <h2 class="fw-bold mb-1">Login</h2>
          <p class="text-secondary mb-4">Enter your email and password.</p>

          <c:if test="${not empty LoginMsg}">
            <div class="alert alert-info py-2">${LoginMsg}</div>
          </c:if>

          <form action="${pageContext.request.contextPath}/user/login" method="post" class="d-grid gap-3">
            <div>
              <label for="email" class="form-label fw-semibold">Email</label>
              <input id="email" name="email" type="email" class="form-control" autocomplete="email" required />
            </div>

            <div>
              <label for="password" class="form-label fw-semibold">Password</label>
              <input id="password" name="password" type="password" class="form-control" autocomplete="current-password" required />
            </div>

            <button type="submit" class="btn btn-primary btn-lg">Submit</button>

            <div class="text-center text-secondary small">
              New user?
              <a href="${pageContext.request.contextPath}/user/signUp">Create an account</a>
            </div>
          </form>

        </div>
      </div>
    </div>

  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

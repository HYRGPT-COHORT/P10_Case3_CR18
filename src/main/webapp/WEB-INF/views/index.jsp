<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%-- <html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2> Search Flights </h2>
	
	<a href="">Login</a> | 
	<a href ="">SignUp</a>
	<br><hr>
	<form action="${pageContext.request.contextPath}/searchFlights">
		<label>Source : </label>
		<input type ="text" name ="source">
		<label>Destination :</label>
		<input type ="text" name="destination">
		<label>Date : </label>
		input type ="date" name="date">
		<button type="submit">Search Flights</button>
	</form>
</body>
</html> --%>

<!-- After Adding the Bootstrap & CSS -->


<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Search Flights</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

  <style>
    .home-page{
      background:
        radial-gradient(900px 520px at 15% 10%, rgba(13,110,253,.12), transparent 60%),
        radial-gradient(700px 420px at 85% 20%, rgba(13,110,253,.08), transparent 55%),
        linear-gradient(180deg, #ffffff, #f6f8fc);
      min-height: 100vh;
    }
    .home-shell{ max-width: 980px; }

    .brand-badge{
      width: 44px; height: 44px; border-radius: 14px;
      background: rgba(13,110,253,.12);
      display: inline-flex; align-items: center; justify-content: center;
      border: 1px solid rgba(13,110,253,.18);
    }

    .hero-quote{
      border-left: 3px solid rgba(13,110,253,.35);
      padding-left: .9rem;
    }

    .glass-card{
      background: rgba(255,255,255,.88);
      border: 1px solid rgba(16,24,40,.08);
      backdrop-filter: blur(6px);
    }

    /* Subtle plane animation (scoped + accessible) */
    .plane-track{ position: relative; overflow: hidden; }
    .plane{
      position: absolute;
      top: 14px;
      left: -80px;
      opacity: .50;
      color: rgba(13,110,253,.45);
      font-weight: 700;
      letter-spacing: .2px;
      animation: fly 10s linear infinite;
      user-select: none;
      pointer-events: none;
      white-space: nowrap;
    }
    @keyframes fly{
      0%   { transform: translateX(0); }
      100% { transform: translateX(calc(100% + 160px)); }
    }
    @media (prefers-reduced-motion: reduce){
      .plane{ animation: none; display: none; }
    }
  </style>
</head>

<body class="home-page">
  <div class="container py-3 py-md-4">
    <div class="mx-auto home-shell">

      <!-- Top navbar -->
      <nav class="navbar navbar-expand-lg bg-white rounded-4 shadow-sm px-3 py-2 mb-4">
        <div class="container-fluid px-0">
          <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/">
            <span class="brand-badge"><span class="fw-bold text-primary">FB</span></span>
            <span class="fw-semibold">Flight Booking</span>
          </a>

          <div class="ms-auto d-flex gap-2">
            <a class="btn btn-outline-secondary btn-sm" href="${pageContext.request.contextPath}/user/login">Login</a>
            <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/user/signUp">Sign Up</a>
          </div>
        </div>
      </nav>

      <!-- Hero -->
      <header class="mb-4">
        <div class="row align-items-center g-3">
          <div class="col-12 col-lg-7">
            <h1 class="display-6 fw-semibold mb-2">Search flights</h1>
            <p class="text-secondary mb-3">
              Enter your route and travel date. We’ll use the same date later during booking.
            </p>

            <div class="hero-quote text-secondary small mb-0">
              “Good journeys begin with a clear plan.”
            </div>
          </div>

          <div class="col-12 col-lg-5">
            <div class="d-flex flex-wrap gap-2 justify-content-lg-end">
              <span class="badge text-bg-light border py-2 px-3">Instant results</span>
              <span class="badge text-bg-light border py-2 px-3">Secure booking</span>
              <span class="badge text-bg-light border py-2 px-3">Mobile friendly</span>
            </div>
          </div>
        </div>
      </header>

      <!-- Search card -->
      <section class="card shadow-sm border-0 plane-track glass-card rounded-4">
        <div class="plane">✈</div>

        <div class="card-body p-3 p-md-4">
          <div class="d-flex flex-column flex-md-row align-items-md-center justify-content-between gap-2 mb-3">
            <div>
              <h2 class="h5 mb-1">Find flights</h2>
              <div class="text-secondary small">Source → Destination → Date</div>
            </div>
            <div class="text-secondary small">
              All fields required
            </div>
          </div>

          <form action="${pageContext.request.contextPath}/searchFlights" method="get" class="row g-3">
            <div class="col-12 col-md-4">
              <label class="form-label fw-semibold" for="source">Source</label>
              <input class="form-control" id="source" name="source" type="text"
                     required autocomplete="off" placeholder="e.g., Boston">
            </div>

            <div class="col-12 col-md-4">
              <label class="form-label fw-semibold" for="destination">Destination</label>
              <input class="form-control" id="destination" name="destination" type="text"
                     required autocomplete="off" placeholder="e.g., Chicago">
            </div>

            <div class="col-12 col-md-4">
              <label class="form-label fw-semibold" for="date">Date</label>
              <input class="form-control" id="date" name="date" type="date" required>
              <div class="form-text">We’ll carry this into booking.</div>
            </div>

            <div class="col-12 pt-1">
              <div class="d-grid d-md-flex justify-content-md-end gap-2">
                <button class="btn btn-primary px-4" type="submit">Search flights</button>
              </div>
            </div>
          </form>

          <hr class="my-4">

          <div class="row g-3 text-secondary small">
            <div class="col-12 col-md-4">
              <div class="fw-semibold text-dark mb-1">Professional design</div>
              Clean colors that won’t distract.
            </div>
            <div class="col-12 col-md-4">
              <div class="fw-semibold text-dark mb-1">Responsive layout</div>
              3 columns desktop, stacked mobile.
            </div>
            <div class="col-12 col-md-4">
              <div class="fw-semibold text-dark mb-1">Booking-ready</div>
              Date is passed via query params.
            </div>
          </div>
        </div>
      </section>

      <footer class="text-center text-secondary small mt-4">
        Tip: Try “Boston” → “Chicago” on a future date.
      </footer>

    </div>
  </div>
</body>
</html>
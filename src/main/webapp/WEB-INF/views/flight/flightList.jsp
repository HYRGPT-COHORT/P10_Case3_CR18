<%-- <%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Available Flights</title>

</head>

<body>

	<h2>Available Flights</h2>

	<table border="1">

		<tr>
			<th>Flight Number</th>
			<th>Source</th>
			<th>Destination</th>
			<th>Departure</th>
			<th>Arrival</th>
			<th>Capacity</th>
			<th>Price</th>
			<th>Book</th>
			</tr>

		<c:forEach var="flight" items="${flights}">
			<tr>
				<td>${flight.flightNumber}</td>
				<td>${flight.source}</td>
				<td>${flight.destination}</td>
				<td>${flight.departureTime}</td>
				<td>${flight.arrivalTime}</td>
				<td>${flight.capacity}</td>
				<td>${flight.pricePerSeat}</td>
				<td><a href="${pageContext.request.contextPath}/booking/bookFlight/${flight.flightId}/${param.date}">Book</a></td>
			</tr>
		</c:forEach>

	</table>
	<br>
	<br>

	<a href="${pageContext.request.contextPath}/">Back To Search</a>

	</body>
</html> --%>

<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!doctype html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Available Flights</title>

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

    .table{
      margin-bottom: 0;
    }
    table[border]{ border: 0 !important; }
    .table thead th{
      background: rgba(13,110,253,.06);
      border-bottom: 1px solid rgba(16,24,40,.10) !important;
      color: rgba(15, 23, 42, .82);
      font-weight: 700;
      white-space: nowrap;
    }
    .table td{
      color: rgba(15, 23, 42, .86);
      vertical-align: middle;
    }
    .table td, .table th{
      border-color: rgba(16,24,40,.08) !important;
    }
    .table-responsive{
      border-radius: 14px;
    }

    .btn-soft{
      background: rgba(13,110,253,.10);
      border: 1px solid rgba(13,110,253,.18);
      color: #0d6efd;
    }
    .btn-soft:hover{
      background: rgba(13,110,253,.14);
      border-color: rgba(13,110,253,.24);
      color: #0b5ed7;
    }

    a{ text-decoration: none; }
    a:hover{ text-decoration: underline; }
  </style>
</head>

<body class="app-bg">
  <div class="container app-shell py-4 py-md-5">

    <div class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
      <div class="d-flex align-items-center gap-3">
        <div class="app-mark">FB</div>
        <div class="fw-bold fs-5">Flight Booking</div>
      </div>

      <a class="btn btn-soft" href="${pageContext.request.contextPath}/">Back To Search</a>
    </div>

    <div class="app-card p-3 p-md-4 p-lg-5">
      <h2 class="fw-bold mb-3">Available Flights</h2>

      <div class="table-responsive">
        <table border="1" class="table table-hover align-middle">
          <thead>
            <tr>
              <th>Flight Number</th>
              <th>Source</th>
              <th>Destination</th>
              <th>Departure</th>
              <th>Arrival</th>
              <th>Capacity</th>
              <th>Price</th>
              <th>Book</th>
            </tr>
          </thead>

          <tbody>
            <c:forEach var="flight" items="${flights}">
              <tr>
                <td>${flight.flightNumber}</td>
                <td>${flight.source}</td>
                <td>${flight.destination}</td>
                <td>${flight.departureTime}</td>
                <td>${flight.arrivalTime}</td>
                <td>${flight.capacity}</td>
                <td>${flight.pricePerSeat}</td>
                <td>
                  <a class="btn btn-primary btn-sm"
                     href="${pageContext.request.contextPath}/booking/bookFlight/${flight.flightId}/${param.date}">
                    Book
                  </a>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>

      <div class="pt-3">
        <a href="${pageContext.request.contextPath}/">Back To Search</a>
      </div>
    </div>

  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%-- 
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="container mt-4">
	<div class="d-flex justify-content-between align-items-center mb-3">
		<h2>Ticket Details</h2>
		<a class="btn btn-outline-secondary"
			href="${pageContext.request.contextPath}/booking/myBooking">Back</a>
	</div>

	<c:if test="${empty tickets}">
		<div class="alert alert-warning">No passengers found for this
			booking.</div>
	</c:if>

	<c:if test="${not empty tickets}">
		<div class="card mb-3">
			<div class="card-body">
				<div>
					<b>Booking ID:</b> ${bookingId}
				</div>
				<div class="text-muted">Each row is one passenger (one ticket
					record).</div>
			</div>
		</div>

		<div class="table-responsive">
			<table class="table table-striped table-bordered align-middle">
				<thead class="table-dark">
					<tr>
						<th>PNR No (Row ID)</th>
						<th>Passenger</th>
						<th>Gender</th>
						<th>Age</th>
						<th>Journey Date</th>
						<th>Seat</th>
						<th>Status</th>
						<th style="width: 170px;">Action</th>
					</tr>
				</thead>

				<tbody>
					<c:forEach items="${tickets}" var="t">
						<tr>
							<td>${t.pnrNo}</td>
							<td>${t.passengerName}</td>
							<td>${t.gender}</td>
							<td>${t.age}</td>
							<td>${t.journeyDate}</td>
							<td>${t.seatNo}</td>
							<td><c:choose>
									<c:when test="${t.status eq 'CANCELLED'}">
										<span class="badge bg-danger">CANCELLED</span>
									</c:when>
									<c:otherwise>
										<span class="badge bg-success">CONFIRMED</span>
									</c:otherwise>
								</c:choose></td>
							<td><c:choose>
									<c:when test="${t.status eq 'CANCELLED'}">
										<button class="btn btn-secondary btn-sm" disabled>Cancelled</button>
									</c:when>
									<c:otherwise>
										<form
											action="${pageContext.request.contextPath}/booking/cancelPassenger"
											method="post"
											onsubmit="return confirm('Cancel this passenger ticket?');">
											<input type="hidden" name="pnrNo" value="${t.pnrNo}" /> <input
												type="hidden" name="bookingId" value="${bookingId}" />
											<button class="btn btn-danger btn-sm" type="submit">Cancel
												Passenger</button>
										</form>
									</c:otherwise>
								</c:choose></td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</c:if>
</div>
 --%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!doctype html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Ticket Details</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    .app-bg {
      min-height: 100vh;
      background: radial-gradient(900px 520px at 15% 10%, rgba(13, 110, 253, .20), transparent 60%),
                  radial-gradient(700px 420px at 85% 20%, rgba(13, 110, 253, .12), transparent 55%),
                  linear-gradient(180deg, #eef5ff 0%, #f6f8fc 55%, #ffffff 100%);
    }
    .app-shell { max-width: 1160px; }

    .app-topbar {
      background: rgba(255, 255, 255, .88);
      border: 1px solid rgba(16, 24, 40, .08);
      border-radius: 18px;
      backdrop-filter: blur(8px);
      box-shadow: 0 12px 26px rgba(2, 6, 23, .08);
    }
    .app-mark {
      width: 44px; height: 44px;
      display: inline-flex; align-items: center; justify-content: center;
      border-radius: 14px;
      background: rgba(13, 110, 253, .10);
      border: 1px solid rgba(13, 110, 253, .18);
      font-weight: 800; color: #0d6efd;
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

    .status-pill {
      display: inline-flex;
      align-items: center;
      gap: .5rem;
      padding: .35rem .70rem;
      border-radius: 999px;
      border: 1px solid rgba(16, 24, 40, .10);
      font-weight: 700;
      letter-spacing: .2px;
      white-space: nowrap;
    }
    .dot { width: 9px; height: 9px; border-radius: 999px; display: inline-block; }
    .ok { background: rgba(25, 135, 84, .12); color: #146c43; }
    .ok .dot { background: #198754; }
    .bad { background: rgba(220, 53, 69, .12); color: #b02a37; }
    .bad .dot { background: #dc3545; }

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

    .table-wrap {
      border: 1px solid rgba(16, 24, 40, .08);
      border-radius: 16px;
      overflow: hidden;
      background: rgba(255,255,255,.85);
    }
    .table thead th {
      background: rgba(13,110,253,.06);
      border-bottom: 1px solid rgba(16, 24, 40, .08);
      color: #0f172a;
      font-weight: 700;
      white-space: nowrap;
    }
    .table tbody td { vertical-align: middle; }
  </style>
</head>

<body class="app-bg">
  <div class="container app-shell py-4 py-md-5">

    <!-- Top bar -->
    <div class="app-topbar px-3 px-md-4 py-3 mb-4 d-flex align-items-center justify-content-between">
      <div class="d-flex align-items-center gap-3">
        <div class="app-mark">FB</div>
        <div>
          <div class="fw-bold fs-5">Flight Booking</div>
          <div class="text-secondary small">Ticket details</div>
        </div>
      </div>

      <div class="d-flex gap-2">
        <a class="btn btn-soft" href="${pageContext.request.contextPath}/user/dashBoard">Dashboard</a>
        <a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/booking/myBooking">My Bookings</a>
      </div>
    </div>

    <!-- Content -->
    <div class="app-card p-3 p-md-4 p-lg-5">
      <div class="d-flex align-items-start justify-content-between flex-wrap gap-3">
        <div>
          <h1 class="fw-bold mb-2">Ticket Details</h1>
          <p class="text-secondary mb-0">Each row is one passenger (one ticket record).</p>
        </div>

        <div class="d-flex flex-wrap gap-2 align-items-center">
          <c:if test="${not empty bookingId}">
            <span class="pill">Booking ID: <span class="text-dark fw-bold">${bookingId}</span></span>
          </c:if>

          <a class="btn btn-outline-secondary"
             href="${pageContext.request.contextPath}/booking/myBooking">Back</a>
        </div>
      </div>

      <hr class="my-4" style="border-color: rgba(16, 24, 40, .10);"/>

      <c:if test="${empty tickets}">
        <div class="alert alert-warning mb-0">
          No passengers found for this booking.
        </div>
      </c:if>

      <c:if test="${not empty tickets}">
        <div class="table-wrap table-responsive">
          <table class="table table-hover align-middle mb-0">
            <thead>
              <tr>
                <th>PNR No</th>
                <th>Passenger</th>
                <th>Gender</th>
                <th>Age</th>
                <th>Journey Date</th>
                <th>Seat</th>
                <th>Status</th>
                <th style="width: 210px;">Action</th>
              </tr>
            </thead>

            <tbody>
              <c:forEach items="${tickets}" var="t">
                <tr>
                  <td class="fw-semibold">${t.pnrNo}</td>
                  <td>${t.passengerName}</td>
                  <td>${t.gender}</td>
                  <td>${t.age}</td>
                  <td>
                    <fmt:formatDate value="${t.journeyDate}" pattern="yyyy-MM-dd" />
                  </td>
                  <td class="fw-semibold">${t.seatNo}</td>

                  <td>
                    <c:choose>
                      <c:when test="${t.status eq 'CANCELLED'}">
                        <span class="status-pill bad"><span class="dot"></span>CANCELLED</span>
                      </c:when>
                      <c:otherwise>
                        <span class="status-pill ok"><span class="dot"></span>CONFIRMED</span>
                      </c:otherwise>
                    </c:choose>
                  </td>

                  <td>
                    <c:choose>
                      <c:when test="${t.status eq 'CANCELLED'}">
                        <button class="btn btn-outline-secondary btn-sm" disabled>Cancelled</button>
                      </c:when>
                      <c:otherwise>
                        <form action="${pageContext.request.contextPath}/booking/cancelPassenger"
                              method="post"
                              onsubmit="return confirm('Cancel this passenger ticket?');"
                              style="margin:0;">
                          <input type="hidden" name="pnrNo" value="${t.pnrNo}" />
                          <input type="hidden" name="bookingId" value="${bookingId}" />
                          <%-- If Spring Security CSRF is enabled, uncomment:
                          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                          --%>
                          <button class="btn btn-danger btn-sm" type="submit">Cancel Passenger</button>
                        </form>
                      </c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>

        <div class="text-center text-secondary small mt-4">
          Tip: Cancelled passengers remain visible for audit.
        </div>
      </c:if>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


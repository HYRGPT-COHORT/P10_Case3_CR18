<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Passenger Details</title>
</head>
<body>

<h3>Enter Passenger Details</h3>

<form action="${pageContext.request.contextPath}/booking/saveUserFromPassenger/${flightId}/${date}"
      method="post">

  <input type="hidden" name="seats" value="${seats}" />

  <div>
    <label>Name</label>
    <input type="text" name="name" required />
  </div>

  <div>
    <label>Age</label>
    <input type="number" name="age" min="0" max="120" required />
  </div>

  <div>
    <label>Gender</label>
    <select name="gender" required>
      <option value="" disabled selected>Select</option>
      <option value="Male">Male</option>
      <option value="Female">Female</option>
      <option value="Other">Other</option>
    </select>
  </div>

  <button type="submit">Save User</button>
</form>

</body>
</html>
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Passenger Details</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">

<h3 class="mb-3">Passenger Details (Seats: ${seats})</h3>

<form action="${pageContext.request.contextPath}/booking/confirmBooking/${flightId}/${date}"
      method="post" class="row g-3">

  <input type="hidden" name="bookingId" value="${bookingId}" />
  <input type="hidden" name="seats" value="${seats}" />
  <input type="hidden" name="journeyDate" value="${journeyDate}" />

  <c:forEach begin="0" end="${seats - 1}" varStatus="s">
    <div class="col-12"><hr></div>
    <div class="col-12"><strong>Passenger ${s.index + 1}</strong></div>

    <div class="col-md-6">
      <label class="form-label">Name</label>
      <input class="form-control" name="passengers[${s.index}].passengerName" required />
    </div>

    <div class="col-md-3">
      <label class="form-label">Gender</label>
      <select class="form-select" name="passengers[${s.index}].gender" required>
        <option value="" disabled selected>Select</option>
        <option>Male</option><option>Female</option><option>Other</option>
      </select>
    </div>

    <div class="col-md-3">
      <label class="form-label">Age</label>
      <input class="form-control" type="number" min="0" max="120"
             name="passengers[${s.index}].age" required />
    </div>

    <div class="col-md-4">
      <label class="form-label">Seat No</label>
      <input class="form-control" name="passengers[${s.index}].seatNo" required placeholder="e.g., 12A"/>
    </div>
  </c:forEach>

  <div class="col-12 pt-2">
    <button class="btn btn-primary" type="submit">Confirm Booking</button>
  </div>
</form>

</body>
</html>

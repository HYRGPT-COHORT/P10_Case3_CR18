<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!doctype html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Available Flights</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<div class="container py-4">

  <div class="d-flex align-items-center justify-content-between mb-3">
    <div>
      <h2 class="mb-0">Available Flights</h2>
      <div class="text-secondary small">
        ${source} → ${destination} | Date: <span class="fw-semibold">${date}</span>
      </div>
    </div>
    <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/booking/searchFlight">Back to Search</a>
  </div>

  <c:choose>
    <c:when test="${empty flights}">
      <div class="alert alert-warning mb-0">No flights found for your route.</div>
    </c:when>
    <c:otherwise>
      <div class="table-responsive">
        <table class="table table-striped align-middle">
          <thead class="table-light">
            <tr>
              <th>Flight No</th>
              <th>Source</th>
              <th>Destination</th>
              <th>Departure</th>
              <th>Arrival</th>
              <th>Capacity</th>
              <th>Price</th>
              <th style="width: 140px;">Action</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach items="${flights}" var="f">
              <tr>
                <td class="fw-semibold">${f.flightNumber}</td>
                <td>${f.source}</td>
                <td>${f.destination}</td>
                <td>${f.departureTime}</td>
                <td>${f.arrivalTime}</td>
                <td>${f.capacity}</td>
                <td>${f.pricePerSeat}</td>
                <td>
                  <a class="btn btn-primary btn-sm"
                     href="${pageContext.request.contextPath}/booking/bookFlight/${f.flightId}/${date}">
                    Book
                  </a>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </c:otherwise>
  </c:choose>

</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

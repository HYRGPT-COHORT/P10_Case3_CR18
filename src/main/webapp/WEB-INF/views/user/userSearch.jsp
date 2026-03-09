<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!doctype html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Search flights</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5" style="max-width: 1100px;">
  <h1 class="mb-4">Search flights</h1>

  <div class="card p-4">
    <form action="${pageContext.request.contextPath}/searchFlights" method="get" class="row g-3">
      <div class="col-md-4">
        <label class="form-label">Source</label>
        <input class="form-control" name="source" placeholder="e.g., Boston" required>
      </div>

      <div class="col-md-4">
        <label class="form-label">Destination</label>
        <input class="form-control" name="destination" placeholder="e.g., Chicago" required>
      </div>

      <div class="col-md-4">
        <label class="form-label">Date</label>
        <input class="form-control" type="date" name="date" required>
      </div>

      <div class="col-12 d-flex justify-content-end">
        <button class="btn btn-primary" type="submit">Search flights</button>
      </div>
    </form>
  </div>

  <div class="mt-3">
    <a href="${pageContext.request.contextPath}/user/dashBoard">Back to Dashboard</a>
  </div>
</div>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Access Forbidden</title>
    <!-- Bootstrap CSS (Traditional CDN) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8d7da; /* Light red for error */
        }
        .error-card {
            max-width: 500px;
            margin: 100px auto;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #dc3545; /* Bootstrap danger color */
            color: white;
            font-weight: bold;
            text-align: center;
        }
        .card-body {
            text-align: center;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card error-card">
        <div class="card-header">
            403 - Access Forbidden
        </div>
        <div class="card-body">
            <h4 class="text-danger">You are not allowed to perform this action.</h4>
            <a href="${pageContext.request.contextPath}/login" class="btn btn-danger mt-3">Go to Login</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

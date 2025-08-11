<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Error</title>
    <!-- Bootstrap CSS (Traditional CDN) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa; /* Light background */
        }
        .error-card {
            max-width: 450px;
            margin: 100px auto;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #dc3545; /* Bootstrap danger */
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
            Login Failed
        </div>
        <div class="card-body">
            <div class="alert alert-danger" role="alert">
                ${error}
            </div>
            <a href="<c:url value='/login' />" class="btn btn-primary">Try Again</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

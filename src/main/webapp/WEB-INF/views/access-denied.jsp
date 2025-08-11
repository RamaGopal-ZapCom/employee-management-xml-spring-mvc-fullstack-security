<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Access Denied</title>
    <!-- Bootstrap CSS (Traditional CDN link) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8d7da; /* Light red background for warning */
        }
        .error-card {
            max-width: 500px;
            margin: 80px auto;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card error-card border-danger">
            <div class="card-body text-center">
                <h1 class="display-4 text-danger">403</h1>
                <h3 class="text-danger">Access Denied</h3>
                <p class="lead">You do not have permission to access this page.</p>
                <a href="<c:url value='/login'/>" class="btn btn-danger">Go to Login</a>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS + dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

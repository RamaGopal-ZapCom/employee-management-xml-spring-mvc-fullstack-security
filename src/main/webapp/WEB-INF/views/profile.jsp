<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Profile</title>
    <!-- Bootstrap CSS (Traditional way via CDN) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa; /* Light background */
        }
        .profile-card {
            max-width: 500px;
            margin: 60px auto;
            padding: 20px;
            border-radius: 10px;
            background: #fff;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #007bff; /* Bootstrap primary */
            color: white;
            font-weight: bold;
            text-align: center;
            font-size: 1.3rem;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card profile-card">
        <div class="card-header">
            Your Profile
        </div>
        <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/profile/update">
                <input type="hidden" name="empId" value="${employee.empId}" />

                <div class="form-group">
                    <label for="empName">Name:</label>
                    <input type="text" class="form-control" id="empName" name="empName"
                           value="${employee.empName}" required />
                </div>

                <div class="form-group">
                    <label for="empEmail">Email:</label>
                    <input type="email" class="form-control" id="empEmail" name="empEmail"
                           value="${employee.empEmail}" readonly />
                </div>

                <div class="form-group">
                    <label for="role">Role:</label>
                    <input type="text" class="form-control" id="role" name="role"
                           value="${employee.role}" readonly />
                </div>

                <button type="submit" class="btn btn-success btn-block">Update Profile</button>
            </form>

            <hr>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-block">Logout</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Details</title>
    <!-- Bootstrap CSS (Traditional way via CDN) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa; /* Light gray background */
        }
        .details-card {
            max-width: 500px;
            margin: 50px auto;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #007bff;
            color: white;
            font-size: 1.2rem;
            font-weight: bold;
        }
        .card-body p {
            font-size: 1rem;
            margin-bottom: 0.5rem;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card details-card">
        <div class="card-header text-center">
            Employee Details
        </div>
        <div class="card-body">
            <p><strong>ID:</strong> ${employee.empId}</p>
            <p><strong>Name:</strong> ${employee.empName}</p>
            <p><strong>Salary:</strong> ${employee.empSalary}</p>
            <p><strong>Project:</strong> ${employee.empProjects}</p>
        </div>
        <div class="card-footer text-center">
            <a href="/employee/list" class="btn btn-primary btn-sm">Back to List</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

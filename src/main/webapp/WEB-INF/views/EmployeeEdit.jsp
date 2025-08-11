<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee</title>
    <!-- Bootstrap CSS (Traditional way via CDN) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa; /* light gray background */
        }
        .edit-card {
            max-width: 500px;
            margin: 50px auto;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card edit-card">
        <div class="card-body">
            <h2 class="text-center text-primary mb-4">Edit Employee</h2>
            <form action="/employee/update" method="post">
                <div class="form-group">
                    <label for="empId">ID</label>
                    <input type="text" class="form-control" id="empId" name="empId" value="${employee.empId}" readonly>
                </div>
                <div class="form-group">
                    <label for="empName">Name</label>
                    <input type="text" class="form-control" id="empName" name="empName" value="${employee.empName}">
                </div>
                <div class="form-group">
                    <label for="empSalary">Salary</label>
                    <input type="text" class="form-control" id="empSalary" name="empSalary" value="${employee.empSalary}">
                </div>
                <div class="form-group">
                    <label for="empProjects">Project</label>
                    <input type="text" class="form-control" id="empProjects" name="empProjects" value="${employee.empProjects}">
                </div>
                <button type="submit" class="btn btn-success btn-block">Update</button>
            </form>
        </div>
    </div>
</div>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

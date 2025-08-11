<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Employees</title>
    <!-- Bootstrap CSS (Traditional CDN link) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa; /* Light gray background */
        }
        .table-container {
            margin-top: 40px;
        }
        .action-links a {
            margin: 0 5px;
        }
        /* Optional: Wrap long lists */
        td {
            max-width: 200px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
    </style>
</head>
<body>

<div class="container table-container">
    <h2 class="text-center text-primary mb-4">All Employees</h2>

    <table class="table table-bordered table-striped table-hover bg-white">
        <thead class="thead-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Salary</th>
                <th>Gender</th>
                <th>Project</th>
                <th>Languages</th>
                <th>Clients</th>
                <th>Address</th>
                <th>Role</th>
                <th class="text-center">Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="emp" items="${employees}">
                <tr>
                    <td>${emp.empId}</td>
                    <td>${emp.empName}</td>
                    <td>${emp.empEmail}</td>
                    <td>${emp.empSalary}</td>
                    <td>${emp.empGender}</td>
                    <td>${emp.empProjects}</td>
                    <td>
                        <c:forEach var="lang" items="${emp.empLanaguages}" varStatus="status">
                            ${lang}<c:if test="${!status.last}">, </c:if>
                        </c:forEach>
                    </td>
                    <td>
                        <c:forEach var="client" items="${emp.empClients}" varStatus="status">
                            ${client}<c:if test="${!status.last}">, </c:if>
                        </c:forEach>
                    </td>
                    <td>${emp.empAddress}</td>
                    <td>${emp.role}</td>
                    <td class="text-center action-links">
                        <a href="employee/${emp.empId}" class="btn btn-info btn-sm">View</a>
                        <a href="employee/edit/${emp.empId}" class="btn btn-warning btn-sm">Edit</a>
                        <a href="employee/delete/${emp.empId}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this employee?')">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

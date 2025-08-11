<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>User Dashboard</title>
    <!-- Bootstrap CSS - Traditional CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        /* Gradient background for whole page */
        body, html {
            height: 100%;
            margin: 0;
            background: linear-gradient(135deg, #4b6cb7 0%, #182848 100%);
            font-family: Arial, sans-serif;
        }
        /* Sidebar styles */
        .sidebar {
            height: 100vh;
            background-color: #2c3e50; /* dark blue-gray */
            padding-top: 1rem;
            color: #ecf0f1; /* light text */
        }
        .sidebar a {
            color: #ecf0f1;
            padding: 0.75rem 1rem;
            display: block;
            text-decoration: none;
        }
        .sidebar a:hover, .sidebar a:focus {
            background-color: #34495e; /* slightly lighter */
            color: white;
            text-decoration: none;
        }
        /* Main content area */
        .content {
            padding: 2rem;
            color: #222;
        }
        /* Welcome card */
        .welcome-card {
            background: white;
            border-radius: 8px;
            padding: 2rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-2 d-none d-md-block sidebar">
            <h5 class="text-center mb-4">Menu</h5>
            <a href="${pageContext.request.contextPath}/dashboard/user">Dashboard</a>
            <a href="${pageContext.request.contextPath}/profile">Profile</a>
            <a href="${pageContext.request.contextPath}/getAllEmployees">Employees</a>
            <a href="${pageContext.request.contextPath}/projects">Projects</a>
            <a href="${pageContext.request.contextPath}/settings">Settings</a>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </nav>

        <!-- Main Content -->
        <main class="col-md-10 ms-sm-auto col-lg-10 px-md-4 content">
            <div class="welcome-card">
                <h2>Welcome, <c:out value="${username}" />!</h2>
                <p class="text-muted">Role: <c:out value="${role}" /></p>
                <hr />
                <p>Here you can manage employees, view your projects, and update your profile.</p>
            </div>
        </main>
    </div>
</div>

<!-- Bootstrap JS Bundle (with Popper) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

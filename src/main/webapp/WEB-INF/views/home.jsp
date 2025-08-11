<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Employee Management - Home</title>
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        /* Full page gradient background */
        body, html {
            height: 100%;
            margin: 0;
            background: linear-gradient(135deg, #4b6cb7 0%, #182848 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #f0f0f0;
        }

        /* Navbar styling */
        .navbar {
            background-color: rgba(0, 0, 0, 0.5) !important;
            box-shadow: 0 2px 8px rgba(0,0,0,0.3);
        }

        .navbar-brand {
            font-weight: 700;
            color: #ffd700 !important; /* gold-ish */
            font-size: 1.8rem;
        }

        .navbar-nav .nav-link {
            color: #f0f0f0 !important;
            font-weight: 600;
            font-size: 1rem;
            margin-left: 1rem;
            transition: color 0.3s ease;
        }

        .navbar-nav .nav-link:hover {
            color: #ffd700 !important;
            text-decoration: underline;
        }

        /* Center container */
        .welcome-container {
            height: calc(100vh - 70px);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* White card with some transparency */
        .welcome-card {
            background-color: rgba(255, 255, 255, 0.95);
            color: #222;
            padding: 3rem 4rem;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            max-width: 600px;
            width: 90%;
            text-align: center;
        }

        .welcome-card h1 {
            font-weight: 700;
            margin-bottom: 1rem;
            font-size: 2.5rem;
            color: #182848;
        }

        .welcome-card p {
            font-size: 1.25rem;
            margin-bottom: 2rem;
            color: #444;
        }

        /* Buttons */
        .btn-login {
            background-color: #4b6cb7;
            color: white;
            font-weight: 600;
            padding: 0.6rem 2rem;
            border-radius: 50px;
            border: none;
            transition: background-color 0.3s ease;
            margin-right: 1rem;
        }
        .btn-login:hover {
            background-color: #39519a;
            color: #fff;
        }
        .btn-register {
            background-color: #ffd700;
            color: #182848;
            font-weight: 600;
            padding: 0.6rem 2rem;
            border-radius: 50px;
            border: none;
            transition: background-color 0.3s ease;
        }
        .btn-register:hover {
            background-color: #e6c200;
            color: #182848;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">Employee Management</a>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${empty sessionScope.user}">
                        <li class="nav-item">
                            <a class="nav-link btn-login" href="${pageContext.request.contextPath}/login">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn-register" href="${pageContext.request.contextPath}/user/register">Register</a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link btn-register" href="${pageContext.request.contextPath}/logout">Logout</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="welcome-container">
    <div class="welcome-card">
        <c:choose>
            <c:when test="${empty sessionScope.user}">
                <h1>Welcome to the Employee Management System</h1>
                <p>Please login or register to continue.</p>
                <a href="${pageContext.request.contextPath}/login" class="btn btn-login">Login</a>
                <a href="${pageContext.request.contextPath}/user/register" class="btn btn-register">Register</a>
            </c:when>
            <c:otherwise>
                <h1>Welcome, ${sessionScope.user}!</h1>
                <p>You are logged in.</p>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-register">Logout</a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Bootstrap JS Bundle (includes Popper) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Login</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.3);
            padding: 30px;
            width: 350px;
        }
        .form-label {
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="login-card">
    <h2 class="text-center mb-4 text-primary">Login</h2>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control" placeholder="Enter your email" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter your password" required/>
        </div>

        <button type="submit" class="btn btn-primary w-100">Login</button>
    </form>

    <%
        String error = request.getParameter("error");
        String logout = request.getParameter("logout");
        if (error != null) {
    %>
        <div class="alert alert-danger mt-3">Invalid credentials</div>
    <%
        }
        if (logout != null) {
    %>
        <div class="alert alert-success mt-3">You have been logged out.</div>
    <%
        }
    %>

    <div class="mt-3 text-center">
        <a href="${pageContext.request.contextPath}/forgot" class="text-decoration-none">Forgot Password?</a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

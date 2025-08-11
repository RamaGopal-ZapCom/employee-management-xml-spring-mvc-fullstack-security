<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String message = (String) request.getAttribute("message");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #ff9a9e 0%, #fad0c4 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .forgot-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.3);
            padding: 30px;
            width: 400px;
        }
        .form-label {
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="forgot-card">
    <h2 class="text-center mb-4 text-danger">Forgot Password</h2>

    <% if (message != null) { %>
        <div class="alert alert-success"><%= message %></div>
    <% } %>

    <% if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
    <% } %>

    <form method="post" action="<%= request.getContextPath() %>/forgot">
        <div class="mb-3">
            <label for="email" class="form-label">Enter Your Email</label>
            <input type="email" id="email" name="email" class="form-control" placeholder="example@email.com" required>
        </div>

        <button type="submit" class="btn btn-danger w-100">Send Reset Link</button>
    </form>

    <div class="mt-3 text-center">
        <a href="<%= request.getContextPath() %>/login" class="text-decoration-none">Back to Login</a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Employee Register</title>
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        /* Full page gradient background */
        body, html {
            height: 100%;
            margin: 0;
            background: linear-gradient(135deg, #4b6cb7 0%, #182848 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #fff;
        }

        /* Center container */
        .register-container {
            min-height: 100vh; /* changed from height to min-height */
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        /* White form card */
        .register-card {
            background-color: rgba(255, 255, 255, 0.95);
            color: #222;
            padding: 3rem 4rem;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            max-width: 700px;
            width: 100%;
            min-height: 500px;  /* added for better height */
            margin-top: 40px;
            margin-bottom: 40px;
        }

        /* Form heading */
        .register-card h3 {
            text-align: center;
            margin-bottom: 2rem;
            font-weight: 700;
            color: #182848;
        }

        /* Labels */
        label {
            font-weight: 600;
            color: #182848;
        }

        /* Inputs */
        .form-control {
            border-radius: 8px;
            box-shadow: none !important;
            border: 1.5px solid #ced4da;
            transition: border-color 0.3s ease;
        }
        .form-control:focus {
            border-color: #4b6cb7;
            box-shadow: 0 0 5px rgba(75, 108, 183, 0.5);
        }

        /* Radio & Checkbox labels */
        .form-check-label {
            color: #182848;
            font-weight: 600;
        }

        /* Submit button */
        button[type="submit"] {
            background-color: #4b6cb7;
            color: white;
            font-weight: 700;
            padding: 0.75rem 1.5rem;
            border-radius: 50px;
            border: none;
            width: 100%;
            font-size: 1.1rem;
            transition: background-color 0.3s ease;
        }
        button[type="submit"]:hover {
            background-color: #39519a;
            color: #fff;
        }

        /* Message alert */
        .alert-info {
            color: #0c5460;
            background-color: #d1ecf1;
            border-color: #bee5eb;
            margin-top: 1.5rem;
            border-radius: 10px;
        }
    </style>
</head>
<body>
<div class="register-container">
    <div class="register-card">
        <h3>EMPLOYEE REGISTER FORM</h3>
        <form action="${pageContext.request.contextPath}/user/save" method="POST">
            <!-- Name -->
            <div class="mb-3">
                <label for="empName" class="form-label">NAME</label>
                <input type="text" class="form-control" id="empName" name="empName" required>
            </div>

            <!-- Email -->
            <div class="mb-3">
                <label for="empEmail" class="form-label">EMAIL</label>
                <input type="email" class="form-control" id="empEmail" name="empEmail" required>
            </div>

            <!-- Salary -->
            <div class="mb-3">
                <label for="empSalary" class="form-label">SALARY</label>
                <input type="text" class="form-control" id="empSalary" name="empSalary">
            </div>

            <!-- Password -->
            <div class="mb-3">
                <label for="empPassword" class="form-label">PASSWORD</label>
                <input type="password" class="form-control" id="empPassword" name="empPassword" required>
            </div>

            <!-- Gender -->
            <div class="mb-3">
                <label class="form-label">GENDER</label><br/>
                <div class="form-check form-check-inline">
                    <input type="radio" class="form-check-input" id="genderMale" name="empGender" value="Male">
                    <label class="form-check-label" for="genderMale">Male</label>
                </div>
                <div class="form-check form-check-inline">
                    <input type="radio" class="form-check-input" id="genderFemale" name="empGender" value="Female">
                    <label class="form-check-label" for="genderFemale">Female</label>
                </div>
            </div>

            <!-- Projects -->
            <div class="mb-3">
                <label for="empProjects" class="form-label">PROJECT</label>
                <select class="form-control" id="empProjects" name="empProjects">
                    <option value="P1">P1</option>
                    <option value="P2">P2</option>
                    <option value="P3">P3</option>
                </select>
            </div>

            <!-- Languages -->
            <div class="mb-3">
                <label class="form-label">LANGUAGES</label><br/>
                <div class="form-check form-check-inline">
                    <input type="checkbox" class="form-check-input" id="langEng" name="empLanaguages" value="ENG">
                    <label class="form-check-label" for="langEng">ENG</label>
                </div>
                <div class="form-check form-check-inline">
                    <input type="checkbox" class="form-check-input" id="langHin" name="empLanaguages" value="HIN">
                    <label class="form-check-label" for="langHin">HIN</label>
                </div>
                <div class="form-check form-check-inline">
                    <input type="checkbox" class="form-check-input" id="langTam" name="empLanaguages" value="TAM">
                    <label class="form-check-label" for="langTam">TAM</label>
                </div>
                <div class="form-check form-check-inline">
                    <input type="checkbox" class="form-check-input" id="langTel" name="empLanaguages" value="TEL">
                    <label class="form-check-label" for="langTel">TEL</label>
                </div>
            </div>

            <!-- Clients -->
            <div class="mb-3">
                <label for="empClients" class="form-label">CLIENTS</label>
                <select multiple class="form-control" id="empClients" name="empClients">
                    <option value="C1">C1</option>
                    <option value="C2">C2</option>
                    <option value="C3">C3</option>
                    <option value="C4">C4</option>
                </select>
            </div>

            <!-- Address -->
            <div class="mb-3">
                <label for="empAddress" class="form-label">ADDRESS</label>
                <textarea class="form-control" id="empAddress" name="empAddress" rows="3"></textarea>
            </div>

            <!-- Role -->
            <div class="mb-3">
                <label for="role" class="form-label">ROLE</label>
                <input type="text" class="form-control" id="role" name="role">
            </div>

            <!-- Submit -->
            <button type="submit">Add Employee</button>
        </form>

        <!-- Message -->
        <c:if test="${not empty message}">
            <div class="alert alert-info mt-3">${message}</div>
        </c:if>
    </div>
</div>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

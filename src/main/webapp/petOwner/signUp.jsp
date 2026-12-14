<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" type="text/css"  href="../css/login.css">
</head>
<body>
    <div class="register-container">
        <h2>Register New Account</h2>
        <form action="RegisterServlet" method="post">
            <div class="form-group">
                <label>Full Name :</label>
                <input type="text" name="fullName" required>
            </div>
            <div class="form-group">
                <label>Age :</label>
                <input type="number" name="age">
            </div>
            <div class="form-group">
                <label>Email Address :</label>
                <input type="email" name="email">
            </div>
            <div class="form-group">
                <label>Phone No :</label>
                <input type="text" name="phone">
            </div>
            <div class="form-group">
                <label>Username :</label>
                <input type="text" name="username">
            </div>
            <div class="form-group">
                <label>Password :</label>
                <input type="password" name="password">
            </div>
            <button type="submit">Register</button>
        </form>
    </div>
</body>
</html>
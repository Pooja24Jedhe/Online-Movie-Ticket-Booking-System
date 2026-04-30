<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="CSS/style.css">
    <title>Registration</title>
</head>
<body class="bgcolclass1">
    <div class="register-container">
    <h2><b>Create Account</b></h2>

    <form action="registerServlet" method="get">
      <div class="input-group">
        <label>Full Name</label>
        <input type="text" name="fullname" placeholder="Enter your name" required>
      </div>

      <div class="input-group">
        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>
      </div>

      <div class="input-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required>
      </div>

      <div class="input-group">
        <label>Confirm Password</label>
        <input type="password" name="cpass" placeholder="Confirm password" required>
      </div>
      <button type="submit" name="submit" class="register-btn">Register</button>

      <div class="extra">
        <p>Already have an account? <a href="login.jsp">Login</a></p>
      </div>
    </form>
  </div>
</body>
</html>
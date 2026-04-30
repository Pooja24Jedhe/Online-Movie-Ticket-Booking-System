<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login</title>
    <link rel="stylesheet" href="CSS/style.css">
</head>
<body class="bgcolclass1">
  <div class="login-container">
    <h2 class="logdiv1"><b>Login To CineLite</b></h2>
    <form action="loginServlet" method="post">
      <div class="input-group">
        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>
      </div>
      <div class="input-group">
        <label>Password</label>
        <input type="password" name="pass" placeholder="Enter your password" required>
      </div>
      <button type="submit" class="login-btn">Login</button>
      <div class="extra">
        <p>Don't have an account? <a href="register.jsp">Register</a></p>
      </div>
    </form>
  </div>
</body>
</html>
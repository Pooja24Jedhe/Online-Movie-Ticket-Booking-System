<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <link rel="stylesheet" href="CSS/style.css">
</head>
<body class="bgcolclass1">
  <div class="login-container">
    <h2 class="logdiv1"><b>Admin Login To CineLite</b></h2>

    <form action="Admin_LoginServlet" method="get">
      <div class="input-group">
        <label>Username</label>
        <input type="text" name="username" placeholder="Enter your username" required>
      </div>

      <div class="input-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" required>
      </div>

      <div class="d-flex justify-content-center">
         <button type="submit" class="login-btn btn anc">Login</button>         
      </div>
    </form>
  </div>
</body>
</html>
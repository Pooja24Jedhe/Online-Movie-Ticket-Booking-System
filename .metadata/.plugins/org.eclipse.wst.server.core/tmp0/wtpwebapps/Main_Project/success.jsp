<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String title = request.getParameter("title");
String payment = request.getParameter("payment");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Success</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light d-flex justify-content-center align-items-center" style="height:100vh;">
<div class="card p-5 text-center shadow">
    <h2 class="text-success">✅ Payment Successful</h2>
    <p class="mt-3">Movie: <b><%= title %></b></p>
    <p>Payment Method: <b><%= payment %></b></p>
    <button class="btn btn-primary mt-3" onclick="goHome()">OK</button>
</div>

<script>
function goHome(){
    window.location.href="index.jsp";
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
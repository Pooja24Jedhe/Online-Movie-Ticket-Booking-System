<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<style>
body {
    background: linear-gradient(to right, #f5f7fa, #c3cfe2);
    font-family: 'Segoe UI', sans-serif;
}

.card {
    max-width: 700px;
    margin: auto;
}

.label {
    font-weight: 600;
    color: #555;
}

p {
    font-size: 16px;
    margin-bottom: 10px;
}

@media (max-width: 576px) {
    h2 {
        font-size: 22px;
    }
}
</style>
<body>
<%
String title = request.getParameter("title");
String lang = request.getParameter("language");
String date = request.getParameter("date");
String time = request.getParameter("time");
String seats = request.getParameter("seats");
String total = request.getParameter("total");
String theater = request.getParameter("theater");
String city = request.getParameter("city");
String username = (String) session.getAttribute("username");
String email = (String) session.getAttribute("email");
if(title == null) title = "";
if(lang == null) lang = "";
if(date == null) date = "";
if(time == null) time = "";
if(seats == null) seats = "";
if(total == null) total = "0";
if(theater == null) theater = "";
if(city == null) city = "";

%>
<div class="container mt-5 mb-5">
    <div class="card shadow-lg border-0 rounded-4 overflow-hidden">

        <!-- Header -->
        <div class="bg-danger text-white text-center p-4">
            <h2 class="fw-bold">🎬Movie Ticket</h2>
            <p class="mb-0">Booking Confirmation</p>
        </div>

        <!-- Body -->
        <div class="p-4">

            <div class="row g-3">
                <div class="col-md-6">
                    <p><span class="label"> Movie:</span> <%= title %></p>
                    <p><span class="label"> Language:</span> <%= lang %></p>
                    <p><span class="label"> Date:</span> <%= date %></p>
                    <p><span class="label"> Time:</span> <%= time %></p>
                </div>

                <div class="col-md-6">                     
                     <p><span class="label"> Seats:</span> <%= seats %></p>
                     <p><span class="label"> Theater:</span> <%= theater %></p>
                     <p><span class="label"> City:</span> <%= city %></p>
                     <p><span class="label"> Booking ID:</span> 
                         <span class="text-primary fw-bold">
                             BK<%= (int)(Math.random()*10000) %>
                         </span>
                     </p>
                </div>
            </div>

            <hr>

            <!-- Total -->
            <div class="d-flex justify-content-between align-items-center">
                <h4 class="text-success fw-bold mb-0">
                    Total: ₹<%= total %>
                </h4>
            </div>

            <!-- Buttons -->
            <div class="text-center mt-4 d-flex flex-column flex-md-row gap-3 justify-content-center">
                <a href="payment_mode.jsp?
title=<%= java.net.URLEncoder.encode(title, "UTF-8") %>
&language=<%= java.net.URLEncoder.encode(lang, "UTF-8") %>
&date=<%= java.net.URLEncoder.encode(date, "UTF-8") %>
&time=<%= java.net.URLEncoder.encode(time, "UTF-8") %>
&seats=<%= java.net.URLEncoder.encode(seats, "UTF-8") %>
&total=<%= java.net.URLEncoder.encode(total, "UTF-8") %>
&theater=<%= java.net.URLEncoder.encode(theater, "UTF-8") %>
&city=<%= java.net.URLEncoder.encode(city, "UTF-8") %>"
class="btn btn-success px-4 fw-bold">
✔ Continue Payment
</a>
                <button class="btn btn-outline-primary px-4 fw-bold" onclick="window.print()">
                    🖨 Print Ticket
                </button>
            </div>

        </div>

        
        <div class="bg-light text-center p-3">
            <small class="text-muted">Enjoy your movie 🎉 | Thank you for booking</small>
        </div>

    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Seat Booking</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">   
<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    text-align: center;
}

.container {
    max-width: 800px;
    margin: auto;
    padding: 20px;
}



.seat-container {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 10px;
    margin-top: 20px;
}

.seat {
    padding: 15px;
    border: none;
    background: #ddd;
    cursor: pointer;
    border-radius: 8px;
    transition: 0.3s;
}

.seat:hover {
    background: #bbb;
}

.selected {
    background: #4CAF50;
    color: white;
}

.summary {
    margin-top: 20px;
    padding: 15px;
    background: white;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
}

.price {
    font-size: 18px;
    margin-top: 10px;
}

@media(max-width:600px){
    .seat-container {
        grid-template-columns: repeat(4, 1fr);
    }
}
</style>
</head>

<body>
<%
String title = request.getParameter("title");
String lang = request.getParameter("language");
String price = request.getParameter("price");
int p = 0;
if(price != null && !price.isEmpty()){
    p = Integer.parseInt(price);
}
String date = request.getParameter("date");
String time = request.getParameter("time");
String theater = request.getParameter("theater");
String city = request.getParameter("city");
%>

<div class="container">

<h2 class="text-danger"><%= title %></h2>
<h4 class="text-secondary"><%= lang %></h4>

<div class="d-flex justify-content-around">
<p class="fs-5"><b>Date:</b> <%= date %>
<p class="fs-5"><b>Time:</b> <%= time %></p>
</div>
<div class="d-flex justify-content-around">
<p class="fs-5"><b>Theater:</b> <%= theater %>
<p class="fs-5"><b>City:</b> <%= city %></p>
</div>
<h3 class="text-primary">Select Seats</h3>

<div class="seat-container">
<%
for(int i=1;i<=30;i++){
%>
    <button class="seat" onclick="toggleSeat(this,<%= i%>)"><%= i %></button>
<%
}
%>
</div>

<div class="summary">
    <h3>Booking Summary</h3>
    <p>Selected Seats Numbers: <span id="seats">None</span></p>
    <p>Ticket Price: ₹<span id="price"><%= p %></span></p>
    <p class="price"><b>Total Price to Pay: ₹<span id="total">0</span></b></p>
    <button class="btn bg-danger text-white" onclick="goToPayment()">Proceed to payment</button>
</div>

</div>

<script>
let selectedSeats = [];
let ticketPrice = <%= p %>;

function toggleSeat(btn, seatNo){
    if(selectedSeats.includes(seatNo)){
        selectedSeats = selectedSeats.filter(s => s !== seatNo);
        btn.classList.remove("selected");
    } else {
        selectedSeats.push(seatNo);
        btn.classList.add("selected");
    }

    updateSummary();
}

function updateSummary(){
    document.getElementById("seats").innerText = 
        selectedSeats.length > 0 ? selectedSeats.join(", ") : "None";

    let total = selectedSeats.length * ticketPrice;
    document.getElementById("total").innerText = total;
}
function goToPayment() {

    if(selectedSeats.length === 0){
        alert("Please select at least one seat");
        return;
    }

    let seats = selectedSeats.join(",");
    let total = selectedSeats.length * ticketPrice;

    let url = "payment.jsp?"
        + "title=" + encodeURIComponent("<%= title %>")
        + "&language=" + encodeURIComponent("<%= lang %>")
        + "&date=" + encodeURIComponent("<%= date %>")
        + "&time=" + encodeURIComponent("<%= time %>")
        + "&seats=" + encodeURIComponent(seats)
        + "&total=" + encodeURIComponent(total)
        + "&theater=" + encodeURIComponent("<%= theater %>")   
        + "&city=" + encodeURIComponent("<%= city %>");
    
    window.location.href = url;
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Tickets</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.date-container {
    display: flex;
    gap: 10px;
    overflow-x: auto;
    padding: 10px;
}

.date-card {
    min-width: 100px;
    padding: 10px;
    background: lightgray;
    text-align: center;
    border-radius: 8px;
}

.date-card:hover{
    background-color:red;
    color:white;
}

.theater {
    background: white;
    padding: 15px;
    border-radius: 10px;
    margin-bottom: 15px;
}

.time-btn {
    margin: 5px;
}
.today {
    background-color: red;
    color: white;
    font-weight: bold;
}

</style>
</head>

<body class="bg-light">


<%
String title = request.getParameter("title");
String lang = request.getParameter("language");
String price = request.getParameter("price");

if(title == null) title = "";
if(lang == null) lang = "";
if(price == null) price = "";
%>
 
<div class="container mt-4"> 
<div class="d-flex justify-content-between"> 
<div> 
<h3 class="text-danger fw-bold"><%= title %></h3> 
<h5 class="text-secondary"><%= lang %></h5> <h5 class="text-success">₹<%= price %></h5> 
</div> 
<div> 
    <button class="btn btn-danger dropdown-toggle location-btn" type="button" data-bs-toggle="dropdown" id="locationBtn">Location</button> 
    <ul class="dropdown-menu"> 
        <li><a class="dropdown-item" href="pune.jsp?title=<%= java.net.URLEncoder.encode(title, "UTF-8") %>&language=<%= java.net.URLEncoder.encode(lang, "UTF-8") %>&price=<%= java.net.URLEncoder.encode(price, "UTF-8") %>&city=Pune">Pune</a> </li> 
        <li><a class="dropdown-item" href="mumbai.jsp?title=<%= java.net.URLEncoder.encode(title, "UTF-8") %> &language=<%= java.net.URLEncoder.encode(lang, "UTF-8") %> &price=<%= java.net.URLEncoder.encode(price, "UTF-8") %>" onclick="setLocation('Mumbai')">Mumbai</a> </li> 
        <li><a class="dropdown-item" href="delhi.jsp?title=<%= java.net.URLEncoder.encode(title, "UTF-8") %> &language=<%= java.net.URLEncoder.encode(lang, "UTF-8") %> &price=<%= java.net.URLEncoder.encode(price, "UTF-8") %>" onclick="setLocation('Delhi')">Delhi</a> </li> 
    </ul> 
</div> 
</div> 
<!-- Dates --> 
<h5 class="mt-4">Select Date</h5> 
<div id="dateContainer" class="date-container"></div>
<h5 class="mt-4">Available Theaters</h5>

<%
Connection con = null;
PreparedStatement psTheater = null;
PreparedStatement psShows = null;
ResultSet rsTheater = null;
ResultSet rsShows = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123"
    );

    String city = request.getParameter("city");

if(city == null) city = "Mumbai"; // default

psTheater = con.prepareStatement(
    "SELECT * FROM theaters WHERE city=?"
);
psTheater.setString(1, city);

rsTheater = psTheater.executeQuery();

    while(rsTheater.next()){
        int theaterId = rsTheater.getInt("id");
        String theaterName = rsTheater.getString("name");
%>

    <!-- Theater Card -->
    <div class="theater shadow-sm">
        <h6 class="fw-bold"><%= theaterName %></h6>

        <%
        psShows = con.prepareStatement("SELECT * FROM shows WHERE theater_id=?");
        psShows.setInt(1, theaterId);
        rsShows = psShows.executeQuery();

        while(rsShows.next()){
            String time = rsShows.getString("show_time");
        %>

            <button class="btn btn-outline-success time-btn"
                onclick="goToSeat('<%= time %>', '<%= theaterName %>', '<%= city %>')">
                <%= time %>
            </button>

        <%
        }
        %>

    </div>

<%
    }

} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>
</div>
<script>

let selectedDate = "";

function loadDates() {
    const container = document.getElementById("dateContainer");
    container.innerHTML = "";

    let today = new Date();

    for (let i = 0; i < 8; i++) {
        let d = new Date();
        d.setDate(today.getDate() + i);

        let day = d.toLocaleDateString('en-US', { weekday: 'short' });
        let date = d.getDate() + "/" + (d.getMonth() + 1);

        let div = document.createElement("div");
        div.className = "date-card";
        div.innerHTML = day + "<br>" + date;

        if (i === 0) {
            div.classList.add("today");
            selectedDate = date;
        }

        div.onclick = function () {
            document.querySelectorAll(".date-card").forEach(el => el.classList.remove("today"));
            div.classList.add("today");

            selectedDate = date;
            console.log("Selected Date:", selectedDate);
        };

        container.appendChild(div);
    }
}

window.onload = loadDates;

function goToSeat(time, theater, city) {

    if (!selectedDate) {
        alert("Please select a date!");
        return;
    }

    let title = "<%= title %>";
    let lang = "<%= lang %>";
    let price = "<%= price %>"; 

    let url = "seat.jsp?"
        + "title=" + encodeURIComponent(title)
        + "&language=" + encodeURIComponent(lang)
        + "&price=" + encodeURIComponent(price)
        + "&date=" + encodeURIComponent(selectedDate)
        + "&time=" + encodeURIComponent(time)
        + "&theater=" + encodeURIComponent(theater)
        + "&city=" + encodeURIComponent(city);

    window.location.href = url;
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>My Bookings</title>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="CSS/index.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.theme.default.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
</head>

<body>
<header>
        <!-- Mobile view - navigation bar-->
        <section class="d-lg-none">
            <div class="d-flex justify-content-between">
               <img src="images/illustration/logo.png" alt="" height="80vh" width="120px" class="">
               <button class="btn btn-danger m-3 mt-4 h-25 align-content-center" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight">&#9776</button>
            </div>            
            <hr class="border border-2 border-dark">
            <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasRight">
              <div class="offcanvas-header d-flex justify-content-between">                
                 <img src="images/illustration/logo.png" alt="img1" height="80vh" width="120px">
                 <button type="button" class="btn btn-danger h-50" data-bs-dismiss="offcanvas"><i class="fa-solid fa-xmark text-white pb-2"></i></button>
              </div>
              <div class="offcanvas-body offclass">
                <li class="list1"><a href="index.jsp" class=" anc text-white fs-4">Home</a></li>
                <hr class="border border-white">
                <li class="list1"><a href="movie_details.jsp" class="anc text-white fs-4">Movie Details</a></li>
                <hr class="border border-white">
                <li class="list1"><a href="booking_details.jsp" class="anc text-white fs-4">Booking details</a></li>
                <hr class="border border-white">
                <li class="list1"><a href="profile.jsp" class="anc text-white fs-4">Profile</a></li>
                <hr class="border border-white">
              </div>
            </div>
        </section>
        <!-- Desktop view - navigation bar -->
        <section class="d-none d-lg-block">
            
            <nav class="navbar">
               <ul class="d-flex justify-content-around w-100 ">
                   <li><a href="index.jsp" class="fs-4">Home</a></li>
                   <li><a href="movie_details.jsp" class="fs-4">Movie Details</a></li>
                   <li><a href="booking_details.jsp" class="fs-4">Booking Details</a></li>
                   <li><a href="profile.jsp" class="fs-4">Profile</a></li>
               </ul>
            </nav>
        </section>
    </header>

<div class="container mt-5">
    <h2 class="text-center text-danger mb-4">My Bookings</h2>

    <div class="table-responsive">
        <table class="table table-bordered table-striped text-center">
            <thead class="table-dark">
                <tr>
                    <th>Movie</th>
                    <th>Theater</th>
                    <th>City</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Seats</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123"
    );

    String email = (String) session.getAttribute("email");
    String sql = "SELECT * FROM booking_details WHERE email=?";
    ps = con.prepareStatement(sql);
    ps.setString(1, email);
    rs = ps.executeQuery();
    while(rs.next()){
%>

<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("theater") %></td>
    <td><%= rs.getString("city") %></td>
    <td><%= rs.getString("date") %></td>
    <td><%= rs.getString("time") %></td>
    <td><%= rs.getString("seats") %></td>
    <td>₹<%= rs.getInt("total") %></td>
</tr>

<%
    }
} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>

        </tbody>
    </table>
</div>
</div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/owl.carousel.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>
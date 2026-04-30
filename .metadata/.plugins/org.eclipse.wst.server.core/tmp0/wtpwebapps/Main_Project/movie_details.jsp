<!DOCTYPE html>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="CSS/index.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.theme.default.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
    <title>Movie Details Page</title>
</head>
<body>
    <header>
        <!-- Mobile view - navigation bar-->
        <section class="d-lg-none">
            <div class="d-flex justify-content-between">                 
               <img src="images/illustration/logo.png" alt="img1" height="80vh" width="120px">                           
               <button class="btn btn-danger m-3 mt-4 h-25 align-content-center" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight">&#9776</button>
            </div>            
            
            <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasRight">
              <div class="offcanvas-header d-flex justify-content-between">                
                 <img src="./images/illustration/logo.png" alt="img1" height="100vh" width="120px">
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
    <!-- Second section starts here -->     
           <div class="bgcolclass p-2">
            <h2 class="m-4"><b>Movies</b></h2>
           <div class="m-4 d-flex gap-3">
            <button class="btn btclass pe-4 text-center"><a href="#english" class="anc text-white">English</a></button>
            <button class="btn btclass pe-4 text-center"><a href="#hindi" class="anc text-white">Hindi</a></button>
            <button class="btn btclass pe-4 text-center"><a href="#marathi" class="anc text-white">Marathi</a></button>
           </div>
           </div>
           
           <!-- English movies section starts here -->
           <div id="english">
             <h3 class="text-center m-5 text1"><b><u>English Movies</u></b></h3>
          </div>

                    <%
Connection con = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem",
        "root",
        "Pooja@123"
    );

    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM english_movie_details");
    %>
<div class="container mt-4 mb-4">
  <div class="row">

<%
while(rs.next()){
%>

    <div class="col-lg-4 col-xl-3 col-md-6 d-flex justify-content-center align-items-center">
        <div class="card cardclass mt-4">
            <img src="<%= rs.getString("image") %>" class="movieimg1">

            <div class="card-body">
                <h4><b><%= rs.getString("title") %></b></h4>
                <p><%= rs.getString("language") %></p>
                <a href="movie_description.jsp?id=<%= rs.getInt("id") %>&table=english_movie_details"
                class="btn bg-danger text-white col-12"> Book tickets</a>            
             </div>
        </div>
    </div>
    
  <%
    }
    con.close();
} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>
</div>
</div>
<hr>

<!-- Hindi movies section starts here -->
        <div id="hindi">
             <h3 class="text-center m-5 text1"><b><u>Hindi Movies</u></b></h3>
        </div>

<%
Connection con1 = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    con1 = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem",
        "root",
        "Pooja@123"
    );

    Statement stmt = con1.createStatement();
    ResultSet rs1 = stmt.executeQuery("SELECT * FROM hindi_movie_details");
    %>
<div class="container mt-4 mb-4">
  <div class="row">

<%
while(rs1.next()){
%>

    <div class="col-lg-4 col-xl-3 col-md-6 d-flex justify-content-center align-items-center">
        <div class="card cardclass mt-4">
            <img src="<%= rs1.getString("image") %>" class="movieimg1">

            <div class="card-body">
                <h4><b><%= rs1.getString("title") %></b></h4>
                <p><%= rs1.getString("language") %></p>
                <a href="movie_description.jsp?id=<%= rs1.getInt("id") %>&table=hindi_movie_details"
                class="btn bg-danger text-white col-12"> Book tickets</a>            
             </div>
        </div>
    </div>
    
  <%
    }
    con1.close();
} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>
</div>
</div>  
<hr>
<!-- Marathi movies section starts here -->
          <div id="marathi">
             <h3 class="text-center m-5 text1"><b><u>Marathi Movies</u></b></h3>
          </div>
<%
Connection con2 = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    con2 = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem",
        "root",
        "Pooja@123"
    );

    Statement stmt = con2.createStatement();
    ResultSet rs2 = stmt.executeQuery("SELECT * FROM marathi_movie_details");
    %>
<div class="container mt-4">
  <div class="row">

<%
while(rs2.next()){
%>

    <div class="col-lg-4 col-xl-3 col-md-6 d-flex justify-content-center align-items-center">
        <div class="card cardclass mt-4">
            <img src="<%= rs2.getString("image") %>" class="movieimg1">

            <div class="card-body">
                <h4><b><%= rs2.getString("title") %></b></h4>
                <p><%= rs2.getString("language") %></p>
                <a href="movie_description.jsp?id=<%= rs2.getInt("id") %>&table=marathi_movie_details" 
                class="btn bg-danger text-white col-12"> Book tickets</a>
            </div>
        </div>
    </div>
<%
    }
    con2.close();
} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>
</div>
</div> 

      <footer class="footer">
        <div class="footer-content">
          <h5 class="text-white">© 2026 by <span class="text-dark">POOJA JEDHE</span> | All Rights Reserved</h5>
        </div>
      </footer>
    

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/owl.carousel.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>      
           
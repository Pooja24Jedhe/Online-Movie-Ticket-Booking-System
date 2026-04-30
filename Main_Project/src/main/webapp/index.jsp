<%@ page import="java.sql.*" %>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="CSS/index.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.theme.default.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
    <title>Home Page</title>
</head>
<body>
    <header>
        <!-- Mobile view - navigation bar-->
        <section class="d-lg-none">
            <div class="d-flex justify-content-between">
               <img src="images/illustration/logo.png" alt="" height="80vh" width="120px" class="">
               <button class="btn btn-danger m-3 mt-4 h-25 align-content-center" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight">&#9776</button>
            </div>            
            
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
            <section class="row justify-content-between">
                <div class="col-3"><img src="images/illustration/logo.png" alt="" height="100px" width="200px"></div>
                <div class="col-4 m-4">
                   <div class="text-center">
                      <a href="main_page.jsp" class="d-flex justify-content-end"><img class="btn" src="images/illustration/logout1.png" height="40vh"></a>
                   </div>
                </div>
            </section>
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
    <main>
        <!-- first section starts here-->
        <section>
             <div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel" data-bs-interval="3000">
             <div class="carousel-indicators">
               <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"></button>
               <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"></button>
               <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"></button>
               <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="3"></button>
               <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="4"></button>
             </div>
             <div class="carousel-inner">
               <div class="carousel-item active">
                 <img src="images/background/fighter_poster.jpeg" class="d-block imgg1" alt="...">
               </div>
               <div class="carousel-item">
                 <img src="images/background/diplomat.jpeg" class="d-block imgg1" alt="...">
               </div>
               <div class="carousel-item">
                 <img src="images/background/ParamSundari1.jpeg" class="d-block imgg1" alt="...">
               </div>
               <div class="carousel-item">
                 <img src="images/background/saiyara.jpeg" class="d-block imgg1" alt="...">
               </div>
               <div class="carousel-item">
                 <img src="images/background/lionking1.png" class="d-block imgg1" alt="...">
               </div>
             </div>
             <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
               <span class="carousel-control-prev-icon"></span>
               <span class="visually-hidden">Previous</span>
             </button>
             <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
               <span class="carousel-control-next-icon"></span>
               <span class="visually-hidden">Next</span>
             </button>
             </div>
        </section>
        <!-- first section ends here -->

        <!-- Second section starts here -->
        
           <!-- English movies section starts here -->
           <div id="english">
             <h3 class="text-center m-5 text1"><b><u>English Movies</u></b></h3>
          </div>

          <div class="container mt-4">
            <div class="row">
                
                <div class="col-12">
                    <div class="owl-carousel">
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

    while(rs.next()){
%>

<div>
    <div class="card cardclass">
        <a href="movie_details.jsp" class="anc text-dark"> 
        <img src="<%= rs.getString("image") %>" class="movieimg1">
        <div class="card-body">
            <h5><%= rs.getString("title") %></h5>
            <p><%= rs.getString("language") %></p>
            <!-- <p>₹<%= rs.getInt("price") %></p> -->
        </div>
        </a>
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
            </div>
            </div>
   
        
    
        <!-- Hindi movies section starts here -->
        <div id="hindi">
             <h3 class="text-center m-5 text1"><b><u>Hindi Movies</u></b></h3>
        </div>
        <div class="container mt-4">
            <div class="row">
                
                <div class="col-12">
                    <div class="owl-carousel">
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

    while(rs1.next()){
%>

<div>
    <div class="card cardclass">
        <a href="movie_details.jsp" class="anc text-dark"> 
        <img src="<%= rs1.getString("image") %>" class="movieimg1">

        <div class="card-body">
            <h5><%= rs1.getString("title") %></h5>
            <p><%= rs1.getString("language") %></p>
            <!-- <p>₹<%= rs1.getInt("price") %></p> -->
        </div>
        </a>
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
            </div>
            </div>
  
          <!-- Marathi movies section starts here -->
          <div id="marathi">
             <h3 class="text-center m-5 text1"><b><u>Marathi Movies</u></b></h3>
          </div>  
           <div class="container mt-4">
            <div class="row">
                
                <div class="col-12">
                    <div class="owl-carousel">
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

    while(rs2.next()){
%>

<div>
    <div class="card cardclass">
        <a href="movie_details.jsp" class="anc text-dark"> 
        <img src="<%= rs2.getString("image") %>" class="movieimg1">

        <div class="card-body">
            <h5><%= rs2.getString("title") %></h5>
            <p><%= rs2.getString("language") %></p>
            <!-- <p>₹<%= rs2.getInt("price") %></p> -->
        </div>
        </a>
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
            </div>
            </div>
      <!-- Second section ends here -->     

        <!-- Third section starts here -->
        <div class="bgcolclass p-2 my-5">
              <h1 class="m-4 text1 text-center">Upcoming Shows</h1>
        </div>
        <div class="container mt-4">
            <div class="row">
                
                <div class="col-12">
                    <div class="owl-carousel">
                    <%
Connection con3 = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    con3 = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem",
        "root",
        "Pooja@123"
    );

    Statement stmt = con3.createStatement();
    ResultSet rs3 = stmt.executeQuery("SELECT * FROM upcoming_movie_details");

    while(rs3.next()){
%>

<div>
    <div class="card cardclass">
        <a href="movie_details.jsp" class="anc text-dark"> 
        <img src="<%= rs3.getString("image") %>" class="movieimg1">

        <div class="card-body">
            <h5><%= rs3.getString("title") %></h5>
            <p><%= rs3.getString("language") %></p>
        
        </div>
        </a>
    </div>
</div>

<%
    }
    con3.close();
} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>

</div>
</div>                   
            </div>
            </div>
        
        
       
        <!-- Third section ends here -->
    </main>
   
<footer class="footer">
  <div class="footer-content">
    <h5 class="text-dark">© 2026 by <span class="text-white">POOJA JEDHE</span> | All Rights Reserved</h5>
  </div>
</footer>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/owl.carousel.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>
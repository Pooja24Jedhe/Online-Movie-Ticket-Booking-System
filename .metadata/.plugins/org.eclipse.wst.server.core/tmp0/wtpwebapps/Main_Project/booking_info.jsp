<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Booking Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">    
    <style>
        body { background-color: #f5f5f5; }
        .card { border-radius: 15px; }
    </style>
</head>

<body>

<%
String url = "jdbc:mysql://localhost:3306/mtbsystem";
String user = "root";
String pass = "Pooja@123";

Connection con = null;
PreparedStatement ps = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(url, user, pass);

    String deleteId = request.getParameter("delete");

    if (deleteId != null) {
        ps = con.prepareStatement("DELETE FROM booking_details WHERE id=?");
        ps.setInt(1, Integer.parseInt(deleteId));
        ps.executeUpdate();
    }

} catch (Exception e) {
    out.println(e);
}
%>
 <!-- Mobile view - navigation bar-->
        <section class="bg-white text-white p-3 d-lg-none">
            <div class="d-flex justify-content-between">
               <img src="images/illustration/logo.png" alt="" height="80vh" width="120px" class="">
               <button class="btn btn-danger m-3 mt-4 h-25 align-content-center" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight">&#9776</button>
            </div>            
            
            <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasRight">
              <div class="offcanvas-header d-flex justify-content-between">                
                 <img src="images/illustration/logo.png" alt="img1" height="80vh" width="120px">
                 <button type="button" class="btn btn-danger h-50" data-bs-dismiss="offcanvas"><i class="fa-solid fa-xmark text-white pb-2"></i></button>
              </div>
              <div class="bg-secondary text-white p-3 d-lg-none h-100">
                 <h3 class="text-info">Admin Dashboard</h3>
                 <hr class="border border-3 border-black">
                 <a href="admin_dashboard.jsp" class="text-white d-block mb-2 fs-4" style="text-decoration:none;">User Details</a>
                 <hr>
                 <a href="movie_info.jsp" class="text-white d-block mb-2 fs-4" style="text-decoration:none;">Movie Details</a>
                 <hr>
                 <a href="theater_details.jsp" class="text-white d-block fs-4" style="text-decoration:none;">Theater Details</a>
                 <hr>
                 <a href="booking_info.jsp" class="text-white d-block fs-4" style="text-decoration:none;">Booking Details</a>
                 <hr>
                 <a href="main_page.jsp" class="text-white d-block fs-4" style="text-decoration:none;">Logout</a>
                 <hr>
             </div>
              
            </div>
        </section>
        
        
<div class="d-flex">
    <!-- SIDEBAR - desktop View-->
    <div class="bg-secondary text-white p-3 d-none d-lg-block" style="width:25%; height:200vh;" >
        <h3 class="text-info">Admin Dashboard</h3>
        <hr class="border border-3 border-black">
        <a href="admin_dashboard.jsp" class="text-white d-block mb-2 fs-4" style="text-decoration:none;">User Details</a>
        <hr>
        <a href="movie_info.jsp" class="text-white d-block mb-2 fs-4" style="text-decoration:none;">Movie Details</a>
        <hr>
        <a href="theater_details.jsp" class="text-white d-block fs-4" style="text-decoration:none;">Theater Details</a>
        <hr>
        <a href="booking_info.jsp" class="text-white d-block fs-4" style="text-decoration:none;">Booking Details</a>
        <hr>
        <a href="main_page.jsp" class="text-white d-block fs-4" style="text-decoration:none;">Logout</a>
        <hr>
    </div>

    <!-- MAIN CONTENT -->
    <div class="container-fluid p-4">

        <h2 class="mb-4">Booking Details</h2>

        <!-- TABLE -->

            <table class="table table-bordered mt-3 table-striped border border-2 border-dark">
                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>User</th>
                    <th>Email</th>
                    <th>Movie</th>
                    <th>Language</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Seats</th>
                    <th>Theater</th>
                    <th>City</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>
                </thead>

                <tbody>
                <%
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM booking_details ORDER BY id DESC");

                while (rs.next()) {
                %>

                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("username") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("title") %></td>
                    <td><%= rs.getString("language") %></td>
                    <td><%= rs.getString("date") %></td>
                    <td><%= rs.getString("time") %></td>
                    <td><%= rs.getString("seats") %></td>
                    <td><%= rs.getString("theater") %></td>
                    <td><%= rs.getString("city") %></td>
                    <td>₹<%= rs.getInt("total") %></td>

                    <td>
                        <!-- DELETE -->
                        <form method="post" style="display:inline;">
                            <input type="hidden" name="delete" value="<%=rs.getInt("id")%>">
                            <button class="btn btn-danger btn-sm"
                                onclick="return confirm('Delete booking?')">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>

                <% } %>
                </tbody>

            </table>
        </div>

    </div>

</div>



 <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
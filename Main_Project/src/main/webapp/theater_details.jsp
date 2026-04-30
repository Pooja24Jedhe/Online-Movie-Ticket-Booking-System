<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Theater Details</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
</head>
<body>
<%@ page import="java.sql.*" %>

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

    String name = request.getParameter("name");
    String city = request.getParameter("city");
    String showTimes = request.getParameter("showTimes"); 
    
    if (deleteId != null) {
        ps = con.prepareStatement("DELETE FROM shows WHERE theater_id=?");
        ps.setInt(1, Integer.parseInt(deleteId));
        ps.executeUpdate();

        ps = con.prepareStatement("DELETE FROM theaters WHERE id=?");
        ps.setInt(1, Integer.parseInt(deleteId));
        ps.executeUpdate();
    }
    else if (name != null && city != null && showTimes != null &&
            !name.isEmpty() && !city.isEmpty()) {

        ps = con.prepareStatement(
            "INSERT INTO theaters(name, city) VALUES(?,?)",
            Statement.RETURN_GENERATED_KEYS
        );

        ps.setString(1, name);
        ps.setString(2, city);
        ps.executeUpdate();

        ResultSet rsKey = ps.getGeneratedKeys();
        int theaterId = 0;
        if (rsKey.next()) {
            theaterId = rsKey.getInt(1);
        }

        String[] times = showTimes.split(",");

        for (String t : times) {
            ps = con.prepareStatement(
                "INSERT INTO shows(theater_id, show_time) VALUES(?,?)"
            );
            ps.setInt(1, theaterId);
            ps.setString(2, t.trim());
            ps.executeUpdate();
        }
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
 <!-- SIDEBAR -->
    <div class="bg-secondary text-white p-3 d-none d-lg-block" style="width:25%;">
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
    <!-- Main -->
<div class="container-fluid p-4">
<div class="card p-4 mb-4 shadow">
   
    <h4>Add Theater</h4>

    <form method="post">
        <input type="text" name="name" placeholder="Theater Name" class="form-control mb-2" required>

        <input type="text" name="city" placeholder="City" class="form-control mb-2" required>

        <input type="text" name="showTimes"
            placeholder="Show Times (comma separated e.g. 10:00 AM,1:00 PM,5:00 PM)"
            class="form-control mb-2" required>

        <button class="btn btn-success">Add Theater</button>
    </form>
</div>
<div class="card p-4 shadow">
    <h4>Theater List</h4>

    <table class="table table-bordered mt-3">
        <tr>
            <th>ID</th>
            <th>Theater</th>
            <th>City</th>
            <th>Show Timings</th>
            <th>Action</th>
        </tr>

<%
Statement stmt = con.createStatement();

ResultSet rs = stmt.executeQuery(
    "SELECT t.id, t.name, t.city, " +
    "GROUP_CONCAT(s.show_time) AS timings " +
    "FROM theaters t " +
    "LEFT JOIN shows s ON t.id = s.theater_id " +
    "GROUP BY t.id"
);

while (rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("city") %></td>
    <td><%= rs.getString("timings") %></td>

    <td>
        <form method="post">
            <input type="hidden" name="delete" value="<%= rs.getInt("id") %>">
            <button class="btn btn-danger btn-sm"
                onclick="return confirm('Delete theater?')">
                Delete
            </button>
        </form>
    </td>
</tr>

<% } %>

    </table>
</div>
</div>
</div>


 <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
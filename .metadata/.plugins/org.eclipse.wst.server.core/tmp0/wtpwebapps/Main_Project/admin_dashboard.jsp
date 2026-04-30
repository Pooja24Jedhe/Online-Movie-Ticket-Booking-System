<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>user details</title>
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
        String editId = request.getParameter("edit");

        String rno = request.getParameter("rno");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (deleteId != null) {
            ps = con.prepareStatement("DELETE FROM registration_information WHERE rno=?");
            ps.setInt(1, Integer.parseInt(deleteId));
            ps.executeUpdate();
        }

    }
        catch (Exception e) {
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
    <div class="bg-secondary text-white p-3 d-none d-lg-block" style="width:25%; height:100vh">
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

        <h2 class="mb-4">User Details</h2>
        <div class="card p-4 shadow">
            <h4>User List</h4>

            <table class="table table-bordered mt-3">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>Action</th>
                </tr>

                <%
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM registration_information");

                    while (rs.next()) {
                %>

                <tr>
                    <td><%= rs.getInt("rno") %></td>
                    <td><%= rs.getString("fullname") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("password") %></td>

                    <td>
               

                        <!-- DELETE -->
                        <form method="post" style="display:inline;">
                            <input type="hidden" name="delete" value="<%=rs.getInt("rno")%>">
                            <button class="btn btn-danger btn-sm"
                                onclick="return confirm('Delete user?')">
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
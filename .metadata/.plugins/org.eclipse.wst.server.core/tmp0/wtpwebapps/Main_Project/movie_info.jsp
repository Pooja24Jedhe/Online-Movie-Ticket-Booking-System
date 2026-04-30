<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Details</title>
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
    String deleteLang = request.getParameter("lang");

    String title = request.getParameter("title");
    String description = request.getParameter("description");
    String language = request.getParameter("language");
    String price = request.getParameter("price");
    String image = request.getParameter("image");

    String table = "";

    // decide table
    if ("English".equalsIgnoreCase(language)) {
        table = "english_movie_details";
    } else if ("Hindi".equalsIgnoreCase(language)) {
        table = "hindi_movie_details";
    } else if ("Marathi".equalsIgnoreCase(language)) {
        table = "marathi_movie_details";
    }

    // DELETE
    if (deleteId != null && deleteLang != null) {

        if (deleteLang.equals("English")) table = "english_movie_details";
        else if (deleteLang.equals("Hindi")) table = "hindi_movie_details";
        else if (deleteLang.equals("Marathi")) table = "marathi_movie_details";

        ps = con.prepareStatement("DELETE FROM " + table + " WHERE id=?");
        ps.setInt(1, Integer.parseInt(deleteId));
        ps.executeUpdate();
    }

    // INSERT
    else if (title != null && description != null && language != null && price != null && image != null &&
            !title.isEmpty() && !language.isEmpty()) {

        ps = con.prepareStatement(
            "INSERT INTO " + table + " (title, description, language, price, image) VALUES (?,?,?,?,?)"
        );

        ps.setString(1, title);
        ps.setString(2, description);
        ps.setString(3, language);
        ps.setInt(4, Integer.parseInt(price));
        ps.setString(5, image);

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

    <!-- MAIN -->
    <div class="container-fluid p-4">

        <h2>Movie Details</h2>

        <form method="post">
    <input type="text" name="title" placeholder="Movie Title" class="form-control mb-2" required>

    <textarea name="description" placeholder="Description" class="form-control mb-2" required></textarea>

    <select name="language" class="form-control mb-2" required>
        <option value="">Select Language</option>
        <option>English</option>
        <option>Hindi</option>
        <option>Marathi</option>
    </select>

    <input type="number" name="price" placeholder="Ticket Price" class="form-control mb-2" required>

    <input type="text" name="image" placeholder="Image Path (e.g. images/movie.jpg)" class="form-control mb-2" required>

    <button class="btn btn-success mb-5">Add Movie</button>
</form>

        <!-- MOVIE LIST -->
        <div class="card p-4 shadow">
            <h4>Movie List</h4>

            <table class="table table-bordered mt-3">
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Language</th>
                    <th>Price</th>
                    <th>Image</th>
                    <th>Action</th>
                </tr>

                <%
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(
                	    "SELECT id, title, description, language, price, image FROM english_movie_details " +
                	    "UNION ALL " +
                	    "SELECT id, title, description, language, price, image FROM hindi_movie_details " +
                	    "UNION ALL " +
                	    "SELECT id, title, description, language, price, image FROM marathi_movie_details"
                	);
                while (rs.next()) {
                %>

                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("title") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td><%= rs.getString("language") %></td>
                    <td>₹<%= rs.getInt("price") %></td>
                    <td><img src="<%= rs.getString("image") %>" width="60" height="80"></td>
                    <td>
                       <form method="post" style="display:inline;">
                           <input type="hidden" name="delete" value="<%=rs.getInt("id")%>">
                           <input type="hidden" name="lang" value="<%=rs.getString("language")%>">
                           <button class="btn btn-danger btn-sm" onclick="return confirm('Delete movie?')">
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
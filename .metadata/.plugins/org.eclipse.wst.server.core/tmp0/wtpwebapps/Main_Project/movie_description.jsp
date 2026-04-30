<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Description</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<style>
	.movie-img
	{	
		height:60vh;
	}
	.desc
	{
		font-size:15px;
	}
	.button
	{
		padding:5%;
	}
	@media(min-width:768px)
	{
		.desc
		{
			font-size:18px;
		}
	}
	@media(min-width:992px)
	{
		.desc
		{
			font-size:22px;
		}
		.button
		{
			
			padding-top:2%;
			padding-bottom:2%;
	 	}
	}
	
</style>
<body class="bg-light">

<%
String id = request.getParameter("id");
String table = request.getParameter("table");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

if(table == null || 
!(table.equals("english_movie_details") || 
  table.equals("hindi_movie_details") || 
  table.equals("marathi_movie_details"))) {

 out.println("Invalid table");
 return;
}

String title="", lang="", desc="", img="";
int price = 0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123"
    );

    ps = con.prepareStatement("SELECT * FROM " + table + " WHERE id=?");
    ps.setInt(1, Integer.parseInt(id));

    rs = ps.executeQuery();

    if(rs.next()){
        title = rs.getString("title");
        lang = rs.getString("language");
        desc = rs.getString("description");
        img = rs.getString("image");
        price = rs.getInt("price");
    }

} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>
<section class=" mt-3 p-2 m-3">
  	<div class="container mt-5">
    <div class="row align-items-center">

        <div class="col-md-5 text-center">
            <img src="<%= img %>" class="img-fluid movie-img">
        </div>

        <div class="col-md-7 mt-2">
            <h2 class="fw-bold text-danger"><%= title %></h2>
            <h4 class="mt-4 text-warning">About Movie</h4>
            <p class="text-muted desc"><%= desc %></p>
				
            <h5 class="mt-3"><%= lang %></h5>
            <h5 class="text-success">Ticket Price Per Person: ₹<%= price %> </h5>

            <div class="mt-4 d-flex gap-3">
                <a href="pune.jsp?title=<%= java.net.URLEncoder.encode(title, "UTF-8") %>
                    &language=<%= java.net.URLEncoder.encode(lang, "UTF-8") %>
                    &price=<%= java.net.URLEncoder.encode(String.valueOf(price), "UTF-8") %>" 
                    class="btn btn-danger button fw-bold col-6">
                    Book Ticket
                </a>
                <a href="movie_details.jsp" class="btn btn-primary button fw-bold col-6">Back</a>	
            </div>
        </div>
    </div>
</div>  
</section>

 <script src="js/script.js"></script>
 <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
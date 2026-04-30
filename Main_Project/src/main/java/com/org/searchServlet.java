package com.org;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/searchServlet")
public class searchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String movie = request.getParameter("movie");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123"
            );

            PreparedStatement ps = con.prepareStatement(
            	    "SELECT title, language, price FROM english_movie_details WHERE title LIKE ? " +
            	    "UNION " +
            	    "SELECT title, language, price FROM hindi_movie_details WHERE title LIKE ? " +
            	    "UNION " +
            	    "SELECT title, language, price FROM marathi_movie_details WHERE title LIKE ?"
            	);

            ps.setString(1, "%" + movie + "%");
            ps.setString(2, "%" + movie + "%");
            ps.setString(3, "%" + movie + "%");

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                response.sendRedirect("movie_details.jsp?title="
                        + java.net.URLEncoder.encode(rs.getString("title"), "UTF-8")
                        + "&language=" + java.net.URLEncoder.encode(rs.getString("language"), "UTF-8")
                        + "&price=" + rs.getString("price"));

            } else {
                response.getWriter().println("<script>");
                response.getWriter().println("alert('Movie not found');");
                response.getWriter().println("window.location='index.jsp';");
                response.getWriter().println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
} 
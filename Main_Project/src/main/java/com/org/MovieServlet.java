package com.org;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/MovieServlet")
public class MovieServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) {

        String action = request.getParameter("action");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123"
            );

            // ✅ ADD MOVIE
            if (action == null) {

                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO movie_details(title,description,language,price,image) VALUES(?,?,?,?,?)"
                );

                ps.setString(1, request.getParameter("title"));
                ps.setString(2, request.getParameter("desc"));
                ps.setString(3, request.getParameter("lang"));
                ps.setInt(4, Integer.parseInt(request.getParameter("price")));
                ps.setString(5, request.getParameter("img"));

                ps.executeUpdate();
            }

            // ✅ DELETE MOVIE
            if ("delete".equals(action)) {
                PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM movie_details WHERE id=?"
                );
                ps.setInt(1, Integer.parseInt(request.getParameter("id")));
                ps.executeUpdate();
            }

            response.sendRedirect("admin_movies.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
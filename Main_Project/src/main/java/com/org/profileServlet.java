package com.org;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/profileServlet")
public class profileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String password = request.getParameter("password");

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/mtbsystem","root","Pooja@123"
            );

            PreparedStatement ps = con.prepareStatement(
                "UPDATE registration_information SET fullname=?, password=? WHERE email=?"
            );

            ps.setString(1, fullname);
            ps.setString(2, password);
            ps.setString(3, email);

            ps.executeUpdate();

            // update session also
            session.setAttribute("username", fullname);

            response.getWriter().println("<script>");
            response.getWriter().println("alert('Profile Updated Successfully');");
            response.getWriter().println("window.location='profile.jsp';");
            response.getWriter().println("</script>");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}
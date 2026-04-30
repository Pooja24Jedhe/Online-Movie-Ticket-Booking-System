package com.org;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
@WebServlet("/loginServlet")
public class loginServlet extends HttpServlet {

	   protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

 
		    String email = request.getParameter("email");
	        String password = request.getParameter("pass");
	        PrintWriter out = response.getWriter();        
	   
	        try {	           
	            Class.forName("com.mysql.cj.jdbc.Driver");	            
	            Connection con = DriverManager.getConnection(
	                    "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123");	            
	            PreparedStatement ps = con.prepareStatement(
	            	    "SELECT * FROM registration_information WHERE email=? AND password=?"
	            	);
	            	ps.setString(1, email);
	            	ps.setString(2, password);

	            	ResultSet rs = ps.executeQuery();
	            	
	            	if (rs.next()) {

	            		String fullname = rs.getString("fullname");
	            		
	            	    HttpSession session = request.getSession();
	            	    session.setAttribute("username", fullname);
	            	    session.setAttribute("email", email);
	            	    
                    out.println("<script>");
	                out.println("alert('Login successfully');");
	                out.println("window.location='index.jsp';");
	                out.println("</script>");
	            } else {
				    out.println("<script>");
				    out.println("alert('Email or Password does not match.');");
				    out.println("window.location='login.jsp';");
				    out.println("</script>");
	            }            
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	}



package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/registerServlet")
public class registerServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String fullname = req.getParameter("fullname");
		String email = req.getParameter("email");
		String password = req.getParameter("password");	
		String cpass = req.getParameter("cpass");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mtbsystem","root","Pooja@123");
				if(password.equals(cpass)) {
				String sql="insert into registration_information(fullname,email,password) values(?,?,?)";
				PreparedStatement pr =con.prepareStatement(sql);
		
				pr.setString(1, fullname);
				pr.setString(2, email);
				pr.setString(3, password);
				pr.executeUpdate();
				PrintWriter out = resp.getWriter();
				
				}else {
					PrintWriter out = resp.getWriter();
				    out.println("<script>");
				    out.println("alert('Passwords do not match');");
				    out.println("window.location='register.jsp';");
				    out.println("</script>");
				}	
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}		
		resp.setContentType("text/html");
		PrintWriter out = resp.getWriter();
		out.println("<script>");
		out.println("alert('Registered successfully');");
		out.println("window.location='login.jsp' ;");
		out.println("</script>");	
  }
}

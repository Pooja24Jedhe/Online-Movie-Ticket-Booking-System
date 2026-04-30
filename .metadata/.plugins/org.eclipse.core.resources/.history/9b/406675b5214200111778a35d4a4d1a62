package com.org;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/Admin_LoginServlet")
public class Admin_LoginServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String uname = req.getParameter("username");
		String pass = req.getParameter("password");
		PrintWriter out = resp.getWriter();
		if(uname.equals("admin") && pass.equals("admin")) {
			out.println("<script>");
		    out.println("alert('Login successfully');");
		    out.println("window.location='admin_dashboard.jsp';");
		    out.println("</script>");
		}else {
		    out.println("<script>");
		    out.println("alert('Email or Password does not match.');");
		    out.println("window.location='admin_login.jsp';");
		    out.println("</script>");
        }
	}

}

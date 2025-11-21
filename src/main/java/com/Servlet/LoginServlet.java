package com.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAOImpl;
import com.DB.DBConnection;
import com.Util.User;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			
			UserDAOImpl dao = new UserDAOImpl(DBConnection.getConnection());
			
			HttpSession session = request.getSession();
			
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			
			System.out.println(email + " " + password);
			
			if("admin@gmail.com".equals(email) && "admin".equals(password)) {
				
				User us = new User();
				us.setName("Admin");
				session.setAttribute("userobj", us);
				
				response.sendRedirect("AdminHome.jsp");
			} else {
				
				User us = dao.login(email, password);
				if(us != null) {
					
					session.setAttribute("userobj", us);
					response.sendRedirect("index.jsp");
				} else {
					
					session.setAttribute("failedMsg", "Email or Password invalid");
					response.sendRedirect("login.jsp");
				}
				
				response.sendRedirect("home.jsp");
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
	}

}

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


@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			
			String name = request.getParameter("fname");
			String email = request.getParameter("email");
			String phoneNumber = request.getParameter("phoneNumber");
			String password = request.getParameter("password");
			String check = request.getParameter("check");
			
			User us = new User();
			us.setName(name);
			us.setEmail(email);
			us.setPhoneNumber(phoneNumber);
			us.setPassword(password);
			
			HttpSession session = request.getSession();
			
			if(check != null) {
				
				UserDAOImpl dao = new UserDAOImpl(DBConnection.getConnection());
				boolean f = dao.userRegister(us);
				
				if(f==true) {
					
					session.setAttribute("succMsg", "User Registeration Successfully");
					response.sendRedirect("register.jsp");
					//System.out.println("User Register Successfully");
				} else {
					
					session.setAttribute("failMsg", "User register unsuccessful");
					response.sendRedirect("register.jsp");
					//System.out.println("User register unsuccessful");
				}
			} else {
				
				session.setAttribute("failMsg", "Please check terms and condition");
				response.sendRedirect("register.jsp");
				//System.out.println("Please check it");
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
	}

}

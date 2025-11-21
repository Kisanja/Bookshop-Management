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


@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			
			int id = Integer.parseInt(request.getParameter("id"));
			String name = request.getParameter("fname");
			String email = request.getParameter("email");
			String phoneNumber = request.getParameter("phoneNumber");
			String password = request.getParameter("password");
			
			User us = new User();
			us.setId(id);
			us.setName(name);
			us.setEmail(email);
			us.setPhoneNumber(phoneNumber);
			
			UserDAOImpl dao = new UserDAOImpl(DBConnection.getConnection());
			HttpSession session = request.getSession();
			
			boolean f = dao.checkPassword(id, password);
			if(f) {
				
				boolean f2 = dao.updateProfile(us);
				if(f2) {
					
					session.setAttribute("succMsg", "Profile Update Successfully");
					response.sendRedirect("editProfile.jsp");
					
				} else {
					
					session.setAttribute("failMsg", "Profile Update unsuccessful");
					response.sendRedirect("editProfile.jsp");
				}
				
			} else {
				
				session.setAttribute("failMsg", "Your Password is Incorrect");
				response.sendRedirect("editProfile.jsp");
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
	}

}

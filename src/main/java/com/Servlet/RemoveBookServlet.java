package com.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.CartDAOImpl;
import com.DB.DBConnection;


@WebServlet("/RemoveBookServlet")
public class RemoveBookServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int bookId= Integer.parseInt(request.getParameter("bookId"));
		int userId = Integer.parseInt(request.getParameter("userId"));
		CartDAOImpl dao = new CartDAOImpl(DBConnection.getConnection());
		boolean f = dao.deleteBook(bookId,userId);
		
		HttpSession session = request.getSession();
		
		if(f) {
			
			session.setAttribute("succMsg", "Book Removed Cart for Successfully");
			response.sendRedirect("cart.jsp");
		} else {
			
			session.setAttribute("failMsg", "Something went Wrong");
			response.sendRedirect("cart.jsp");
		}
	}

	

}

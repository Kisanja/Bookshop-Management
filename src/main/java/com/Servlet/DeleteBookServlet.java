package com.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;
import com.DB.DBConnection;


@WebServlet("/DeleteBookServlet")
public class DeleteBookServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

 
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			int id = Integer.parseInt(request.getParameter("id"));
			
			BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
			boolean f = dao.deleteBooks(id);
			
			HttpSession session = request.getSession();
			
			if(f) {
				session.setAttribute("succMsg", "Book Delete Successfully");
				response.sendRedirect("allBooks.jsp");
			} else {
				session.setAttribute("failMsg", "Something Went Wrong");
				response.sendRedirect("allBooks.jsp");
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}

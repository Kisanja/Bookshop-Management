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
import com.Util.BookDtls;


@WebServlet("/EditBooksServlet")
public class EditBooksServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			int id = Integer.parseInt(request.getParameter("id"));
			String bookName = request.getParameter("bname");
			String author = request.getParameter("author");
			String price = request.getParameter("price");
			String status = request.getParameter("status");
			
			BookDtls b = new BookDtls();
			b.setBookId(id);
			b.setBookName(bookName);
			b.setAuthor(author);
			b.setPrice(price);
			b.setStatus(status);
			
			BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
			boolean f = dao.updateEditBooks(b);
			
			HttpSession session = request.getSession();
			
			if(f) {
				session.setAttribute("succMsg", "Book Update Successfully");
				response.sendRedirect("allBooks.jsp");
			} else {
				session.setAttribute("failMsg", "Something Went Wrong");
				response.sendRedirect("allBooks.jsp");
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
	}

}

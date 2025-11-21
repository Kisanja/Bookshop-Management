package com.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;
import com.DAO.CartDAOImpl;
import com.DB.DBConnection;
import com.Util.BookDtls;
import com.Util.Cart;


@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			
			int bookId = Integer.parseInt(request.getParameter("bookId"));
			int userId = Integer.parseInt(request.getParameter("userId"));
			
			BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
			BookDtls b = dao.getBookById(bookId);
			
			Cart c = new Cart();
			c.setBookId(bookId);
			c.setUserId(userId);
			c.setBookName(b.getBookName());
			c.setAuthor(b.getAuthor());
			c.setPrice(Double.parseDouble(b.getPrice()));
			c.setTotalPrice(Double.parseDouble(b.getPrice()));
			
			CartDAOImpl dao2 = new CartDAOImpl(DBConnection.getConnection());
			boolean f = dao2.addCart(c);
			
			HttpSession session = request.getSession();
			
			if(f) {
				
				session.setAttribute("addCart", "Book added to the cart succesfully");
				response.sendRedirect("cart.jsp");
				
				
			} else {
				
				session.setAttribute("failCart", "Something went wrong. Please check again");
				response.sendRedirect("newAllBooks.jsp");
				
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

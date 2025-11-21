package com.Servlet;

import java.io.File;
import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.DAO.BookDAOImpl;
import com.DB.DBConnection;
import com.Util.BookDtls;


@WebServlet("/BooksAdd")
@MultipartConfig
public class BooksAdd extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			
			String bookName = request.getParameter("bname");
			String author = request.getParameter("author");
			String price = request.getParameter("price");
			String categories = request.getParameter("categories");
			String status = request.getParameter("status");
			Part part = request.getPart("bimg");
			String fileName = part.getSubmittedFileName();
			
			BookDtls b = new BookDtls(bookName,author,price,categories,status,fileName,"admin");
			System.out.println(b);
			
			BookDAOImpl dao = new BookDAOImpl(DBConnection.getConnection());
			
			boolean f = dao.addBooks(b);
			
			HttpSession session = request.getSession();
			
			if (f) {
				
				String path = getServletContext().getRealPath("")+"images";
				System.out.println(path);
				
				File file = new File(path);
				
				part.write(path+File.separator+fileName);
				
				session.setAttribute("succMsg", "Book Add Sucessfully");
				response.sendRedirect("allBooks.jsp");
			
				response.getWriter().println("<script>alert('Data inserted successfully');</script>");
			} else {
				
				session.setAttribute("failMsg", "Something wrong on server");
				response.sendRedirect("add_books.jsp");
				
			}
			
			
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		
	}

}

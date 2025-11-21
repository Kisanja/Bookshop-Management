package com.Servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.BookOrderImpl;
import com.DAO.CartDAOImpl;
import com.DB.DBConnection;
import com.Util.BookOrder;
import com.Util.Cart;


@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			
			HttpSession session = request.getSession();
			
			int id = Integer.parseInt(request.getParameter("id"));
			String name = request.getParameter("username");
			String email = request.getParameter("email");
			String phoneNumber = request.getParameter("phoneNumber");
			String address1 = request.getParameter("address1");
			String address2 = request.getParameter("address2");
			String city = request.getParameter("city");
			String country = request.getParameter("country");
			String ZIP = request.getParameter("ZIP");
			String paymentType = request.getParameter("paymentType");
			
			String fullAddress = address1 + " ," + address2 + " ," + city + " ," + country + " ," + ZIP;
			//System.out.println(name + " " + email + " " + phoneNumber + " " + fullAddress + " " + paymentType);
			
			CartDAOImpl dao = new CartDAOImpl(DBConnection.getConnection());
			List<Cart> blist = dao.getBookByUser(id);
			
			if(blist.isEmpty()) {
				
				session.setAttribute("failMsg", "Please add books to the Cart");
				response.sendRedirect("cart.jsp");
				
			} else {
				
				BookOrderImpl dao2 = new BookOrderImpl(DBConnection.getConnection());
				
				
				BookOrder o = null;
				
				ArrayList<BookOrder> orderList = new ArrayList<BookOrder>();
				
				Random r = new Random();
				
				for(Cart c : blist) {
					
					o = new BookOrder();
					//System.out.println(c.getBookName() + " " + c.getAuthor() + " " + c.getPrice());
					o.setOrderId("BOOK-ORD-00"+r.nextInt(1000));
					o.setUsername(name);
					o.setEmail(email);
					o.setPhoneNumber(phoneNumber);
					o.setFullAddress(fullAddress);
					o.setBookName(c.getBookName());
					o.setAuthor(c.getAuthor());
					o.setPrice(c.getPrice()+"");
					o.setPaymentType(paymentType);
					orderList.add(o);
					
				}
				
				if("notSelected".equals(paymentType)) {
					
					session.setAttribute("failMsg", "Please Choose a payment Method");
					response.sendRedirect("cart.jsp");
				} else {
					boolean f = dao2.saveOrder(orderList);
					
					if(f) {
						response.sendRedirect("wrong.jsp");
					} else {
						session.setAttribute("failMsg", "Your Order is failed");
						response.sendRedirect("cart.jsp");
					}
					
				}
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
	}

}

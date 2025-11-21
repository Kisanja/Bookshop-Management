package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.Util.BookDtls;
import com.Util.Cart;


public class CartDAOImpl implements CartDAO{
	
	private Connection conn;

	public CartDAOImpl(Connection conn) {
		super();
		this.conn = conn;
	}



	@Override
	public boolean addCart(Cart c) {
		
		boolean f = false;
		try {
			
			String sql = "INSERT INTO cart(bookid,userid,bookname,author,price,totalprice) VALUES(?,?,?,?,?,?)";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, c.getBookId());
			ps.setInt(2, c.getUserId());
			ps.setString(3, c.getBookName());
			ps.setString(4, c.getAuthor());
			ps.setDouble(5, c.getPrice());
			ps.setDouble(6, c.getTotalPrice());
			
			int i = ps.executeUpdate();
			if(i==1) {
				
				f = true;
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		return f;
	}



	@Override
	public List<Cart> getBookByUser(int userId) {
		
		List<Cart> list = new ArrayList<>();
		Cart c = null;
		double totalPrice = 0;
		try {
			
			String sql = "SELECT * FROM cart WHERE userid=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, userId);
			
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				
				c = new Cart();
				c.setCartId(rs.getInt(1));
				c.setBookId(rs.getInt(2));
				c.setUserId(rs.getInt(3));
				c.setBookName(rs.getString(4));
				c.setAuthor(rs.getString(5));
				c.setPrice(rs.getDouble(6));
				
				totalPrice = totalPrice + rs.getDouble(7);
				c.setTotalPrice(totalPrice);
				
				list.add(c);
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		return list;
	}



	@Override
	public boolean deleteBook(int bookId,int userId) {
		
		boolean f = false;

		try {
			String sql = "DELETE FROM cart WHERE bookid=? AND userid=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, bookId);
			ps.setInt(2, userId);
			
			int i = ps.executeUpdate();
			
			if(i==1) {
				f = true;
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		return f;
	}

}

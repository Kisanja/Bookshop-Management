package com.DAO;


import java.util.List;

import com.Util.Cart;

public interface CartDAO {

	public boolean addCart(Cart c);
	public List<Cart> getBookByUser(int userId);
	public boolean deleteBook(int bookId,int userId);
}

package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	private static String url = "jdbc:mysql://localhost:3306/book_shop";
	private static String username = "root";
	private static String password = "kisanja44";
	
	private static Connection con;
	
	public static Connection getConnection() {
		
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection(url, username, password);
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return con;
	}
}

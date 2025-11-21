package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.Util.User;

public class UserDAOImpl implements UserDAO{
	
	private Connection conn;

	public UserDAOImpl(Connection conn) {
		super();
		this.conn = conn;
	}

	@Override
	public boolean userRegister(User us) {
		
		boolean f = false;
		
		try {
			
			String sql = "INSERT INTO user(name,email,phonenumber,password) VALUES(?,?,?,?)";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, us.getName());
			ps.setString(2, us.getEmail());
			ps.setString(3, us.getPhoneNumber());
			ps.setString(4, us.getPassword());
			
			int i = ps.executeUpdate();
			if(i==1) {
				
				f = true;
			} else {
				
				f = false;
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		
		return f;
	}

	@Override
	public User login(String email, String password) {
		
		User us = null;
		
		try {
			
			String sql = "SELECT * FROM user WHERE email=? AND password=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);
			
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				
				us = new User();
				us.setId(rs.getInt(1));
				us.setName(rs.getString(2));
				us.setEmail(rs.getString(3));
				us.setPhoneNumber(rs.getString(4));
				us.setPassword(rs.getString(5));
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		return us;
	}

	@Override
	public boolean checkPassword(int id, String ps) {
		
		boolean f = false;
		
		try {
			
			String sql = "SELECT * FROM user WHERE id=? AND password=?";
			PreparedStatement ps1 = conn.prepareStatement(sql);
			ps1.setInt(1, id);
			ps1.setString(2, ps);
			
			ResultSet rs = ps1.executeQuery();
			while(rs.next()) {
				f = true;
				
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		
		return f;
	}

	@Override
	public boolean updateProfile(User us) {
		
		boolean f = false;
		
		try {
			
			String sql = "UPDATE user SET name=?,email=?,phonenumber=? WHERE id=?";
			
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, us.getName());
			ps.setString(2, us.getEmail());
			ps.setString(3, us.getPhoneNumber());
			ps.setInt(4, us.getId());
		
			int i = ps.executeUpdate();
			if(i==1) {
				
				f = true;
			} else {
				
				f = false;
			}
			
		} catch(Exception e) {
			
			e.printStackTrace();
		}
		
		return f;
		
		
	}

	
}

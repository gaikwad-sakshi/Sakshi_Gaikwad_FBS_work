package com.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.aspect.provider.DBConnection;
import com.bean.User;
import com.dao.UserDAO;

public class UserDAOImpl implements UserDAO{

	
	public boolean registerUser(User user) {
		try {
		Connection con = DBConnection.getConnection();
		PreparedStatement ps = con.prepareStatement("insert into users(name,email,password,role) values(?,?,?,?)");
		
		ps.setString(1, user.getName());
		ps.setString(2, user.getEmail());
		ps.setString(3, user.getPassword());
		ps.setString(4,user.getRole());
		
		return ps.executeUpdate()>0;
	}
		catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	
	public User loginUser(String email, String password) {
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("select*from users where email=? and password =?");
			
			ps.setString(1,email);
			ps.setString(2, password);
			
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				return 
				new User(rs.getInt("id"),rs.getString("name"),rs.getString("email"),rs.getString("password"),rs.getString("role"));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
		
	}

	
	public List<User> getAllUsers() {
		List<User>list = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("select*from users");
			
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				User u = new User();
				
				u.setId(rs.getInt("id"));
				u.setName(rs.getString("name"));
				u.setEmail(rs.getString("email"));
				list.add(u);
				
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}

}

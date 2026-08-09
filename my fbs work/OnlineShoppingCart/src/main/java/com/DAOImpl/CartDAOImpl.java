package com.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.aspect.provider.DBConnection;
import com.bean.Cart;
import com.dao.CartDAO;

public class CartDAOImpl implements CartDAO {

	
	public boolean addToCart(Cart c) {
	    try {
	        Connection con = DBConnection.getConnection();

	        PreparedStatement check = con.prepareStatement(
	                "select * from cart where user_id=? and product_id=?");

	        check.setInt(1, c.getUserId());
	        check.setInt(2, c.getProductId());

	        ResultSet rs = check.executeQuery();

	        if (rs.next()) {

	            PreparedStatement ps = con.prepareStatement(
	                    "update cart set quantity = quantity + ? where user_id=? and product_id=?");

	            ps.setInt(1, c.getQuantity()); // selected quantity
	            ps.setInt(2, c.getUserId());
	            ps.setInt(3, c.getProductId());

	            return ps.executeUpdate() > 0;

	        } else {

	            PreparedStatement ps = con.prepareStatement(
	                    "insert into cart(user_id,product_id,quantity) values(?,?,?)");

	            ps.setInt(1, c.getUserId());
	            ps.setInt(2, c.getProductId());
	            ps.setInt(3, c.getQuantity()); // selected quantity

	            return ps.executeUpdate() > 0;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}

	
	public boolean removeFromCart(int id) {
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("delete from cart where id=?");
			
			ps.setInt(1, id);
			
			return ps.executeUpdate()>0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	
	public List<Cart> getCartByUser(int userId) {
		List<Cart>list = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT c.id, c.product_id, c.quantity, p.name, p.price " +
                    "FROM cart c JOIN products p ON c.product_id = p.id WHERE c.user_id=?");
			
			ps.setInt(1,userId);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
			Cart c = new Cart();
			c.setId(rs.getInt("id"));
			c.setUserId(userId);
			c.setProductId(rs.getInt("product_id"));
			c.setQuantity(rs.getInt("quantity"));
			c.setProductName(rs.getString("name")); 
	        c.setPrice(rs.getDouble("price"));   
			list.add(c);
			
		}
		
	}catch(Exception e) {
		e.printStackTrace();
	}
return list;
}
}

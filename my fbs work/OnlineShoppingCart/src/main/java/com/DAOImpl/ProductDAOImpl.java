package com.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.aspect.provider.DBConnection;
import com.bean.Product;
import com.dao.ProductDAO;

public class ProductDAOImpl implements ProductDAO{

	
	public boolean addProduct(Product p) {
		try {
		Connection con = DBConnection.getConnection();
		// ← image_url ADDED to INSERT
		PreparedStatement ps = con.prepareStatement("insert into products(name,description,price,quantity,image_url) values(?,?,?,?,?)");
		
		ps.setString(1, p.getName());
		ps.setString(2, p.getDescription());
		ps.setDouble(3, p.getPrice());
		ps.setInt(4, p.getQuantity());
		ps.setString(5, p.getImageUrl());   
		
		return ps.executeUpdate()>0;	
	}catch(Exception e) {
		e.printStackTrace();
	}
	return false;
}

	
	public boolean updateProduct(Product p) {
		try {
			Connection con = DBConnection.getConnection();
			// ← image_url ADDED to UPDATE
			PreparedStatement ps = con.prepareStatement("update products set name=?,description=?,price=?,quantity=?,image_url=? where id=?");
			
			ps.setString(1, p.getName());
			ps.setString(2, p.getDescription());
			ps.setDouble(3, p.getPrice());
			ps.setInt(4, p.getQuantity());
			ps.setString(5, p.getImageUrl());   
			ps.setInt(6, p.getId());
			
			return ps.executeUpdate()>0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	
	public boolean deleteProduct(int id) {
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("delete from products where id = ?" );
			
			ps.setInt(1,id);
			
			return ps.executeUpdate() > 0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	
	public List<Product> getAllProducts() {
		List<Product>list = new ArrayList<>();
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("select * from products");
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				Product p = new Product();
				p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description")); 
                p.setPrice(rs.getDouble("price"));
                p.setQuantity(rs.getInt("quantity"));
                p.setImageUrl(rs.getString("image_url"));   
				list.add(p);
				
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}

}

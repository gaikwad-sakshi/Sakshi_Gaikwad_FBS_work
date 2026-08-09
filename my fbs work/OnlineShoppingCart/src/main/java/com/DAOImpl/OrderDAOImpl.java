package com.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.aspect.provider.DBConnection;
import com.bean.Order;
import com.dao.OrderDAO;

public class OrderDAOImpl implements OrderDAO {

    public boolean placeOrder(Order o) {
        try {
            Connection con = DBConnection.getConnection();
            // FIX: was 5 ? for 4 columns
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO orders(user_id, total, status, address) VALUES(?,?,?,?)");
            ps.setInt(1, o.getUserId());
            ps.setDouble(2, o.getTotal());
            ps.setString(3, "Pending");
            ps.setString(4, o.getAddress());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public List<Order> getOrdersByUser(int userId) {
        List<Order> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            // FIX: was "where id=?" — now "where user_id=?"
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM orders WHERE user_id=? ORDER BY id DESC");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setTotal(rs.getDouble("total"));
                o.setStatus(rs.getString("status"));
                o.setAddress(rs.getString("address"));
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            ResultSet rs = con.createStatement().executeQuery(
                "SELECT o.*, u.name as uname, u.email as uemail " +
                "FROM orders o LEFT JOIN users u ON o.user_id = u.id " +
                "ORDER BY o.id DESC");
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setTotal(rs.getDouble("total"));
                o.setStatus(rs.getString("status"));
                o.setAddress(rs.getString("address"));
                o.setUserName(rs.getString("uname"));
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // NEW: update order status by admin
    public boolean updateOrderStatus(int orderId, String status) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE orders SET status=? WHERE id=?");
            ps.setString(1, status);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    // NEW: delete user by admin
    public boolean deleteUser(int userId) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM users WHERE id=?");
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}

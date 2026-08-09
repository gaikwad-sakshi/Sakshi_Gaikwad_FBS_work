package com.dao;

import java.util.List;
import com.bean.Order;

public interface OrderDAO {
    boolean placeOrder(Order o);
    List<Order> getOrdersByUser(int userId);
    List<Order> getAllOrders();
    boolean updateOrderStatus(int orderId, String status); // NEW
    boolean deleteUser(int userId); // NEW
}

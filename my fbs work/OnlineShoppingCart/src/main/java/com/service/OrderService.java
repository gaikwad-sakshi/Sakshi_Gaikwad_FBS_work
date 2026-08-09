package com.service;

import java.util.List;
import com.bean.Order;

public interface OrderService {
    boolean placeOrder(Order o);
    List<Order> getOrdersByUser(int userId);
    List<Order> getAllOrders();
    boolean updateOrderStatus(int orderId, String status);
    boolean deleteUser(int userId);
}

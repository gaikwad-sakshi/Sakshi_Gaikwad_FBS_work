package com.serviceImpl;

import java.util.List;
import com.dao.OrderDAO;
import com.DAOImpl.OrderDAOImpl;
import com.bean.Order;
import com.service.OrderService;

public class OrderServiceImpl implements OrderService {

    OrderDAO dao = new OrderDAOImpl();

    public boolean placeOrder(Order o) {
        // FIX: removed total <= 0 block — was stopping orders
        return dao.placeOrder(o);
    }

    public List<Order> getOrdersByUser(int userId) {
        return dao.getOrdersByUser(userId);
    }

    public List<Order> getAllOrders() {
        return dao.getAllOrders();
    }

    public boolean updateOrderStatus(int orderId, String status) {
        return dao.updateOrderStatus(orderId, status);
    }

    public boolean deleteUser(int userId) {
        return dao.deleteUser(userId);
    }
}

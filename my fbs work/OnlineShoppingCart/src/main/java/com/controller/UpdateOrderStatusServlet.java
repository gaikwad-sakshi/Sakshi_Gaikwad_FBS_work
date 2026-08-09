package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.serviceImpl.OrderServiceImpl;

@WebServlet("/UpdateOrderStatusServlet")
public class UpdateOrderStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Admin session check
        String admin = (String) req.getSession().getAttribute("adminEmail");
        if (admin == null) { res.sendRedirect("adminLogin.jsp"); return; }

        int orderId   = Integer.parseInt(req.getParameter("orderId"));
        String status = req.getParameter("status");

        new OrderServiceImpl().updateOrderStatus(orderId, status);
        res.sendRedirect("ViewOrdersServlet");
    }
}

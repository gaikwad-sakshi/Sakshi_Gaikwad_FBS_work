package com.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

import com.bean.Order;
import com.bean.Payment;
import com.bean.User;
import com.serviceImpl.OrderServiceImpl;
import com.serviceImpl.PaymentServiceImpl;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        // Read card details
        String cardno   = req.getParameter("cardno");
        String expiry   = req.getParameter("expiry");
        String cvv      = req.getParameter("cvv");
        String amountStr = req.getParameter("amount");

        // FIX: read total from session — not from user input
        String totalStr = (String) session.getAttribute("orderTotal");
        if (totalStr == null || totalStr.isEmpty()) totalStr = amountStr;
        double amount = 0;
        try { amount = Double.parseDouble(totalStr); } catch (Exception e) {}

        String address  = (String) session.getAttribute("orderAddress");
        String payMethod = req.getParameter("payMethod");
        if (payMethod == null) payMethod = "Card";

        // 1. Save payment record
        Payment p = new Payment();
        p.setUserId(user.getId());
        // Remove spaces from card number before saving
        p.setCardNo(cardno != null ? cardno.replace(" ", "") : "");
        p.setCvv(cvv);
        p.setExpiry(expiry);
        p.setAmount(amount);

        PaymentServiceImpl ps = new PaymentServiceImpl();
        ps.makePayment(p);

        // 2. Save order record
        Order o = new Order();
        o.setUserId(user.getId());
        o.setTotal(amount);
        o.setStatus("Pending");
        o.setAddress(address != null ? address : "");

        OrderServiceImpl os = new OrderServiceImpl();
        os.placeOrder(o);

        // 3. Clear cart from DB
        try {
            java.sql.Connection con = com.aspect.provider.DBConnection.getConnection();
            java.sql.PreparedStatement clearCart = con.prepareStatement(
                "DELETE FROM cart WHERE user_id=?");
            clearCart.setInt(1, user.getId());
            clearCart.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }

        // 4. Clear session order data
        session.removeAttribute("orderTotal");
        session.removeAttribute("orderAddress");
        session.removeAttribute("orderName");

        res.sendRedirect("confirmation.jsp");
    }
}

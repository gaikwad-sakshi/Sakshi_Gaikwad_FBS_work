package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Read delivery details from form
        String fullName = req.getParameter("fullName");
        String phone    = req.getParameter("phone");
        String email    = req.getParameter("email");
        String address  = req.getParameter("address");
        String city     = req.getParameter("city");
        String pincode  = req.getParameter("pincode");

        // Build full address string
        String fullAddress = address + ", " + city + " - " + pincode;

        // Save delivery details in session
        HttpSession session = req.getSession();
        session.setAttribute("orderName",    fullName);
        session.setAttribute("orderPhone",   phone);
        session.setAttribute("orderEmail",   email);
        session.setAttribute("orderAddress", fullAddress);

        // Total was already saved in session by cart.jsp
        // Just redirect to payment page
        res.sendRedirect("payment.jsp");
    }
}

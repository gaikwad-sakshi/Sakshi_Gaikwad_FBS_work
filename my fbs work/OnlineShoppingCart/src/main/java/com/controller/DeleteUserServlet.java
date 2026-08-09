package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.serviceImpl.OrderServiceImpl;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String admin = (String) req.getSession().getAttribute("adminEmail");
        if (admin == null) { res.sendRedirect("adminLogin.jsp"); return; }

        int userId = Integer.parseInt(req.getParameter("id"));
        new OrderServiceImpl().deleteUser(userId);
        res.sendRedirect("ViewUsersServlet");
    }
}

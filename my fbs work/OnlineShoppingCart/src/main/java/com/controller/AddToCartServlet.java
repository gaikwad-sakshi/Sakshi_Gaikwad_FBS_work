package com.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.bean.Cart;
import com.bean.User;
import com.serviceImpl.CartServiceImpl;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int pid = Integer.parseInt(req.getParameter("id"));

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null){
            res.sendRedirect("login.jsp");
            return;
        }

        Cart c = new Cart();
        c.setUserId(user.getId());
        c.setProductId(pid);
        int qty = Integer.parseInt(req.getParameter("quantity"));
        c.setQuantity(qty);

        CartServiceImpl cs = new CartServiceImpl();
        cs.addToCart(c);   

        res.sendRedirect("CartServlet"); 
    }
}
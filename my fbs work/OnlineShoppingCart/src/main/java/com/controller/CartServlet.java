package com.controller;

import java.io.IOException;
import java.util.List;

import com.bean.Cart;
import com.bean.User;
import com.serviceImpl.CartServiceImpl;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        CartServiceImpl cs = new CartServiceImpl();
        List<Cart> list = cs.getCartByUser(user.getId());

        req.setAttribute("cartlist", list);

        RequestDispatcher rd = req.getRequestDispatcher("cart.jsp");
        rd.forward(req, res);
    }
}
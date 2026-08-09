package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.serviceImpl.CartServiceImpl;


@WebServlet("/RemoveCartServlet")
public class RemoveCartServlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		int  cartId = Integer.parseInt(req.getParameter("id"));
		
		CartServiceImpl cs = new CartServiceImpl();
		cs.removeFromCart(cartId);
		
		res.sendRedirect("ViewCartServlet");
		
	}

	
	

}

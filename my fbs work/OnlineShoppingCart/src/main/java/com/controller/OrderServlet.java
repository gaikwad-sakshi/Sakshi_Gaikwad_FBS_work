package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.bean.Order;
import com.bean.User;
import com.serviceImpl.OrderServiceImpl;


@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
	
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		
		double total = Double.parseDouble(req.getParameter("total"));
		
		Order o = new Order();
		o.setUserId(user.getId());
		o.setTotal(total);
		o.setStatus("pending");

		
		OrderServiceImpl os = new OrderServiceImpl();
		os.placeOrder(o);
		
		res.sendRedirect("payment.jsp");
		
		
	}

}

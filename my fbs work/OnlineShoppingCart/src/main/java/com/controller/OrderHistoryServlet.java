package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.bean.Order;
import com.bean.User;
import com.serviceImpl.OrderServiceImpl;


@WebServlet("/OrderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		
		OrderServiceImpl os = new OrderServiceImpl();
		List<Order>list = os.getOrdersByUser(user.getId());
		
		req.setAttribute("olist", list);
		RequestDispatcher rd = req.getRequestDispatcher("orderHistory.jsp");
		rd.forward(req, res);
	}

	

}

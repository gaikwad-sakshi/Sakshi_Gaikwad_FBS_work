package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.bean.Order;
import com.serviceImpl.OrderServiceImpl;


@WebServlet("/ViewOrdersServlet")
public class ViewOrdersServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		OrderServiceImpl os = new OrderServiceImpl();
		List<Order>list = os.getAllOrders();
		
		req.setAttribute("olist",list);
		
		RequestDispatcher rd = req.getRequestDispatcher("viewOrders.jsp");
		rd.forward(req, res);
	}

	
	

}

package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.bean.Product;
import com.serviceImpl.ProductServiceImpl;


@WebServlet("/ProductListServlet")
public class ProductListServlet extends HttpServlet {
	 protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		ProductServiceImpl ps = new ProductServiceImpl();
		List<Product>list = ps.getAllProducts();
		
		req.setAttribute("plist", list);
		RequestDispatcher rd = req.getRequestDispatcher("products.jsp");
		rd.forward(req,res);
		 
		
	}

	

}

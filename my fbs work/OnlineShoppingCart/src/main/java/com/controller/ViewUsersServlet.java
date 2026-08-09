package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.bean.User;
import com.serviceImpl.UserServiceImpl;


@WebServlet("/ViewUsersServlet")
public class ViewUsersServlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		UserServiceImpl us = new UserServiceImpl();
		List<User>list = us.getAllUser();
		
		req.setAttribute("ulist",list);
		
		RequestDispatcher rd = req.getRequestDispatcher("viewUsers.jsp");
		rd.forward(req, res);
	}

	
	

}

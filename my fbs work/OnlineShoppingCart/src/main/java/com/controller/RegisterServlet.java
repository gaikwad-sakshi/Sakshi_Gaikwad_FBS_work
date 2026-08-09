package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.bean.User;
import com.serviceImpl.UserServiceImpl;


@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	
		User u = new User();
		u.setName(req.getParameter("name"));
		u.setEmail(req.getParameter("email"));;
		u.setPassword(req.getParameter("password"));
		u.setRole("customer");
		
		UserServiceImpl us = new UserServiceImpl();
		us.registerUser(u);
		res.sendRedirect("login.jsp");
		}
}

package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.bean.User;
import com.serviceImpl.UserServiceImpl;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
   protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		
		UserServiceImpl us = new UserServiceImpl();
		User u = us.loginUser(email, password);

		if(u != null){
		    HttpSession session = req.getSession();
		    session.setAttribute("user", u);   

		    res.sendRedirect("ViewProductsServlet");
		}else{
		    res.sendRedirect("admin.jsp");
		}

}
}

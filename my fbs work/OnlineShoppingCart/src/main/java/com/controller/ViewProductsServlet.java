package com.controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.bean.Product;
import com.serviceImpl.ProductServiceImpl;

@WebServlet("/ViewProductsServlet")
public class ViewProductsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        ProductServiceImpl ps = new ProductServiceImpl();
        List<Product> list = ps.getAllProducts();

        req.setAttribute("plist", list);

        // BUG FIX: was forwarding to "products.jsp" (customer page!)
        // Now correctly forwards to "viewProducts.jsp" (admin page)
        String source = req.getParameter("source");
        if ("admin".equals(source) || req.getHeader("Referer") != null && req.getHeader("Referer").contains("admin")) {
            req.getRequestDispatcher("viewProducts.jsp").forward(req, res);
        } else {
            // check session — if admin, go to admin view
            String adminEmail = (String) req.getSession().getAttribute("adminEmail");
            if (adminEmail != null) {
                req.getRequestDispatcher("viewProducts.jsp").forward(req, res);
            } else {
                req.getRequestDispatcher("products.jsp").forward(req, res);
            }
        }
    }
}

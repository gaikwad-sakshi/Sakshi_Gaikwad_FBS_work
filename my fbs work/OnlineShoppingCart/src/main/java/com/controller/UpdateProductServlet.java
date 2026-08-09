package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.bean.Product;
import com.serviceImpl.ProductServiceImpl;

@WebServlet("/UpdateProductServlet")
public class UpdateProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        Product p = new Product();
        p.setId(Integer.parseInt(req.getParameter("id")));
        p.setName(req.getParameter("name"));
        // BUG FIX: was "discription" (typo) — fixed to "description"
        p.setDescription(req.getParameter("description"));
        p.setPrice(Double.parseDouble(req.getParameter("price")));
        p.setQuantity(Integer.parseInt(req.getParameter("quantity")));
        p.setImageUrl(req.getParameter("imageUrl")); // keep existing image

        ProductServiceImpl ps = new ProductServiceImpl();
        ps.updateProduct(p);

        // redirect back to product list after update
        res.sendRedirect("ViewProductsServlet");
    }
}

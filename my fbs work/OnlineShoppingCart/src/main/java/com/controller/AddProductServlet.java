package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import com.bean.Product;
import com.serviceImpl.ProductServiceImpl;

@WebServlet("/AddProductServlet")
@MultipartConfig
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
            String name        = req.getParameter("name");
            String description = req.getParameter("description");
            String priceStr    = req.getParameter("price");
            String qtyStr      = req.getParameter("quantity");

            // BUG FIX: print all params so we can debug if something is null
            System.out.println("AddProduct → name=" + name + " price=" + priceStr + " qty=" + qtyStr);

            double price    = Double.parseDouble(priceStr);
            int quantity    = Integer.parseInt(qtyStr);

            // BUG FIX: fallback was "images/default.png" but folder is "product-image"
            String imageUrl = "product-image/default.png";

            Part imagePart = req.getPart("image");
            if (imagePart != null && imagePart.getSize() > 0) {
                String fileName  = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();
                String uploadDir = getServletContext().getRealPath("/product-image");
                File dir = new File(uploadDir);
                if (!dir.exists()) dir.mkdirs();

                try (InputStream is = imagePart.getInputStream()) {
                    Files.copy(is, new File(dir, fileName).toPath(), StandardCopyOption.REPLACE_EXISTING);
                }
                imageUrl = "product-image/" + fileName;
            }

            Product p = new Product();
            p.setName(name);
            p.setDescription(description);
            p.setPrice(price);
            p.setQuantity(quantity);
            p.setImageUrl(imageUrl);

            ProductServiceImpl ps = new ProductServiceImpl();
            boolean result = ps.addProduct(p);

            System.out.println("AddProduct result = " + result);

            if (result) {
                res.sendRedirect("admin.jsp");
            } else {
                // BUG FIX: show error message instead of silent redirect
                res.sendRedirect("addProduct.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("addProduct.jsp?error=1");
        }
    }
}

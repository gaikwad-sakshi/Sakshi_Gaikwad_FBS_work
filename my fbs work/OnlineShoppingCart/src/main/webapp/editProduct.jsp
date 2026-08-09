<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.bean.Product, com.serviceImpl.ProductServiceImpl, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Edit Product — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <%
    // session check
    String adminEmail = (String) session.getAttribute("adminEmail");
    if (adminEmail == null) {
      response.sendRedirect("adminLogin.jsp");
      return;
    }

    // BUG FIX: load product from DB to pre-fill the form
    String idStr = request.getParameter("id");
    Product product = null;

    if (idStr != null && !idStr.isEmpty()) {
      int pid = Integer.parseInt(idStr);
      // get product by id from all products list
      ProductServiceImpl ps = new ProductServiceImpl();
      List<Product> all = ps.getAllProducts();
      for (Product pr : all) {
        if (pr.getId() == pid) {
          product = pr;
          break;
        }
      }
    }

    if (product == null) {
      response.sendRedirect("ViewProductsServlet");
      return;
    }
  %>

  <nav class="navbar">
    <a href="admin.jsp" class="navbar-brand">Admin <span>Panel</span></a>
    <ul class="navbar-nav">
      <li><a href="ViewProductsServlet">← Products</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">
    <div class="admin-form-card">
      <h2>Edit Product</h2>

      <form action="UpdateProductServlet" method="post">

        <!-- hidden id — REQUIRED for update -->
        <input type="hidden" name="id" value="<%= product.getId() %>">
        <!-- hidden imageUrl — keep existing image -->
        <input type="hidden" name="imageUrl" value="<%= product.getImageUrl() != null ? product.getImageUrl() : "" %>">

        <div class="form-group">
          <label>Product Name</label>
          <!-- BUG FIX: pre-filled with current value -->
          <input type="text" name="name" value="<%= product.getName() %>">
        </div>

        <div class="form-group">
          <label>Description</label>
          <!-- BUG FIX: pre-filled with current value -->
          <input type="text" name="description" value="<%= product.getDescription() != null ? product.getDescription() : "" %>">
        </div>

        <div class="form-group">
          <label>Price (₹)</label>
          <!-- BUG FIX: pre-filled with current value -->
          <input type="number" name="price" value="<%= product.getPrice() %>" step="0.01">
        </div>

        <div class="form-group">
          <label>Quantity</label>
          <!-- BUG FIX: pre-filled with current value -->
          <input type="number" name="quantity" value="<%= product.getQuantity() %>">
        </div>

        <input type="submit" value="Update Product" style="width:100%; margin-top:.5rem;">
      </form>

    </div>
  </div>

</body>
</html>

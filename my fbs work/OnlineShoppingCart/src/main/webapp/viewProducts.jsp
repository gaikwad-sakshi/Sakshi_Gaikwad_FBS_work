<%@ page import="java.util.*,com.bean.Product" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Manage Products — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <nav class="navbar">
    <a href="admin.jsp" class="navbar-brand">Admin <span>Panel</span></a>
    <ul class="navbar-nav">
      <li><a href="addProduct.jsp">+ Add Product</a></li>
      <li><a href="admin.jsp">Dashboard</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">
    <h2 class="page-title">Manage Products</h2>

    <div class="data-table-wrap">
      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>Name</th>
            <th>Price</th>
            <th>Description</th>
            <th>Qty</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>

          <%
          List<Product> list = (List<Product>) request.getAttribute("plist");

          if (list != null && !list.isEmpty()) {
            int i = 1;
            for (Product p : list) {
          %>
          <tr>
            <td><%= i++ %></td>
            <td><strong><%= p.getName() %></strong></td>
            <td>₹<%= p.getPrice() %></td>
            <td style="color:#7b7970; font-size:.85rem;"><%= p.getDescription() != null ? p.getDescription() : "—" %></td>
            <td><%= p.getQuantity() %></td>
            <td style="display:flex; gap:8px; align-items:center;">

              <a href="editProduct.jsp?id=<%= p.getId() %>"
                 class="btn"
                 style="background:#f0f8ff; color:#1a6fc4; border:1.5px solid #b3d4f5; padding:5px 14px; font-size:.8rem;">
                ✏️ Edit
              </a>

              <a href="DeleteProductServlet?id=<%= p.getId() %>"
                 class="btn btn-danger"
                 style="padding:5px 14px; font-size:.8rem;"
                 onclick="return confirm('Are you sure you want to delete this product?')">
                🗑️ Delete
              </a>

            </td>
          </tr>
          <% } } else { %>
          <tr>
            <td colspan="6" style="text-align:center; padding:2rem; color:#7a7a8c;">No products found.</td>
          </tr>
          <% } %>

        </tbody>
      </table>
    </div>
  </div>

</body>
</html>
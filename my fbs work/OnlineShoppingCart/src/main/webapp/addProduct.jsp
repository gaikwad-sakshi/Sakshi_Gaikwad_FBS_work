<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Add Product — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if (adminEmail == null) {
      response.sendRedirect("adminLogin.jsp");
      return;
    }
  %>

  <nav class="navbar">
    <a href="admin.jsp" class="navbar-brand">Admin <span>Panel</span></a>
    <ul class="navbar-nav">
      <li><a href="admin.jsp">← Dashboard</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">
    <div class="admin-form-card">
      <h2>Add New Product</h2>

      <!-- BUG FIX: show error if product add failed -->
      <% if ("1".equals(request.getParameter("error"))) { %>
        <div class="alert alert-error">❌ Failed to add product. Please check all fields and try again.</div>
      <% } %>

      <form action="AddProductServlet" method="post" enctype="multipart/form-data">

        <div class="form-group">
          <label>Product Name</label>
          <!-- BUG FIX: added type="text" -->
          <input type="text" name="name" placeholder="e.g. Wireless Earbuds" required>
        </div>

        <div class="form-group">
          <label>Description</label>
          <input type="text" name="description" placeholder="Short product description">
        </div>

        <div class="form-group">
          <label>Price (₹)</label>
          <!-- BUG FIX: added type="number" so browser validates -->
          <input type="number" name="price" placeholder="0.00" step="0.01" min="0.01" required>
        </div>

        <div class="form-group">
          <label>Quantity</label>
          <!-- BUG FIX: added type="number" -->
          <input type="number" name="quantity" placeholder="1" min="1" required>
        </div>

        <div class="form-group">
          <label>Product Image</label>
          <input type="file" name="image" accept="image/*"
                 style="padding:8px; background:#f8f5f1; border:1.5px solid #e8e0d5; border-radius:8px; width:100%; cursor:pointer;">
        </div>

        <div id="preview-wrap" style="display:none; margin-bottom:1rem;">
          <img id="img-preview"
               style="width:100%; max-height:200px; object-fit:cover; border-radius:10px; border:1.5px solid #e8e0d5;">
        </div>

        <input type="submit" value="Add Product" style="width:100%; margin-top:.5rem;">
      </form>

    </div>
  </div>

  <script>
    document.querySelector('input[name="image"]').addEventListener('change', function(e) {
      const file = e.target.files[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = function(ev) {
        document.getElementById('img-preview').src = ev.target.result;
        document.getElementById('preview-wrap').style.display = 'block';
      };
      reader.readAsDataURL(file);
    });
  </script>

</body>
</html>

<%@ page import="java.util.*,com.bean.Order" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>My Orders — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    .badge-pending   { background:#fff3e0; color:#e65100; }
    .badge-shipped   { background:#e3f0ff; color:#1565c0; }
    .badge-delivered { background:#e3f8ee; color:#2e7d32; }
    .badge-cancelled { background:#ffe3e8; color:#c62828; }

    .order-card {
      background: #fff;
      border-radius: 14px;
      border: 1px solid var(--border);
      padding: 1.25rem 1.5rem;
      margin-bottom: 1rem;
      box-shadow: 0 2px 8px rgba(0,0,0,.06);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 1rem;
      flex-wrap: wrap;
    }

    .order-id { font-weight: 700; color: var(--primary); font-size: 1rem; }
    .order-addr { font-size: .82rem; color: var(--text-muted); margin-top: 3px; }
    .order-total { font-family:'Playfair Display',serif; font-size: 1.2rem; color: var(--accent); font-weight: 700; }
  </style>
</head>
<body>

  <nav class="navbar">
    <a href="index.jsp" class="navbar-brand">Shop<span>Ease</span></a>
    <ul class="navbar-nav">
      <li><a href="ViewProductsServlet">Products</a></li>
      <li><a href="CartServlet">🛒 Cart</a></li>
      <li><a href="LogoutServlet">Logout</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">
    <h2 class="page-title">My Orders</h2>

    <%
    List<Order> list = (List<Order>) request.getAttribute("olist");
    if (list != null && !list.isEmpty()) {
      for (Order o : list) {
        String status = o.getStatus() != null ? o.getStatus() : "Pending";
        String badgeClass = "badge ";
        if (status.equals("Pending"))         badgeClass += "badge-pending";
        else if (status.equals("Shipped"))    badgeClass += "badge-shipped";
        else if (status.equals("Delivered"))  badgeClass += "badge-delivered";
        else if (status.equals("Cancelled"))  badgeClass += "badge-cancelled";
        else badgeClass += "badge-warning";
    %>
    <div class="order-card">
      <div>
        <div class="order-id">Order #<%= o.getId() %></div>
        <div class="order-addr">📍 <%= o.getAddress() != null ? o.getAddress() : "—" %></div>
      </div>
      <div class="order-total">₹<%= o.getTotal() %></div>
      <span class="<%= badgeClass %>"><%= status %></span>
    </div>
    <% } } else { %>
    <div class="empty-state">
      <div class="emoji">📦</div>
      <h3>No orders yet</h3>
      <p>Your orders will appear here after purchase.</p>
      <a href="ViewProductsServlet" class="btn btn-primary" style="margin-top:1rem;">Start Shopping</a>
    </div>
    <% } %>
  </div>

</body>
</html>

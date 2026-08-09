<%@ page import="java.util.*,com.bean.Cart" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Your Cart — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <nav class="navbar">
    <a href="index.jsp" class="navbar-brand">Shop<span>Ease</span></a>
    <ul class="navbar-nav">
      <li><a href="ViewProductsServlet">Products</a></li>
      <li><a href="LogoutServlet">Logout</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">
    <h2 class="page-title">Your Cart</h2>

    <%
    List<Cart> list = (List<Cart>) request.getAttribute("cartlist");
    double total = 0;

    if (list != null && !list.isEmpty()) {
    %>

    <div class="cart-container">

      <div>
        <% for (Cart c : list) {
          double subtotal = c.getPrice() * c.getQuantity();
          total += subtotal;
        %>
        <div class="cart-item">
          <div class="cart-item-icon">🛍️</div>
          <div class="cart-item-info">
            <div class="cart-item-name"><%= c.getProductName() %></div>
            <div class="cart-item-meta">
              Qty: <%= c.getQuantity() %> &nbsp;|&nbsp; ₹<%= c.getPrice() %> each
            </div>
          </div>
          <div>
            <div class="cart-item-price">₹<%= subtotal %></div>
            <a href="RemoveCartServlet?id=<%= c.getId() %>"
               class="btn btn-danger"
               style="margin-top:8px; font-size:.78rem; padding:5px 12px;">
              Remove
            </a>
          </div>
        </div>
        <% } %>
      </div>

      <div class="order-summary">
        <h3>Order Summary</h3>
        <div class="summary-total">
          <span>Total</span>
          <span>₹<%= total %></span>
        </div>

        <%
          // Save total in session so checkout.jsp and payment.jsp can read it
          session.setAttribute("orderTotal", String.valueOf(total));
        %>

        <!--
          FIX: action = "checkout.jsp" (delivery details page)
          Total is saved in session above — no need to pass in URL
        -->
        <form action="checkout.jsp" method="get" style="margin-top:1rem;">
          <input type="submit" value="Proceed to Checkout" style="width:100%;">
        </form>
      </div>

    </div>

    <% } else { %>
    <div class="empty-state">
      <div class="emoji">🛒</div>
      <h3>Your cart is empty</h3>
      <p>Add some products to get started.</p>
      <a href="ViewProductsServlet" class="btn btn-primary" style="margin-top:1rem;">
        Browse Products
      </a>
    </div>
    <% } %>
  </div>

</body>
</html>

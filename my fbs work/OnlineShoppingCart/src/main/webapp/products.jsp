<%@ page import="java.util.*,com.bean.Product" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Products — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body { background: #f0f2f5; }

    .products-heading {
      text-align: center;
      font-family: 'Playfair Display', Georgia, serif;
      font-size: 1.9rem;
      font-weight: 700;
      color: var(--primary);
      margin: 2rem 0 1.5rem;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
    }

    .products-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      gap: 1.4rem;
      padding: 0 1.5rem 3rem;
      max-width: 1300px;
      margin: 0 auto;
    }

    .product-card {
      background: #ffffff;
      border-radius: 14px;
      box-shadow: 0 2px 12px rgba(0,0,0,.08);
      border: 1px solid var(--border);
      overflow: hidden;
      display: flex;
      flex-direction: column;
      transition: transform .22s ease, box-shadow .22s ease;
    }

    .product-card:hover {
      transform: translateY(-4px);
      box-shadow: 0 8px 28px rgba(0,0,0,.13);
    }

    .product-img-wrap {
      width: 100%;
      height: 210px;
      overflow: hidden;
      background: var(--surface-3);
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .product-img-wrap img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      display: block;
      transition: transform .3s ease;
    }

    .product-card:hover .product-img-wrap img {
      transform: scale(1.04);
    }

    .product-img-placeholder {
      font-size: 4rem;
      color: #ccc;
    }

    .product-info {
      padding: 1rem 1.1rem .3rem;
      flex: 1;
    }

    .product-name {
      font-size: 1.05rem;
      font-weight: 700;
      color: var(--primary);
      margin-bottom: 4px;
    }

    .product-desc {
      font-size: .82rem;
      color: var(--text-muted);
      margin-bottom: 8px;
      line-height: 1.4;
      min-height: 34px;
    }

    .product-price {
      font-size: 1.15rem;
      font-weight: 700;
      color: black;
      margin-bottom: 2px;
    }

    .product-footer {
      padding: .75rem 1.1rem 1.1rem;
    }

    .qty-row {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: .88rem;
      color: #444;
      font-weight: 500;
      margin-bottom: 10px;
    }

    .qty-row input[type="number"] {
      width: 65px;
      padding: 5px 8px;
      border: 1.5px solid var(--border);
      border-radius: 6px;
      font-size: .9rem;
      text-align: center;
      outline: none;
      background: var(--surface-2);
    }

    .qty-row input[type="number"]:focus {
      border-color: var(--accent);
      box-shadow: 0 0 0 3px rgba(233,69,96,.12);
    }

    .btn-add-cart {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      width: 100%;
      padding: 11px;
      background: var(--accent);
      color: #fff;
      border: none;
      border-radius: 8px;
      font-size: .92rem;
      font-weight: 600;
      cursor: pointer;
      text-decoration: none;
      transition: background .2s ease, transform .15s ease;
      letter-spacing: .3px;
    }

    .btn-add-cart:hover {
      background: var(--accent-hover);
      transform: translateY(-1px);
      color: #fff;
    }

    .btn-add-cart svg {
      width: 17px; height: 17px;
      fill: none; stroke: #fff;
      stroke-width: 2;
      stroke-linecap: round;
      stroke-linejoin: round;
      flex-shrink: 0;
    }
  </style>
</head>
<body>

  <nav class="navbar">
    <a href="index.jsp" class="navbar-brand">Shop<span>Ease</span></a>
    <ul class="navbar-nav">
      <li><a href="CartServlet">🛒 Cart</a></li>
      <li><a href="OrderHistoryServlet">My Orders</a></li>
      <li><a href="LogoutServlet">Logout</a></li>
    </ul>
  </nav>

  <div class="products-heading">📦 Our Products</div>

  <%
  List<Product> list = (List<Product>) request.getAttribute("plist");
  if (list != null && !list.isEmpty()) {
  %>

  <div class="products-grid">
    <% for (Product p : list) {
       String img = p.getImageUrl();
       boolean hasImage = (img != null && !img.trim().isEmpty());
    %>
    <div class="product-card">

      <!-- Image -->
      <div class="product-img-wrap">
        <% if (hasImage) { %>
          <img src="<%= img %>" alt="<%= p.getName() %>"
               onerror="this.style.display='none';">
        <% } else { %>
          <div class="product-img-placeholder">🛍️</div>
        <% } %>
      </div>

      <!-- Info -->
      <div class="product-info">
        <div class="product-name"><%= p.getName() %></div>
        <div class="product-desc"><%= p.getDescription() %></div>
        <div class="product-price">Rs. <%= p.getPrice() %></div>
      </div>

      <!-- Qty + Button — FORM sends both id and quantity -->
      <div class="product-footer">
        <form action="AddToCartServlet" method="get">

          <input type="hidden" name="id" value="<%= p.getId() %>">

          <div class="qty-row">
            <label>Qty:</label>
            <input type="number" name="quantity" value="1" min="1" max="<%= p.getQuantity() %>">
          </div>

          <button type="submit" class="btn-add-cart">
            <svg viewBox="0 0 24 24">
              <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
              <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/>
            </svg>
            Add to Cart
          </button>

        </form>
      </div>

    </div>
    <% } %>
  </div>

  <% } else { %>
  <div class="empty-state" style="margin-top:3rem;">
    <div class="emoji">📦</div>
    <h3>No products available</h3>
    <p>Check back soon for new arrivals.</p>
  </div>
  <% } %>

</body>
</html>

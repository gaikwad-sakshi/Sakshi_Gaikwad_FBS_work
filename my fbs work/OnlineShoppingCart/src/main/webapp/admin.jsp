<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.serviceImpl.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Admin Dashboard — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body { background: #f0f2f5; }

    .admin-topbar {
      background: var(--primary);
      color: #fff;
      padding: 0 2rem;
      height: 64px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 12px rgba(0,0,0,.15);
    }

    .admin-topbar .brand {
      font-family: 'Playfair Display', serif;
      font-size: 1.5rem;
      color: #fff;
      text-decoration: none;
    }

    .admin-topbar .brand span { color: #f5a623; }

    .admin-topbar .right {
      display: flex;
      align-items: center;
      gap: 1rem;
      font-size: .85rem;
      color: rgba(255,255,255,.75);
    }

    .btn-logout {
      background: var(--accent);
      color: #fff;
      padding: 7px 18px;
      border-radius: 20px;
      font-weight: 600;
      text-decoration: none;
      font-size: .82rem;
      transition: .2s;
    }

    .btn-logout:hover { background: var(--accent-hover); color: #fff; }

    .dashboard-wrap { max-width: 1200px; margin: 0 auto; padding: 2rem 1.5rem 4rem; }

    .welcome-bar {
      background: linear-gradient(135deg, var(--primary) 0%, #0f3460 100%);
      border-radius: 14px;
      padding: 2rem 2.5rem;
      color: #fff;
      margin-bottom: 2rem;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .welcome-bar h2 {
      font-family: 'Playfair Display', serif;
      font-size: 1.6rem;
      margin-bottom: .3rem;
    }

    .welcome-bar p { color: rgba(255,255,255,.7); font-size: .9rem; }

    .welcome-bar .admin-avatar {
      width: 60px; height: 60px;
      border-radius: 50%;
      background: rgba(255,255,255,.15);
      display: flex; align-items: center; justify-content: center;
      font-size: 1.8rem;
    }

    /* Stat cards */
    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 1.2rem;
      margin-bottom: 2rem;
    }

    .stat-card {
      background: #fff;
      border-radius: 14px;
      padding: 1.5rem;
      box-shadow: 0 2px 10px rgba(0,0,0,.07);
      border: 1px solid #eee;
      display: flex;
      align-items: center;
      gap: 1rem;
    }

    .stat-icon {
      width: 52px; height: 52px;
      border-radius: 12px;
      display: flex; align-items: center; justify-content: center;
      font-size: 1.5rem;
      flex-shrink: 0;
    }

    .stat-icon.blue   { background: #e3f0ff; }
    .stat-icon.red    { background: #ffe3e8; }
    .stat-icon.green  { background: #e3f8ee; }
    .stat-icon.orange { background: #fff3e0; }

    .stat-info .value {
      font-size: 1.6rem;
      font-weight: 700;
      color: var(--primary);
      line-height: 1;
    }

    .stat-info .label {
      font-size: .78rem;
      color: var(--text-muted);
      margin-top: 3px;
      text-transform: uppercase;
      letter-spacing: .5px;
    }

    /* Action cards */
    .actions-title {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem;
      color: var(--primary);
      margin-bottom: 1rem;
    }

    .actions-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
      gap: 1.2rem;
    }

    .action-card {
      background: #fff;
      border-radius: 14px;
      padding: 1.75rem 1.5rem;
      text-align: center;
      text-decoration: none;
      color: var(--text);
      border: 1.5px solid #eee;
      box-shadow: 0 2px 10px rgba(0,0,0,.06);
      transition: all .22s ease;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: .6rem;
    }

    .action-card:hover {
      transform: translateY(-4px);
      border-color: var(--accent);
      box-shadow: 0 8px 24px rgba(233,69,96,.15);
      color: var(--text);
    }

    .action-card .icon {
      width: 56px; height: 56px;
      border-radius: 14px;
      display: flex; align-items: center; justify-content: center;
      font-size: 1.6rem;
      margin-bottom: .25rem;
    }

    .action-card:nth-child(1) .icon { background: #e3f0ff; }
    .action-card:nth-child(2) .icon { background: #ffe3e8; }
    .action-card:nth-child(3) .icon { background: #e3f8ee; }
    .action-card:nth-child(4) .icon { background: #fff3e0; }
    .action-card:nth-child(5) .icon { background: #f3e3ff; }

    .action-card .title {
      font-weight: 700;
      font-size: .95rem;
    }

    .action-card .desc {
      font-size: .78rem;
      color: var(--text-muted);
    }
  </style>
</head>
<body>

  <%
    String adminEmail = (String) session.getAttribute("adminEmail");
    

    // Count stats
    int totalProducts = 0, totalUsers = 0, totalOrders = 0;
    double totalRevenue = 0;
    try {
      java.sql.Connection con = com.aspect.provider.DBConnection.getConnection();
      java.sql.ResultSet r1 = con.createStatement().executeQuery("SELECT COUNT(*) FROM products");
      if (r1.next()) totalProducts = r1.getInt(1);

      java.sql.ResultSet r2 = con.createStatement().executeQuery("SELECT COUNT(*) FROM users");
      if (r2.next()) totalUsers = r2.getInt(1);

      java.sql.ResultSet r3 = con.createStatement().executeQuery("SELECT COUNT(*), COALESCE(SUM(total),0) FROM orders");
      if (r3.next()) { totalOrders = r3.getInt(1); totalRevenue = r3.getDouble(2); }
    } catch(Exception e) { e.printStackTrace(); }
  %>

  <!-- Top bar -->
  <div class="admin-topbar">
    <a href="admin.jsp" class="brand">Admin <span>Panel</span></a>
    <div class="right">
      👤 <%= adminEmail %>
      <a href="LogoutServlet" class="btn-logout">Logout</a>
    </div>
  </div>

  <div class="dashboard-wrap">

    <!-- Welcome -->
    <div class="welcome-bar">
      <div>
        <h2>Welcome back, Admin! 👋</h2>
        <p>Here's what's happening in your store today.</p>
      </div>
      <div class="admin-avatar">🛡️</div>
    </div>

    <!-- Stats -->
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon blue">📦</div>
        <div class="stat-info">
          <div class="value"><%= totalProducts %></div>
          <div class="label">Products</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon green">👥</div>
        <div class="stat-info">
          <div class="value"><%= totalUsers %></div>
          <div class="label">Users</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon orange">🛒</div>
        <div class="stat-info">
          <div class="value"><%= totalOrders %></div>
          <div class="label">Orders</div>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon red">💰</div>
        <div class="stat-info">
          <div class="value">₹<%= String.format("%.0f", totalRevenue) %></div>
          <div class="label">Revenue</div>
        </div>
      </div>
    </div>

    <!-- Actions -->
    <div class="actions-title">Quick Actions</div>
    <div class="actions-grid">

      <a href="addProduct.jsp" class="action-card">
        <div class="icon">➕</div>
        <div class="title">Add Product</div>
        <div class="desc">Add new items to store</div>
      </a>

      <a href="ViewProductsServlet" class="action-card">
        <div class="icon">📦</div>
        <div class="title">Manage Products</div>
        <div class="desc">Edit or delete products</div>
      </a>

      <a href="ViewUsersServlet" class="action-card">
        <div class="icon">👥</div>
        <div class="title">Manage Users</div>
        <div class="desc">View & delete users</div>
      </a>

      <a href="ViewOrdersServlet" class="action-card">
        <div class="icon">📋</div>
        <div class="title">Manage Orders</div>
        <div class="desc">Update order status</div>
      </a>

    </div>
  </div>

</body>
</html>

<%@ page import="java.util.*,com.bean.Order" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>All Orders — ShopEase Admin</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body { background: #f0f2f5; }
    .admin-topbar {
      background: var(--primary); color: #fff;
      padding: 0 2rem; height: 64px;
      display: flex; align-items: center; justify-content: space-between;
      position: sticky; top: 0; z-index: 100;
      box-shadow: 0 2px 12px rgba(0,0,0,.15);
    }
    .admin-topbar .brand { font-family:'Playfair Display',serif; font-size:1.4rem; color:#fff; text-decoration:none; }
    .admin-topbar .brand span { color:#f5a623; }
    .btn-back { background:rgba(255,255,255,.15); color:#fff; padding:6px 16px; border-radius:20px; text-decoration:none; font-size:.82rem; }
    .btn-back:hover { background:rgba(255,255,255,.25); color:#fff; }

    .status-form { display:flex; gap:6px; align-items:center; }
    .status-select {
      padding: 5px 10px;
      border-radius: 6px;
      border: 1.5px solid var(--border);
      font-size: .82rem;
      background: #fff;
      cursor: pointer;
    }
    .btn-update {
      padding: 5px 12px;
      background: var(--primary);
      color: #fff;
      border: none;
      border-radius: 6px;
      font-size: .78rem;
      font-weight: 600;
      cursor: pointer;
      transition: .2s;
    }
    .btn-update:hover { background: #0f3460; }

    .badge-pending  { background: #fff3e0; color: #e65100; }
    .badge-shipped  { background: #e3f0ff; color: #1565c0; }
    .badge-delivered{ background: #e3f8ee; color: #2e7d32; }
    .badge-cancelled{ background: #ffe3e8; color: #c62828; }
  </style>
</head>
<body>

  <%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if (adminEmail == null) { response.sendRedirect("adminLogin.jsp"); return; }
  %>

  <div class="admin-topbar">
    <a href="admin.jsp" class="brand">Admin <span>Panel</span></a>
    <a href="admin.jsp" class="btn-back">← Dashboard</a>
  </div>

  <div class="page-wrapper">
    <h2 class="page-title">All Orders</h2>

    <div class="data-table-wrap">
      <table>
        <thead>
          <tr>
            <th>Order ID</th>
            <th>Customer</th>
            <th>Address</th>
            <th>Total (₹)</th>
            <th>Status</th>
            <th>Update Status</th>
          </tr>
        </thead>
        <tbody>
          <%
          List<Order> list = (List<Order>) request.getAttribute("olist");
          if (list != null && !list.isEmpty()) {
            for (Order o : list) {
              String status = o.getStatus() != null ? o.getStatus() : "Pending";
              String badgeClass = "badge ";
              if (status.equals("Pending"))   badgeClass += "badge-pending";
              else if (status.equals("Shipped"))    badgeClass += "badge-shipped";
              else if (status.equals("Delivered"))  badgeClass += "badge-delivered";
              else if (status.equals("Cancelled"))  badgeClass += "badge-cancelled";
              else badgeClass += "badge-warning";
          %>
          <tr>
            <td><strong>#<%= o.getId() %></strong></td>
            <td><%= o.getUserName() != null ? o.getUserName() : "User #" + o.getUserId() %></td>
            <td style="font-size:.82rem; color:var(--text-muted)"><%= o.getAddress() != null ? o.getAddress() : "—" %></td>
            <td><strong>₹<%= o.getTotal() %></strong></td>
            <td><span class="badge <%= badgeClass %>"><%= status %></span></td>
            <td>
              <!-- Admin updates order status -->
              <form action="UpdateOrderStatusServlet" method="post" class="status-form">
                <input type="hidden" name="orderId" value="<%= o.getId() %>">
                <select name="status" class="status-select">
                  <option value="Pending"   <%= status.equals("Pending")   ? "selected" : "" %>>Pending</option>
                  <option value="Shipped"   <%= status.equals("Shipped")   ? "selected" : "" %>>Shipped</option>
                  <option value="Delivered" <%= status.equals("Delivered") ? "selected" : "" %>>Delivered</option>
                  <option value="Cancelled" <%= status.equals("Cancelled") ? "selected" : "" %>>Cancelled</option>
                </select>
                <button type="submit" class="btn-update">Update</button>
              </form>
            </td>
          </tr>
          <% } } else { %>
          <tr>
            <td colspan="6" style="text-align:center; padding:2rem; color:var(--text-muted);">No orders found.</td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>

</body>
</html>

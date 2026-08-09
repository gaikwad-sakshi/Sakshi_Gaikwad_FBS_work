<%@ page import="java.util.*,com.bean.User" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Users — ShopEase Admin</title>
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

    .user-avatar {
      width: 36px; height: 36px;
      border-radius: 50%;
      background: var(--surface-3);
      display: inline-flex;
      align-items: center; justify-content: center;
      font-size: 1rem;
      margin-right: 8px;
    }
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
    <h2 class="page-title">Registered Users</h2>

    <div class="data-table-wrap">
      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>Name</th>
            <th>Email</th>
            <th>Role</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <%
          List<User> list = (List<User>) request.getAttribute("ulist");
          if (list != null && !list.isEmpty()) {
            int i = 1;
            for (User u : list) {
          %>
          <tr>
            <td><%= i++ %></td>
            <td>
              <span class="user-avatar">👤</span>
              <strong><%= u.getName() %></strong>
            </td>
            <td><%= u.getEmail() %></td>
            <td>
              <span class="badge <%= u.getRole() != null && u.getRole().equals("admin") ? "badge-warning" : "badge-success" %>">
                <%= u.getRole() != null ? u.getRole() : "customer" %>
              </span>
            </td>
            <td>
              <!-- Delete user -->
              <a href="DeleteUserServlet?id=<%= u.getId() %>"
                 class="btn btn-danger"
                 style="font-size:.78rem; padding:5px 12px;"
                 onclick="return confirm('Delete user <%= u.getName() %>?')">
                🗑 Delete
              </a>
            </td>
          </tr>
          <% } } else { %>
          <tr>
            <td colspan="5" style="text-align:center; padding:2rem; color:var(--text-muted);">No users found.</td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>
  </div>

</body>
</html>

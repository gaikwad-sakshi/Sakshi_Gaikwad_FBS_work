<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Admin Login — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">

  <div class="auth-card">
    <div class="brand">Admin <span>Panel</span></div>
    <div class="subtitle">Secure administrator access</div>

    <% String error = request.getParameter("error"); %>

    <% if ("1".equals(error)) { %>
      <div class="alert alert-error">❌ Wrong email or password!</div>
    <% } %>
    <% if ("db".equals(error)) { %>
      <div class="alert alert-error">❌ Database connection failed!</div>
    <% } %>

    <form action="<%=request.getContextPath()%>/AdminLoginServlet" method="post">

      <div class="form-group">
        <label>Email</label>
        <input type="text" name="email" placeholder="admin@gmail.com">
      </div>

      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="••••••••">
      </div>

      <input type="submit" value="Login as Admin" style="width:100%; margin-top:.5rem;">
    </form>
  </div>

</body>
</html>

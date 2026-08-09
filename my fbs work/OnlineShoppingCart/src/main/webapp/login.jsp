<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Login — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">

  <div class="auth-card">
    <div class="brand">Shop<span>Ease</span></div>
    <div class="subtitle">Sign in to your account</div>

    <!-- ORIGINAL FORM — UNCHANGED -->
    <form action="LoginServlet" method="post">

      <div class="form-group">
        <label>Email</label>
        <input type="text" name="email" placeholder="you@example.com">
      </div>

      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="••••••••">
      </div>

      <input type="submit" value="Login" style="width:100%; margin-top:.5rem;">
    </form>

    <div class="auth-footer">
      Don't have an account? <a href="register.jsp">Register</a>
    </div>
  </div>

</body>
</html>

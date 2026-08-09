<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Register — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">

  <div class="auth-card">
    <div class="brand">Shop<span>Ease</span></div>
    <div class="subtitle">Create your account</div>

    <!-- ORIGINAL FORM — UNCHANGED -->
    <form action="RegisterServlet" method="post">

      <div class="form-group">
        <label>Full Name</label>
        <input name="name" placeholder="John Doe">
      </div>

      <div class="form-group">
        <label>Email</label>
        <input name="email" placeholder="you@example.com">
      </div>

      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="••••••••">
      </div>

      <input type="submit" value="Create Account" style="width:100%; margin-top:.5rem;">
    </form>

    <div class="auth-footer">
      Already have an account? <a href="login.jsp">Login</a>
    </div>
  </div>

</body>
</html>

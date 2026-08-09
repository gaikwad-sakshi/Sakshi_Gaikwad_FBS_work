<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Delivery Details — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    .steps {
      display: flex;
      justify-content: center;
      align-items: center;
      margin-bottom: 2rem;
    }
    .step {
      display: flex;
      align-items: center;
      gap: 6px;
      font-size: .82rem;
      font-weight: 600;
      color: #aaa;
    }
    .step.done   { color: #27ae60; }
    .step.active { color: var(--accent); }
    .step-num {
      width: 28px; height: 28px;
      border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-size: .8rem; font-weight: 700;
      background: #eee; color: #aaa;
    }
    .step.done   .step-num { background: #27ae60; color: #fff; }
    .step.active .step-num { background: var(--accent); color: #fff; }
    .step-line { width: 50px; height: 2px; background: #eee; margin: 0 6px; }
    .step-line.done { background: #27ae60; }

    .form-group input.valid   { border-color: #27ae60 !important; }
    .form-group input.invalid { border-color: #e94560 !important; }
  </style>
</head>
<body>

  <nav class="navbar">
    <a href="index.jsp" class="navbar-brand">Shop<span>Ease</span></a>
    <ul class="navbar-nav">
      <li><a href="CartServlet">← Back to Cart</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">

    <!-- Step indicator -->
    <div class="steps">
      <div class="step done">
        <div class="step-num">✓</div> Cart
      </div>
      <div class="step-line done"></div>
      <div class="step active">
        <div class="step-num">2</div> Delivery
      </div>
      <div class="step-line"></div>
      <div class="step">
        <div class="step-num">3</div> Payment
      </div>
    </div>

    <div class="checkout-card">
      <h2>Delivery Details</h2>

      <!--
        FIX: action = "CheckoutServlet" (saves details + redirects to payment)
        method = POST
      -->
      <form action="CheckoutServlet" method="post" id="checkoutForm">

        <div class="form-group">
          <label>Full Name <span style="color:var(--accent)">*</span></label>
          <input type="text" name="fullName" id="fullName"
                 placeholder="Rahul Sharma" required>
        </div>

        <div class="form-group">
          <label>Phone Number <span style="color:var(--accent)">*</span></label>
          <input type="text" name="phone" id="phone"
                 placeholder="9876543210" maxlength="10" required>
        </div>

        <div class="form-group">
          <label>Email Address <span style="color:var(--accent)">*</span></label>
          <input type="email" name="email" id="email"
                 placeholder="rahul@example.com" required>
        </div>

        <div class="form-group">
          <label>Street Address <span style="color:var(--accent)">*</span></label>
          <input type="text" name="address" id="address"
                 placeholder="123, MG Road" required>
        </div>

        <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
          <div class="form-group">
            <label>City <span style="color:var(--accent)">*</span></label>
            <input type="text" name="city" id="city"
                   placeholder="Pune" required>
          </div>
          <div class="form-group">
            <label>Pincode <span style="color:var(--accent)">*</span></label>
            <input type="text" name="pincode" id="pincode"
                   placeholder="411001" maxlength="6" required>
          </div>
        </div>

        <input type="submit" value="Proceed to Payment →"
               style="width:100%; margin-top:.75rem;">
      </form>
    </div>
  </div>

  <script>
    // Only numbers for phone
    document.getElementById('phone').addEventListener('input', function() {
      this.value = this.value.replace(/\D/g, '');
      this.className = this.value.length === 10 ? 'valid' : '';
    });

    // Only numbers for pincode
    document.getElementById('pincode').addEventListener('input', function() {
      this.value = this.value.replace(/\D/g, '');
      this.className = this.value.length === 6 ? 'valid' : '';
    });

    // Email validation
    document.getElementById('email').addEventListener('blur', function() {
      const ok = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(this.value);
      this.className = ok ? 'valid' : 'invalid';
    });
  </script>

</body>
</html>

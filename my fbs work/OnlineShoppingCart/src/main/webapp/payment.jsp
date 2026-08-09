<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Payment — ShopEase</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    body { background: #f0f2f5; }

    .steps {
      display: flex; justify-content: center; align-items: center; margin-bottom: 2rem;
    }
    .step { display:flex; align-items:center; gap:6px; font-size:.82rem; font-weight:600; color:#aaa; }
    .step.done   { color: #27ae60; }
    .step.active { color: var(--accent); }
    .step-num {
      width:28px; height:28px; border-radius:50%;
      display:flex; align-items:center; justify-content:center;
      font-size:.8rem; font-weight:700; background:#eee; color:#aaa;
    }
    .step.done   .step-num { background:#27ae60; color:#fff; }
    .step.active .step-num { background:var(--accent); color:#fff; }
    .step-line { width:50px; height:2px; background:#eee; margin:0 6px; }
    .step-line.done { background:#27ae60; }

    /* Amount box */
    .amount-display {
      background: linear-gradient(135deg, var(--primary), #0f3460);
      border-radius: 10px; padding: 1rem 1.25rem; margin-bottom: 1.5rem;
      display: flex; justify-content: space-between; align-items: center; color: #fff;
    }
    .amount-display .label { font-size:.82rem; color:rgba(255,255,255,.7); margin-bottom:4px; }
    .amount-display .value { font-size:1.7rem; font-weight:700; color:#f5a623; }

    /* Payment method tabs */
    .pay-tabs { display:flex; gap:.75rem; margin-bottom:1.5rem; }
    .pay-tab {
      flex: 1; padding: 10px; border: 2px solid var(--border);
      border-radius: 10px; text-align: center; cursor: pointer;
      font-size: .85rem; font-weight: 600; color: var(--text-muted);
      background: #fff; transition: .2s;
    }
    .pay-tab.active { border-color: var(--accent); color: var(--accent); background: #fff0f3; }
    .pay-tab:hover  { border-color: var(--accent); }

    .pay-section { display: none; }
    .pay-section.active { display: block; }

    /* Card preview */
    .form-group input.valid   { border-color: #27ae60 !important; }
    .form-group input.invalid { border-color: #e94560 !important; }
    .field-msg { font-size:.75rem; margin-top:4px; min-height:16px; }
    .field-msg.ok  { color:#27ae60; }
    .field-msg.err { color:#e94560; }

    /* UPI */
    .upi-options { display:grid; grid-template-columns:1fr 1fr; gap:.75rem; margin-bottom:1rem; }
    .upi-option {
      border: 2px solid var(--border); border-radius: 10px;
      padding: .75rem; text-align: center; cursor: pointer;
      font-size: .85rem; font-weight: 600; transition: .2s; background: #fff;
    }
    .upi-option:hover, .upi-option.selected { border-color: var(--accent); background: #fff0f3; color: var(--accent); }
    .upi-option .upi-icon { font-size: 1.5rem; margin-bottom: 4px; }

    /* COD */
    .cod-box {
      background: #e3f8ee; border-radius: 12px; padding: 1.5rem;
      text-align: center; border: 1.5px solid #a3e4c2;
    }
    .cod-box .cod-icon { font-size: 2.5rem; margin-bottom: .5rem; }
    .cod-box p { color: #2e7d32; font-weight: 600; margin-bottom: .25rem; }
    .cod-box small { color: #555; font-size: .82rem; }
  </style>
</head>
<body>

  <%
    String total = (String) session.getAttribute("orderTotal");
    if (total == null) total = "0.00";
    String orderName = (String) session.getAttribute("orderName");
    if (orderName == null) orderName = "";
    String orderAddress = (String) session.getAttribute("orderAddress");
    if (orderAddress == null) orderAddress = "";
  %>

  <nav class="navbar">
    <a href="index.jsp" class="navbar-brand">Shop<span>Ease</span></a>
    <ul class="navbar-nav">
      <li><a href="checkout.jsp">← Back</a></li>
    </ul>
  </nav>

  <div class="page-wrapper">

    <!-- Steps -->
    <div class="steps">
      <div class="step done"><div class="step-num">✓</div> Cart</div>
      <div class="step-line done"></div>
      <div class="step done"><div class="step-num">✓</div> Delivery</div>
      <div class="step-line done"></div>
      <div class="step active"><div class="step-num">3</div> Payment</div>
    </div>

    <div class="payment-card" style="max-width:520px; margin:0 auto;">
      <h2>Secure Payment 🔒</h2>

      <!-- Amount -->
      <div class="amount-display">
        <div>
          <div class="label">Total Amount to Pay</div>
          <div class="value">₹ <%= total %></div>
        </div>
        <div style="font-size:2rem;">💳</div>
      </div>

      <!-- Delivery summary -->
      <% if (!orderAddress.isEmpty()) { %>
      <div style="background:var(--surface-2); border-radius:8px; padding:.75rem 1rem; margin-bottom:1.25rem; font-size:.85rem; color:var(--text-muted);">
        📦 Delivering to: <strong style="color:var(--text)"><%= orderAddress %></strong>
      </div>
      <% } %>

      <!-- Payment method tabs -->
      <div class="pay-tabs">
        <div class="pay-tab active" onclick="switchTab('card', this)">💳 Card</div>
        <div class="pay-tab" onclick="switchTab('upi', this)">📱 UPI</div>
        <div class="pay-tab" onclick="switchTab('cod', this)">🚚 Cash on Delivery</div>
      </div>

      <!-- ── CARD SECTION ── -->
      <div id="section-card" class="pay-section active">

        <!-- Card preview -->
        <div class="card-visual" id="cardVisual">
          <div class="card-chip"></div>
          <div class="card-number" id="previewNumber">•••• •••• •••• ••••</div>
          <div class="card-footer-row">
            <span id="previewName"><%= orderName.isEmpty() ? "CARDHOLDER NAME" : orderName.toUpperCase() %></span>
            <span id="previewExpiry">MM/YY</span>
          </div>
        </div>

        <form action="PaymentServlet" method="post" id="cardForm">
          <input type="hidden" name="amount" value="<%= total %>">
          <input type="hidden" name="payMethod" value="Card">

          <div class="form-group">
            <label>Card Holder Name</label>
            <input type="text" name="cardName" id="cardName" value="<%= orderName %>" placeholder="John Doe" required>
            <div class="field-msg" id="msg-cardName"></div>
          </div>
          <div class="form-group">
            <label>Card Number</label>
            <input type="text" name="cardno" id="cardno" placeholder="1234 5678 9012 3456" maxlength="19" required>
            <div class="field-msg" id="msg-cardno"></div>
          </div>
          <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
            <div class="form-group">
              <label>Expiry</label>
              <input type="text" name="expiry" id="expiry" placeholder="MM/YY" maxlength="5" required>
              <div class="field-msg" id="msg-expiry"></div>
            </div>
            <div class="form-group">
              <label>CVV</label>
              <input type="password" name="cvv" id="cvv" placeholder="•••" maxlength="3" required>
              <div class="field-msg" id="msg-cvv"></div>
            </div>
          </div>
          <button type="submit" id="payBtn" style="width:100%; margin-top:1rem; padding:14px; background:var(--accent); color:#fff; border:none; border-radius:10px; font-size:1rem; font-weight:700; cursor:pointer;">
            🔒 Pay ₹<%= total %>
          </button>
        </form>
      </div>

      <!-- ── UPI SECTION ── -->
      <div id="section-upi" class="pay-section">
        <form action="PaymentServlet" method="post" id="upiForm">
          <input type="hidden" name="amount" value="<%= total %>">
          <input type="hidden" name="cardno" value="0000000000000000">
          <input type="hidden" name="cvv" value="000">
          <input type="hidden" name="expiry" value="12/99">
          <input type="hidden" name="payMethod" value="UPI">

          <div class="upi-options">
            <div class="upi-option" onclick="selectUpi(this, 'GPay')">
              <div class="upi-icon">🟢</div> GPay
            </div>
            <div class="upi-option" onclick="selectUpi(this, 'PhonePe')">
              <div class="upi-icon">🟣</div> PhonePe
            </div>
            <div class="upi-option" onclick="selectUpi(this, 'Paytm')">
              <div class="upi-icon">🔵</div> Paytm
            </div>
            <div class="upi-option" onclick="selectUpi(this, 'BHIM')">
              <div class="upi-icon">🇮🇳</div> BHIM
            </div>
          </div>

          <div class="form-group">
            <label>UPI ID</label>
            <input type="text" name="upiId" id="upiId" placeholder="yourname@upi" required>
          </div>

          <button type="submit" style="width:100%; margin-top:.5rem; padding:14px; background:var(--accent); color:#fff; border:none; border-radius:10px; font-size:1rem; font-weight:700; cursor:pointer;">
            Pay ₹<%= total %> via UPI
          </button>
        </form>
      </div>

      <!-- ── COD SECTION ── -->
      <div id="section-cod" class="pay-section">
        <form action="PaymentServlet" method="post">
          <input type="hidden" name="amount" value="<%= total %>">
          <input type="hidden" name="cardno" value="0000000000000000">
          <input type="hidden" name="cvv" value="000">
          <input type="hidden" name="expiry" value="12/99">
          <input type="hidden" name="payMethod" value="COD">

          <div class="cod-box">
            <div class="cod-icon">🚚</div>
            <p>Cash on Delivery</p>
            <small>Pay ₹<%= total %> when your order arrives at your doorstep.</small>
          </div>

          <button type="submit" style="width:100%; margin-top:1rem; padding:14px; background:#27ae60; color:#fff; border:none; border-radius:10px; font-size:1rem; font-weight:700; cursor:pointer;">
            ✅ Confirm COD Order
          </button>
        </form>
      </div>

    </div>
  </div>

  <script>
    // Switch payment tab
    function switchTab(type, el) {
      document.querySelectorAll('.pay-tab').forEach(t => t.classList.remove('active'));
      document.querySelectorAll('.pay-section').forEach(s => s.classList.remove('active'));
      el.classList.add('active');
      document.getElementById('section-' + type).classList.add('active');
    }

    // UPI option select
    function selectUpi(el, app) {
      document.querySelectorAll('.upi-option').forEach(o => o.classList.remove('selected'));
      el.classList.add('selected');
    }

    // Card live preview
    document.getElementById('cardName').addEventListener('input', function() {
      document.getElementById('previewName').textContent = this.value.toUpperCase() || 'CARDHOLDER NAME';
      validate('cardName');
    });

    document.getElementById('cardno').addEventListener('input', function() {
      let v = this.value.replace(/\D/g, '').substring(0, 16);
      this.value = v.replace(/(.{4})/g, '$1 ').trim();
      document.getElementById('previewNumber').textContent = this.value || '•••• •••• •••• ••••';
      validate('cardno');
    });

    document.getElementById('expiry').addEventListener('input', function() {
      let v = this.value.replace(/\D/g, '');
      if (v.length >= 3) v = v.substring(0,2) + '/' + v.substring(2,4);
      this.value = v;
      document.getElementById('previewExpiry').textContent = this.value || 'MM/YY';
      validate('expiry');
    });

    document.getElementById('cvv').addEventListener('focus', function() {
      document.getElementById('cardVisual').style.background = 'linear-gradient(135deg,#555,#333)';
    });
    document.getElementById('cvv').addEventListener('blur', function() {
      document.getElementById('cardVisual').style.background = '';
      validate('cvv');
    });

    function validate(field) {
      const el = document.getElementById(field);
      const msg = document.getElementById('msg-' + field);
      let ok = false, text = '';
      if (field === 'cardName') { ok = el.value.trim().length >= 3; text = ok ? '✓ Valid' : 'Enter full name'; }
      else if (field === 'cardno') { ok = el.value.replace(/\s/g,'').length === 16; text = ok ? '✓ Valid' : '16 digits required'; }
      else if (field === 'expiry') {
        const p = el.value.split('/'); const mm=parseInt(p[0]), yy=parseInt(p[1]);
        const now=new Date(), cYY=now.getFullYear()%100, cMM=now.getMonth()+1;
        ok = p.length===2 && mm>=1 && mm<=12 && (yy>cYY||(yy===cYY&&mm>=cMM));
        text = ok ? '✓ Valid' : 'Invalid or expired';
      }
      else if (field === 'cvv') { ok = el.value.length === 3; text = ok ? '✓ Valid' : '3 digits required'; }
      el.className = ok ? 'valid' : 'invalid';
      if (msg) { msg.textContent = text; msg.className = 'field-msg ' + (ok?'ok':'err'); }
      return ok;
    }

    document.getElementById('cardForm').addEventListener('submit', function(e) {
      const allOk = ['cardName','cardno','expiry','cvv'].every(f => validate(f));
      if (!allOk) { e.preventDefault(); return; }
      document.getElementById('payBtn').innerHTML = '⏳ Processing...';
      document.getElementById('payBtn').disabled = true;
    });
  </script>

</body>
</html>

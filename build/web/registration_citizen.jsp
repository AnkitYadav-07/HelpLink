<%@ page contentType="text/html; charset=UTF-8" %>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Register | HelpLink</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(135deg, #3b82f6, #9333ea);
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }

    .container {
      width: 750px;
      background: #ffffff;
      padding: 40px 35px;
      border-radius: 18px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.12);
      animation: fadeIn 0.7s ease-in-out;
    }

    h2 {
      text-align: center;
      color: #1e3a8a;
      margin-bottom: 25px;
      font-size: 26px;
      font-weight: 700;
    }

    .form-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 20px 25px;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
      font-size: 14px;
      color: #374151;
    }

    input {
      width: 100%;
      padding: 12px;
      border: 1px solid #d1d5db;
      border-radius: 8px;
      font-size: 14px;
      transition: all 0.3s ease;
      outline: none;
    }

    input:focus {
      border-color: #3b82f6;
      box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
      background: #f9fafb;
    }

    .submit-btn {
      grid-column: span 2;
      margin-top: 25px;
      background: linear-gradient(90deg, #2563eb, #9333ea);
      color: white;
      padding: 14px;
      font-size: 16px;
      font-weight: 600;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .submit-btn:hover {
      background: linear-gradient(90deg, #1e40af, #7e22ce);
      transform: translateY(-2px);
      box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(15px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* Popup style */
    .popup {
      position: fixed;
      top: -100px;
      left: 50%;
      transform: translateX(-50%);
      background: white;
      color: #333;
      padding: 15px 25px;
      border-radius: 12px;
      box-shadow: 0 5px 20px rgba(0,0,0,0.15);
      font-size: 16px;
      font-weight: 500;
      z-index: 9999;
      opacity: 0;
      transition: all 1.0s ease-in-out;
    }
    .popup.show { top: 50px; opacity: 1; }
    .popup.success { border-left: 6px solid #10b981; }
    .popup.error { border-left: 6px solid #ef4444; }
    .popup.warning { border-left: 6px solid #f59e0b; }
  </style>
</head>
<body>

<!-- popup container -->
<div id="popup" class="popup"></div>

<div class="container">
  <h2>Join HelpLink</h2>
  <form id="citizen-form" action="CitizenRegistrationChecker" method="post" class="form-grid">
    <input type="hidden" name="role" value="Citizen">

    <div>
      <label for="cname">Full Name</label>
      <input type="text" id="cname" name="cname" required>
    </div>

    <div>
      <label for="cage">Age</label>
      <input type="number" id="cage" name="cage" required>
    </div>

    <div>
      <label for="clocation">Location</label>
      <input type="text" id="clocation" name="clocation" required>
    </div>

    <div>
      <label for="ccontact">Contact Number</label>
      <input type="tel" id="ccontact" name="ccontact" required>
    </div>

    <div>
      <label for="cemail">Email Address</label>
      <input type="email" id="cemail" name="cemail" required>
    </div>

    <div>
      <label for="cpassword">Password</label>
      <input type="password" id="cpassword" name="cpassword" required>
    </div>

    <button type="submit" class="submit-btn">Become A Superhero</button>
  </form>
</div>

<script>
  function showPopup(message, type) {
    const popup = document.getElementById("popup");
    popup.textContent = message;
    popup.className = "popup " + type;
    popup.classList.add("show");

    setTimeout(() => {
      popup.classList.remove("show");
    }, 3000);
  }
</script>

<% 
  String popupMsg = (String) request.getAttribute("popupMessage");
  String popupType = (String) request.getAttribute("popupType");
  if(popupMsg != null && popupType != null) { 
%>
<script>
  showPopup("<%= popupMsg %>", "<%= popupType %>");
</script>
<% } %>

</body>
</html>
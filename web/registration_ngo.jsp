<!DOCTYPE html>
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
      width: 800px;  /* wider for landscape */
      background: #ffffff;
      padding: 35px 40px;
      border-radius: 18px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.12);
      animation: fadeIn 0.7s ease-in-out;
    }

    h2 {
      text-align: center;
      color: #1e3a8a;
      margin-bottom: 20px;
      font-size: 24px;
      font-weight: 700;
    }

    form {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 20px 25px; /* row and column gap */
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
      font-size: 14px;
      color: #374151;
    }

    .form-group {
      display: flex;
      flex-direction: column;
    }

    input, select {
      padding: 12px;
      border: 1px solid #d1d5db;
      border-radius: 8px;
      font-size: 14px;
      transition: all 0.3s ease;
      outline: none;
      width: 100%;
    }

    input:focus, select:focus {
      border-color: #3b82f6;
      box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
      background: #f9fafb;
    }

    /* Full-width fields like password and button */
    .full-width {
      grid-column: span 2;
    }

    .submit-btn {
      width: 100%;
      margin-top: 10px;
      background: linear-gradient(90deg, #2563eb, #9333ea);
      color: white;
      padding: 12px;
      font-size: 15px;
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
  </style>
</head>
<body>

<div class="container">
  <h2>NGO Registration</h2>
  <form id="ngo-form" action="NGORegistrationChecker" method="post">

    <div class="form-group">
      <label for="ngoname">NGO Name</label>
      <input type="text" id="ngoname" name="ngoname" required>
    </div>

    <div class="form-group">
      <label for="regnumber">Registration Number</label>
      <input type="text" id="regnumber" name="regnumber" required>
    </div>

    <div class="form-group">
      <label for="ngocontact">Contact Number</label>
      <input type="tel" id="ngocontact" name="ngocontact" required>
    </div>      

    <div class="form-group">
      <label for="headname">Contact Person's Name</label>
      <input type="text" id="headname" name="headname" required>
    </div>           

    <div class="form-group">
      <label for="ngoemail">Official Email</label>
      <input type="email" id="ngoemail" name="ngoemail" required>
    </div>

    <div class="form-group">
      <label for="ngopassword">Password</label>
      <input type="password" id="ngopassword" name="ngopassword" required>
    </div>

    <div class="form-group full-width">
      <label for="ngolocation">Office Location</label>
      <input type="text" id="ngolocation" name="ngolocation" required>
    </div>       

    <div class="form-group full-width">
      <label for="domain">Domain of Work</label>
      <select id="domain" name="domain" required>
        <option value=""> Select </option>
        <option value="Animal Welfare">Animal Welfare</option>
        <option value="Child Welfare">Child Welfare</option>
        <option value="Homeless Support">Homeless Support</option>
        <option value="Education">Education</option>
        <option value="Health">Health</option>
        <option value="Other">Other</option>
      </select>
    </div>
    
    <div class="full-width">
      <button type="submit" class="submit-btn">Register NGO</button>
    </div>
  </form>
</div>

</body>
</html>
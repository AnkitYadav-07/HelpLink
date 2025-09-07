<%
    if (session == null || session.getAttribute("citizen_id") == null) {
        response.sendRedirect("login_citizen.jsp"); // or index.html
    }
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma","no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies
%>
<html>
<head>
    <title>HelpLink | Citizen</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        /* Sidebar */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 230px;
            height: 100%;
            background: linear-gradient(180deg, #2e86de, #6c63ff);
            box-shadow: 2px 0 8px rgba(0,0,0,0.2);
            padding-top: 20px;
            transition: width 0.3s ease;
        }
        .sidebar:hover {
            width: 250px;
        }

        .sidebar h2 {
            font-size: 26px;
            font-weight: bold;
            color: #fff;
            margin-bottom: 30px;
            text-align: center;
            letter-spacing: 1px;
        }

        /* Sidebar Links */
        .sidebar a {
            display: block;
            padding: 14px 22px;
            margin: 8px 12px;
            color: #e0e0e0;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .sidebar a:hover {
            background: rgba(255, 255, 255, 0.15);
            color: #fff;
            box-shadow: 0 3px 6px rgba(0,0,0,0.2);
            transform: translateX(4px);
        }

        /* Active state (optional, can be applied manually in JSP) */
        .sidebar a.active {
            background: #fff;
            color: #2e86de;
            font-weight: bold;
        }

        /* Main Content */
        .main-content {
            margin-left: 230px;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Iframe Container */
        iframe {
            flex: 1;
            width: 100%;
            border: none;
            background: #ffffff;
            margin: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }
        iframe:hover {
            box-shadow: 0 6px 16px rgba(0,0,0,0.15);
        }

    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2 style="color: #fff;font-size: 28px;text-align: center;">HelpLink</h2>
        <a href="citizen_home.jsp" target="mainFrame">Home</a>
        <a href="report_issue.jsp" target="mainFrame">Report Issue</a>
        <a href="myReports.jsp" target="mainFrame">My Reports</a>
        <a href="citizen_profile_update.jsp" target="mainFrame">My Profile</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <!-- Main Content Area -->
    <div class="main-content">
        <iframe name="mainFrame" src="citizen_home.jsp"></iframe>
    </div>
<script>
  window.onload = function () {
    if ("geolocation" in navigator) {
      navigator.geolocation.getCurrentPosition(
        function (position) {
          const lat = position.coords.latitude;
          const lon = position.coords.longitude;

          const bodyData = "latitude=" + encodeURIComponent(lat) + "&longitude=" + encodeURIComponent(lon);

          fetch("<%=request.getContextPath()%>/api/location", {
            method: "POST",
            headers: {
              "Content-Type": "application/x-www-form-urlencoded"
            },
            body: bodyData
          })
          .then(response => response.text())
          .then(data => {
            console.log("? Location sent successfully:", data);
          })
          .catch(error => {
            console.error("? Error sending location:", error);
          });
        },
        function (error) {
          console.error("? Geolocation error:", error.message);
        }
      );
    } else {
      console.log("? Geolocation not supported in this browser.");
    }
  };
</script>
</body>
</html>
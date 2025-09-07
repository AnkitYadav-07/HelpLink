<%@ page session="true" %>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login_citizen.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Report an Issue | HelpLink</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #2e86de;
                --bg: #f7f9fb;
                --card: #ffffff;
                --text: #2d3436;
                --light: #f0f4fa;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg);
                margin: 0;
                padding: 0;
                color: var(--text);
            }

            .container {
                max-width: 600px;
                margin: 60px auto;
                background-color: var(--card);
                padding: 40px;
                border-radius: 12px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            }

            h2 {
                text-align: center;
                color: var(--primary);
                margin-bottom: 30px;
            }

            label {
                font-weight: 600;
                margin-top: 20px;
                display: block;
            }

            input[type="text"],
            textarea,
            select {
                width: 100%;
                padding: 12px;
                margin-top: 6px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
                background-color: var(--light);
            }

            input[type="file"] {
                margin-top: 10px;
            }

            .btn {
                margin-top: 30px;
                width: 100%;
                padding: 14px;
                background-color: var(--primary);
                color: white;
                border: none;
                font-size: 16px;
                font-weight: bold;
                border-radius: 6px;
                cursor: pointer;
                transition: background 0.3s ease;
            }

            .btn:hover {
                background-color: #1e70c1;
            }

            .back {
                margin-top: 20px;
                display: block;
                text-align: center;
                color: var(--primary);
                text-decoration: none;
                font-weight: 600;
            }
        </style>
    </head>
    <body>

        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <%
            Boolean reportSuccess = (Boolean) session.getAttribute("reportSuccess");
            if (reportSuccess != null && reportSuccess) {
        %>
        <script>
            Swal.fire({
                toast: true,
                position: 'top',
                icon: 'success',
                title: 'Report Submitted!',
                showConfirmButton: false,
                timer: 2000
            });
        </script>
        <%
                session.removeAttribute("reportSuccess"); // Clear after showing
            }
        %>
        <div class="container">
            <h2>Report an Issue</h2>

            <form action="ReportIssueServlet" method="post" enctype="multipart/form-data">
                <label for="type">Type of Issue</label>
                <select name="type" id="type" required>
                    <option value="">-- Select Issue Type --</option>
                    <option value="Injured Animal">Injured Animal</option>
                    <option value="Homeless Person">Homeless Person</option>
                    <option value="Garbage Dumping">Garbage Dumping</option>
                    <option value="Missing Child">Missing Child</option>
                    <option value="Accident">Accident</option>
                    <option value="Other">Other</option>
                </select>

                <label for="description">Description</label>
                <textarea name="description" id="description" rows="4" required placeholder="Describe the issue (e.g., location, urgency, type)"></textarea>

                <label for="location">Location</label>
                <input type="text" name="location" id="location" placeholder="Enter location Of Issue">

                <label for="image">Upload Image</label>
                <input type="file" name="image" id="image" accept="image/*" required>

                <button type="submit" class="btn">Submit Report</button>
            </form>
        </div>

    </body>
</html>
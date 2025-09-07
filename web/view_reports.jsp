<%@ page import="java.sql.*, db.DBConnector" %>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
    int ngo_id = (Integer) session.getAttribute("ngo_id");
    if (ngo_id == 0) {
        response.sendRedirect("login_ngo.jsp");
        return;
    }
%>
<html>
    <head>
        <title>View Assigned Reports | NGO Dashboard</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #2e86de;
                --secondary: #f1f6ff;
                --bg: #f7f9fb;
                --text: #2d3436;
                --card: #ffffff;
            }

            * { box-sizing: border-box; margin: 0; padding: 0; }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--bg);
                color: var(--text);
            }

            .container {
                max-width: 1200px;
                margin: 40px auto;
                padding: 20px;
            }

            h1 {
                color: var(--primary);
                margin-bottom: 30px;
                text-align: center;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background-color: var(--card);
                border-radius: 12px;
                overflow: hidden;
                box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            }

            th, td {
                padding: 12px 15px;
                text-align: center;
            }

            th {
                background-color: var(--primary);
                color: white;
            }

            tr:nth-child(even) {
                background-color: var(--secondary);
            }

            tr:hover {
                background-color: #d0e4ff;
            }

            .status-select {
                padding: 6px 10px;
                border-radius: 6px;
                border: 1px solid #ccc;
                font-weight: 500;
                background-color: #ffffff;
                color: var(--text);
            }

            .update-btn {
                padding: 6px 12px;
                background-color: var(--primary);
                color: #fff;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-weight: 600;
                transition: background 0.3s ease;
            }

            .update-btn:hover {
                background-color: #1b63b9;
            }

            a {
                text-decoration: none;
                color: var(--primary);
                font-weight: 500;
            }

            a:hover {
                text-decoration: underline;
            }

            /* Responsive */
            @media screen and (max-width: 768px) {
                table, th, td {
                    font-size: 14px;
                }
            }
        </style>
    </head>
    <body>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <%
            Boolean updateSuccess = (Boolean) session.getAttribute("updateSuccess");
            if (updateSuccess != null && updateSuccess) {%>
        <script>
            Swal.fire({
                toast: true,
                position: 'top',
                icon: 'success',
                title: 'Status Updated!',
                showConfirmButton: false,
                timer: 2000
            });
        </script>
        <%
                session.removeAttribute("updateSuccess"); // Clear after showing
            }
        %>
        <div class="container">
            <h1>Assigned Reports</h1>
            <table>
                <tr>
                    <th>Citizen Name</th>
                    <th>Type</th>
                    <th>Description</th>
                    <th>Location</th>
                    <th>Image</th>
                    <th>Status</th>
                    <th>Update</th>
                </tr>
                <%
                    try {
                        Connection con = DBConnector.getConnection();
                        String query = "SELECT * FROM reports WHERE ngo_id = ? ORDER BY reported_at DESC";
                        PreparedStatement pst = con.prepareStatement(query);
                        pst.setInt(1, ngo_id);
                        ResultSet rs = pst.executeQuery();

                        while (rs.next()) {
                            int reportId = rs.getInt("report_id");
                            String name = rs.getString("name");
                            String type = rs.getString("type");
                            String desc = rs.getString("description");
                            String loc = rs.getString("location");
                            String img = rs.getString("image");
                            String status = rs.getString("status");
                %>
                <form action="UpdateReportStatus" method="post">
                    <tr>
                        <td><%= name%></td>
                        <td><%= type%></td>
                        <td><%= desc%></td>
                        <td><%= loc%></td>
                        <td>
                            <% if (img != null && !img.isEmpty()) {%>
                            <a href="<%= img%>" target="_blank">View</a>
                            <% } else { %>
                            N/A
                            <% }%>
                        </td>
                        <td>
                            <select name="status" class="status-select">
                                <option value="Pending" <%= "Pending".equals(status) ? "selected" : ""%>>Pending</option>
                                <option value="In Progress" <%= "In Progress".equals(status) ? "selected" : ""%>>In Progress</option>
                                <option value="Resolved" <%= "Resolved".equals(status) ? "selected" : ""%>>Resolved</option>
                                <option value="Rejected" <%= "Rejected".equals(status) ? "selected" : ""%>>Rejected</option>
                            </select>
                        </td>
                        <td>
                            <input type="hidden" name="report_id" value="<%= reportId%>">
                            <button type="submit" class="update-btn">Update</button>
                        </td>
                    </tr>
                </form>
                <%
                        }
                        rs.close();
                        pst.close();
                        con.close();
                    } catch (Exception e) {
                        out.println("Error: " + e.getMessage());
                    }
                %>
            </table>
        </div>
    </body>
</html>
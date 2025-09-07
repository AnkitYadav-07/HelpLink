<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="db.DBConnector"%>
<%
    String citizen_id = (String) session.getAttribute("citizen_id");
    if (citizen_id == null) {
        System.out.println("Not found");
        response.sendRedirect("login_citizen.jsp");
    } else {
        Connection con = DBConnector.getConnection();
        String query = "SELECT * FROM reports WHERE citizen_id=? ORDER BY reported_at DESC";
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, citizen_id);
        ResultSet rs = pst.executeQuery();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>My Reports | HelpLink</title>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Inter', sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 0;
            }

            .navbar {
                background-color: #fff;
                padding: 15px 30px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
                display: flex;
                justify-content: space-between;
            }

            .navbar h1 {
                color: #2e86de;
                font-size: 24px;
            }

            .navbar a {
                text-decoration: none;
                color: #333;
                margin-left: 20px;
                font-weight: 600;
            }

            .navbar a:hover {
                color: #2e86de;
            }

            .container {
                max-width: 1000px;
                margin: 40px auto;
                padding: 20px;
                background-color: #fff;
                border-radius: 10px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            }

            h2 {
                color: #2e86de;
                margin-bottom: 20px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th, td {
                text-align: left;
                padding: 12px 15px;
                border-bottom: 1px solid #ddd;
            }

            th {
                background-color: #f0f4f8;
                color: #333;
            }

            tr:hover {
                background-color: #f9fbff;
            }

            .status {
                font-weight: 600;
                text-transform: capitalize;
            }

            .status.pending {
                color: #ff8c00; /* orange */
                font-weight: 600;
            }
            .status.resolved {
                color: green;
                font-weight: 600;
            }
            .status.rejected {
                color: red;
                font-weight: 600;
            }
            .status.unknown {
                color: gray;
                font-style: italic;
            }


            footer {
                text-align: center;
                padding: 20px;
                font-size: 14px;
                color: #aaa;
                margin-top: 60px;
            }
        </style>
    </head>
    <body>

        <div class="container">
            <h2>Past Reports</h2>
            <table>
                <tr>
                    <th>Type</th>
                    <th>Description</th>
                    <th>Location</th>
                    <th>Reported On</th>
                    <th>Status</th>
                </tr>
                <%while (rs.next()) {
                        String type = rs.getString("type");
                        String description = rs.getString("description");
                        String location = rs.getString("location");
                        String reported_On = rs.getString("reported_at");
                String status = rs.getString("status");%>
                <tr>
                    <td><%=type%></td>
                    <td><%=description%></td>
                    <td><%=location%></td>
                    <td><%=reported_On%></td>
                    <td class="status <%= status != null ? status.toLowerCase() : "unknown"%>">
                        <%= status != null ? status : "Unknown"%>
                    </td>

                </tr>
                <%
                        }
                    }
                %>
            </table>
        </div>

        <footer>
            &copy; 2025 HelpLink. All rights reserved.
        </footer>

    </body>
</html>
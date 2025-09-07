<%@page import="java.sql.*"%>
<%@page import="db.DBConnector"%>
<%
    Integer ngo_id = (Integer) session.getAttribute("ngo_id");
    if (ngo_id == null || ngo_id == 0) {
        response.sendRedirect("login_ngo.jsp");
        return;
    }

    Connection con = DBConnector.getConnection();
    int totalReports = 0, ongoing = 0, resolved = 0;

    // Count reports
    PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE ngo_id=?");
    ps.setInt(1, ngo_id);
    ResultSet rs = ps.executeQuery();
    if(rs.next()) totalReports = rs.getInt(1);

    ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE ngo_id=? AND status='In progress'");
    ps.setInt(1, ngo_id);
    rs = ps.executeQuery();
    if(rs.next()) ongoing = rs.getInt(1);

    ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE ngo_id=? AND status='Resolved'");
    ps.setInt(1, ngo_id);
    rs = ps.executeQuery();
    if(rs.next()) resolved = rs.getInt(1);

    // Fetch recent reports
    ps = con.prepareStatement("SELECT type, status, reported_at FROM reports WHERE ngo_id=? ORDER BY reported_at DESC LIMIT 5");
    ps.setInt(1, ngo_id);
    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <title>NGO Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: #f7f9fc;
            color: #333;
        }
        .cards {
            display: flex;
            gap: 20px;
            padding: 20px;
        }
        .card {
            flex: 1;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            text-align: center;
            color: #111;
        }
        .card h2 {
            font-size: 28px;
            margin: 10px 0;
        }
        .card.total {
            background-color: rgba(43, 124, 255, 0.2); /* Blue */
            color: #2b7cff;
        }
        .card.ongoing {
            background-color: rgba(255, 165, 0, 0.2); /* Orange */
            color: #d97706;
        }
        .card.resolved {
            background-color: rgba(16, 185, 129, 0.2); /* Green */
            color: #059669;
        }

        .recent-reports {
            margin: 20px;
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        table th, table td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }
        table th {
            background: #f0f4ff;
        }
        .cta {
            display: flex;
            justify-content: flex-end;
            padding: 20px;
        }
        .cta button {
            background: #2b7cff;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }
        .cta button:hover {
            background: #185ed9;
        }
    </style>
</head>
<body>
    <div class="cards">
        <div class="card total">
            <h3>Total Reports</h3>
            <h2><%= totalReports %></h2>
        </div>
        <div class="card ongoing">
            <h3>Ongoing Issues</h3>
            <h2><%= ongoing %></h2>
        </div>
        <div class="card resolved">
            <h3>Resolved Issues</h3>
            <h2><%= resolved %></h2>
        </div>
    </div>

    <div class="recent-reports">
        <h3>Recent Reports</h3>
        <table>
            <tr>
                <th>Issue</th>
                <th>Status</th>
                <th>Date</th>
            </tr>
            <%
                while(rs.next()){
            %>
            <tr>
                <td><%= rs.getString("type") %></td>
                <td><%= rs.getString("status") %></td>
                <td><%= rs.getString("reported_at") %></td>
            </tr>
            <% } %>
        </table>
    </div>

    <div class="cta">
        <button onclick="window.location.href='view_reports.jsp'">View All Reports</button>
    </div>
</body>
</html>
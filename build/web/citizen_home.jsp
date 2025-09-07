<%@page import="java.sql.ResultSet"%>
<%@page import="db.DBConnector"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma","no-cache"); 
    response.setDateHeader ("Expires", 0); 

    String citizen_id = (String) session.getAttribute("citizen_id");
    if (citizen_id == null) {
        response.sendRedirect("login_citizen.jsp");
        return;
    }

    Connection con = DBConnector.getConnection();

    // Get citizen name
    PreparedStatement pst = con.prepareStatement("SELECT name FROM citizens WHERE citizen_id = ?");
    pst.setString(1, citizen_id);
    ResultSet rs = pst.executeQuery();
    String name = "Citizen";
    if (rs.next()) {
        name = rs.getString("name");
    }

    // Get recent report
    PreparedStatement pst1 = con.prepareStatement("SELECT * FROM reports WHERE citizen_id = ? ORDER BY reported_at DESC LIMIT 1");
    pst1.setString(1, citizen_id);
    ResultSet rs1 = pst1.executeQuery();

    // Count reports by status
    int rejected = 0, ongoing = 0, resolved = 0;

    PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE citizen_id=? AND status='Rejected'");
    ps.setString(1, citizen_id);
    ResultSet rs3 = ps.executeQuery();
    if(rs3.next()) rejected = rs3.getInt(1);

    ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE citizen_id=? AND status='In progress'");
    ps.setString(1, citizen_id);
    rs3 = ps.executeQuery();
    if(rs3.next()) ongoing = rs3.getInt(1);

    ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE citizen_id=? AND status='Resolved'");
    ps.setString(1, citizen_id);
    rs3 = ps.executeQuery();
    if(rs3.next()) resolved = rs3.getInt(1);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Citizen Dashboard | HelpLink</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
<style>
    :root {
        --primary: #2563eb;   /* Refined blue */
        --secondary: #eff6ff;
        --bg: #f9fafb;
        --text: #1f2937;
        --card: #ffffff;
        --accent: #10b981;    /* Green */
        --warning: #f59e0b;   /* Amber */
        --danger: #ef4444;    /* Red */
        --info: #2563eb;      /* Blue */
    }

    body {
        font-family: 'Inter', sans-serif;
        background: var(--bg);
        color: var(--text);
        margin: 0;
        line-height: 1.6;
    }

    .dashboard {
        max-width: 1200px;
        margin: 40px auto;
        padding: 0 20px;
    }

    .welcome-card {
        background: linear-gradient(135deg, var(--primary), #1e40af);
        color: white;
        padding: 35px 30px;
        border-radius: 14px;
        box-shadow: 0 6px 20px rgba(37, 99, 235, 0.25);
        margin-bottom: 40px;
    }
    .welcome-card h2 { margin: 0; font-size: 30px; font-weight: 600; }
    .welcome-card p { margin-top: 12px; font-size: 16px; opacity: 0.9; }

    .stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 24px;
        margin-bottom: 40px;
    }
    .stat-card {
        background: var(--card);
        padding: 24px 20px;
        border-radius: 14px;
        text-align: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.06);
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }
    .stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    }
    .stat-card h2 {
        font-size: 28px;
        margin: 8px 0;
    }
    .stat-card h3 {
        font-size: 16px;
        font-weight: 600;
        margin: 0;
    }

    /* Colored cards */
    .stat-card.rejected { background-color: rgba(239, 68, 68, 0.1); color: #d97706;}
    .stat-card.ongoing { background-color: rgba(37, 99, 235, 0.1); color: #2b7cff;}
    .stat-card.resolved { background-color: rgba(16, 185, 129, 0.1); color: #059669;}

    .reports {
        background: var(--card);
        padding: 28px 24px;
        border-radius: 14px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.06);
    }
    .reports h3 {
        margin-bottom: 20px;
        font-size: 20px;
        font-weight: 600;
        color: var(--primary);
    }
    .report-item {
        padding: 14px 0;
        border-bottom: 1px solid #f0f0f0;
    }
    .report-item:last-child { border-bottom: none; }
    .report-item p { margin: 4px 0; }
    .report-status {
        font-weight: 600;
        padding: 3px 8px;
        border-radius: 6px;
        font-size: 13px;
    }
    .report-status.Resolved { background: var(--accent); color: white; }
    .report-status.Pending { background: var(--warning); color: white; }
    .report-status.Rejected { background: var(--danger); color: white; }

    footer {
        text-align: center;
        padding: 25px;
        margin-top: 50px;
        font-size: 14px;
        color: #9ca3af;
    }
</style>
</head>
<body>

<div class="dashboard">

    <div class="welcome-card">
        <h2>Welcome, <%= name %></h2>
        <p>Track your community reports and stay updated on their progress.</p>
    </div>

    <!-- Stats -->
    <div class="stats">
        <div class="stat-card rejected">
            <h3>Rejected Reports</h3>
            <h2><%= rejected %></h2>
        </div>
        <div class="stat-card ongoing">
            <h3>Ongoing Reports</h3>
            <h2><%= ongoing %></h2>
        </div>
        <div class="stat-card resolved">
            <h3>Resolved Reports</h3>
            <h2><%= resolved %></h2>
        </div>
    </div>

    <!-- Recent Reports -->
    <div class="reports">
        <h3>Last Report</h3>
        <%
            while (rs1.next()) {
        %>
            <div class="report-item">
                <p><%= rs1.getString("description") %></p>
                <p>Status: 
                    <span class="report-status <%= rs1.getString("status") %>">
                        <%= rs1.getString("status") %>
                    </span>
                </p>
            </div>
        <%
            }
        %>
    </div>

</div>

<footer>© 2025 HelpLink - All rights reserved.</footer>

</body>
</html>
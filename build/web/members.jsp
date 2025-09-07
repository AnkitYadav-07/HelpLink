<%@page import="java.sql.*"%>
<%@page import="db.DBConnector"%>
<%@ page session="true" %>
<%
    Integer ngo_id = (Integer) session.getAttribute("ngo_id");
    if (ngo_id == null) {
        response.sendRedirect("login_ngo.jsp");
        return;
    }

    Connection con = DBConnector.getConnection();

    // Handle actions on same page
    String action = request.getParameter("action");
    ResultSet editMember = null;

    if (action != null) {
        if ("delete".equals(action)) {
            String id = request.getParameter("id");
            PreparedStatement ps = con.prepareStatement("DELETE FROM team_members WHERE member_id=? AND ngo_id=?");
            ps.setString(1, id);
            ps.setInt(2, ngo_id);
            ps.executeUpdate();
        }
        else if ("edit".equals(action)) {
            String id = request.getParameter("id");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM team_members WHERE member_id=? AND ngo_id=?");
            ps.setString(1, id);
            ps.setInt(2, ngo_id);
            editMember = ps.executeQuery();
            if (editMember.next()) {
                request.setAttribute("editMember", editMember);
            }
        }
        else if ("update".equals(action)) {
            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String role = request.getParameter("role");

            PreparedStatement ps = con.prepareStatement(
                "UPDATE team_members SET name=?, phone=?, email=?, role=? WHERE member_id=? AND ngo_id=?"
            );
            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, role);
            ps.setString(5, id);
            ps.setInt(6, ngo_id);
            ps.executeUpdate();
        }
    }

    // Fetch all members again (after action)
    String query = "SELECT * FROM team_members WHERE ngo_id=? ORDER BY member_id DESC";
    PreparedStatement pst = con.prepareStatement(query);
    pst.setInt(1, ngo_id);
    ResultSet rs = pst.executeQuery();

    // Count queries
    int totalMembers = 0;
    int totalField = 0;
    int totalCoordinators = 0;

    String countQuery = "SELECT role, COUNT(*) as cnt FROM team_members WHERE ngo_id=? GROUP BY role";
    PreparedStatement pst2 = con.prepareStatement(countQuery);
    pst2.setInt(1, ngo_id);
    ResultSet rsCount = pst2.executeQuery();

    while (rsCount.next()) {
        String role = rsCount.getString("role");
        int cnt = rsCount.getInt("cnt");
        totalMembers += cnt;
        if ("Field Worker".equalsIgnoreCase(role)) totalField = cnt;
        if ("Coordinator".equalsIgnoreCase(role)) totalCoordinators = cnt;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Members Management | HelpLink NGO</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: 'Segoe UI', sans-serif; margin: 0; padding: 0; }
        .container { width: 90%; margin: 40px auto; }
        .page-header { background: linear-gradient(135deg, #4e73df, #224abe); color: white; padding: 20px; border-radius: 8px; text-align: center; margin-bottom: 30px; }
        .row { display: flex; gap: 20px; }
        .col-left { flex: 2; }
        .col-right { flex: 1; display: flex; flex-direction: column; gap: 20px; }
        .card { background: #fff; border-radius: 12px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); padding: 20px; }
        .card h5 { margin: 0 0 15px; font-size: 18px; color: #333; }
        table { width: 100%; border-collapse: collapse; font-size: 15px; }
        table thead { background-color: #4e73df; color: white; }
        table th, table td { padding: 12px; border-bottom: 1px solid #eee; text-align: left; }
        .btn { padding: 6px 10px; border-radius: 6px; text-decoration: none; color: white; font-size: 13px; margin-right: 5px; border: none; cursor: pointer; }
        .btn-warning { background: #f59e0b; }
        .btn-danger { background: #ef4444; }
        .btn-warning:hover { background: #d97706; }
        .btn-danger:hover { background: #dc2626; }
        .stat-card { text-align: center; padding: 25px 15px; border-radius: 12px; color: white; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .bg-blue { background: linear-gradient(135deg, #2563eb, #1e40af); }
        .bg-green { background: linear-gradient(135deg, #10b981, #047857); }
        .bg-purple { background: linear-gradient(135deg, #9333ea, #6b21a8); }
        .stat-card i { font-size: 28px; margin-bottom: 10px; }
        .stat-card h3 { font-size: 32px; margin: 10px 0 5px; font-weight: bold; }
        .stat-card p { margin: 0; font-size: 16px; font-weight: 500; }
        .edit-form { margin-top: 25px; }
        .edit-form input { display:block; margin:10px 0; padding:8px; width:100%; }
    </style>
</head>
<body>
<div class="container">
    <!-- Page Header -->
    <div class="page-header">
        <h2><i class="fa-solid fa-people-group"></i> Members Management</h2>
        <p>Manage, assign, and track your NGO's field Members</p>
    </div>

    <div class="row">
        <!-- Members Table -->
        <div class="col-left">
            <div class="card">
                <h5><i class="fa-solid fa-list"></i> Members</h5>
                <table>
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Join Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while(rs.next()) {
                            String id = rs.getString("member_id");
                            String name = rs.getString("name");
                            String phone = rs.getString("phone");
                            String email = rs.getString("email");
                            String role = rs.getString("role");
                            String date = rs.getString("joined_date"); %>
                            <tr>
                                <td><%=name%></td>
                                <td><%=phone%></td>
                                <td><%=email%></td>
                                <td><%=role%></td>
                                <td><%=date%></td>
                                <td>
                                    <!-- Edit Button -->
                                    <form method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="edit">
                                        <input type="hidden" name="id" value="<%=id%>">
                                        <button type="submit" class="btn btn-warning"><i class="fa-solid fa-pen"></i></button>
                                    </form>
                                    <!-- Delete Button -->
                                    <form method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="<%=id%>">
                                        <button type="submit" class="btn btn-danger" onclick="return confirm('Delete this member?');"><i class="fa-solid fa-trash"></i></button>
                                    </form>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>

                <!-- Edit Form -->
                <%
                    if(editMember != null && editMember.isBeforeFirst() == false) {
                %>
                <div class="edit-form">
                    <h3>Edit Member</h3>
                    <form method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="<%=editMember.getString("member_id")%>">

                        <input type="text" name="name" value="<%=editMember.getString("name")%>" placeholder="Name">
                        <input type="text" name="phone" value="<%=editMember.getString("phone")%>" placeholder="Phone">
                        <input type="email" name="email" value="<%=editMember.getString("email")%>" placeholder="Email">
                        <input type="text" name="role" value="<%=editMember.getString("role")%>" placeholder="Role">

                        <button type="submit" class="btn btn-warning">Update</button>
                    </form>
                </div>
                <% } %>
            </div>
        </div>

        <!-- Stats Cards -->
        <div class="col-right">
            <div class="stat-card bg-blue">
                <i class="fa-solid fa-users"></i>
                <h3><%= totalMembers %></h3>
                <p>Total Members</p>
            </div>
            <div class="stat-card bg-green">
                <i class="fa-solid fa-person-digging"></i>
                <h3><%= totalField %></h3>
                <p>Field Workers</p>
            </div>
            <div class="stat-card bg-purple">
                <i class="fa-solid fa-user-tie"></i>
                <h3><%= totalCoordinators %></h3>
                <p>Coordinators</p>
            </div>
        </div>
    </div>
</div>
</body>
</html>
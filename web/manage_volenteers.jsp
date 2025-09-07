<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="db.DBConnector"%>
<%@page import="java.sql.Connection"%>
<%@ page session="true" %>
<%
    Integer ngo_id = (Integer) session.getAttribute("ngo_id");
    if (ngo_id == null) {
        response.sendRedirect("login_ngo.jsp");
        return;
    } else {
        Connection con = DBConnector.getConnection();
        String query = "SELECT * FROM team_members WHERE ngo_id=? ORDER BY member_id DESC LIMIT 5";
        PreparedStatement pst = con.prepareStatement(query);
        pst.setInt(1, ngo_id);
        ResultSet rs = pst.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Members Management | HelpLink NGO</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f8f9fa;
                font-family: 'Segoe UI', sans-serif;
            }
            .page-header {
                background: linear-gradient(135deg, #4e73df, #224abe);
                color: white;
                padding: 20px;
                border-radius: 8px;
            }
            .card {
                border-radius: 12px;
            }
            .btn-custom {
                background-color: #4e73df;
                color: white;
            }
            .btn-custom:hover {
                background-color: #3752a6;
                color: white;
            }
            table thead {
                background-color: #4e73df;
                color: white;
            }
            .form-label {
                font-weight: 500;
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

        <div class="container my-5">

            <!-- Page Header -->
            <div class="page-header mb-4 text-center">
                <h2><i class="fa-solid fa-people-group"></i>Members Management</h2>
                <p class="mb-0">Manage, assign, and track your NGO's field Members</p>
            </div>

            <div class="row g-4">
                <!-- Add Volunteer Form -->
                <div class="col-lg-4">
                    <div class="card shadow-sm">
                        <div class="card-header bg-white">
                            <h5 class="mb-0"><i class="fa-solid fa-user-plus"></i> Add New Member</h5>
                        </div>
                        <div class="card-body">
                            <form action="AddVolunteerServlet" method="post">
                                <div class="mb-3">
                                    <label class="form-label">Name</label>
                                    <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Phone</label>
                                    <input type="text" name="phone" class="form-control" placeholder="+91 9876543210" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Email</label>
                                    <input type="email" name="email" class="form-control" placeholder="volunteer@example.com">
                                </div>
                                <div class="form-label">
                                    <label for="role">Role</label>
                                    <select id="role" name="role" required class="form-control">
                                        <option value="">-- Select --</option>
                                        <option value="Field Worker">Field Worker</option>
                                        <option value="Coordinator">Coordinator</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Join Date</label>
                                    <input type="date" name="joined_date" class="form-control" required>
                                </div>
                                <div class="text-end">
                                    <button type="submit" class="btn btn-custom"><i class="fa-solid fa-plus"></i>Add Members</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Volunteer Table -->
                <div class="col-lg-8">
                    <div class="card shadow-sm">
                        <div class="card-header bg-white">
                            <h5 class="mb-0"><i class="fa-solid fa-list"></i>Recently Joined Members</h5>
                        </div>
                        <div class="card-body">
                            <table class="table table-hover align-middle">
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
                                    <% while (rs.next()) {
                                            String id = rs.getString("member_id");
                                            String name = rs.getString("name");
                                            String phone = rs.getString("phone");
                                            String email = rs.getString("email");
                                            String role = rs.getString("role");
                                            String date = rs.getString("joined_date");%>
                                    <tr>
                                        <td><%=name%></td>
                                        <td><%=phone%></td>
                                        <td><%=email%></td>
                                        <td><%=role%></td>
                                        <td><%=date%></td>
                                        <td>
                                            <!-- Edit button -->
                                            <form action="EditVolunteerServlet" method="post" style="display:inline;">
                                                <input type="hidden" name="id" value="<%=id%>">
                                                <button type="submit" class="btn btn-warning">
                                                    <i class="fa-solid fa-pen"></i>
                                                </button>
                                            </form>

                                            <!-- Delete button -->
                                            <form action="DeleteVolunteerServlet" method="post" style="display:inline;">
                                                <input type="hidden" name="id" value="<%=id%>">
                                                <button type="submit" class="btn btn-danger">
                                                    <i class="fa-solid fa-trash"></i>
                                                </button>
                                            </form>
                                        </td>


                                    </tr>
                                    <% }
                                        }%>
                                </tbody>
                            </table>
                            <div class="cta">
                                <button onclick="window.location.href = 'members.jsp'">View All Members</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
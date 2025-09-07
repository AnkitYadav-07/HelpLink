<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>
<%
    String citizen_id = (String)session.getAttribute("citizen_id");
    if(citizen_id == null){
        response.sendRedirect("login_citizen.jsp");
        return;
    }

    String name = "", email = "", age = "", location = ""  ,number = "";
    try {
        Connection con = DBConnector.getConnection();
        PreparedStatement pst = con.prepareStatement("SELECT * FROM citizens WHERE citizen_id = ?");
        pst.setString(1, citizen_id);
        ResultSet rs = pst.executeQuery();
        if(rs.next())
        {
            name = rs.getString("name");
            email = rs.getString("email");
            age = rs.getString("age");
            location = rs.getString("location");
            number = rs.getString("number");
        }
    }
    catch(Exception e)
    {
        out.println("Error: " + e.getMessage());
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Profile | HelpLink</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background-color: #fff;
            color: #000;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background-color: #f5f5f5;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
        }
        h2 {
            margin-bottom: 20px;
            font-size: 26px;
        }
        label {
            display: block;
            margin: 12px 0 5px;
            font-size: 14px;
        }
        input[type="text"], input[type="email"], input[type="number"] {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 6px;
            background-color: #fff;
            color: black;
        }
        button {
            margin-top: 20px;
            padding: 12px 20px;
            background-color: #0984e3;
            color: #fff;
            border: none;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
        }
        button:hover {
            background-color: #66ccff;
        }
    </style>
</head>
<body>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<%
Boolean updateSuccess = (Boolean) session.getAttribute("updateSuccess");
if(updateSuccess != null && updateSuccess)
{%>
<script>
    Swal.fire({
    toast: true,
    position: 'top',
    icon: 'success',
    title: 'Profile Updated!',
    showConfirmButton: false,
    timer: 2000
});
</script>
<%
        session.removeAttribute("updateSuccess"); // Clear after showing
    }
%>
<div class="container">
    <h2>Update Profile</h2>
    <form action="UpdateCitizenProfile" method="post">
        <label>Name</label>
        <input type="text" name="name" value="<%=name%>" required>

        <label>Email</label>
        <input type="email" name="email" value="<%=email%>" required>
        
        <label>Phone</label>
        <input type="text" name="number" value="<%=number%>" required>

        <label>Age</label>
        <input type="text" name="age" value="<%=age%>" required>

        <label>Location</label>
        <input type="text" name="location" value="<%=location%>" required>

        <button type="submit">Update</button>
    </form>
</div>
</body>
</html>
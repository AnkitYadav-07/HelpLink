package controller;

import db.DBConnector;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AddVolunteerServlet extends HttpServlet
{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("ngo_dashboard.jsp");
    }
    
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String role = request.getParameter("role");
        String date = request.getParameter("joined_date");
        
        HttpSession session = request.getSession(true);
        Integer ngo_id =  (Integer)session.getAttribute("ngo_id");
        
        String query = "INSERT INTO team_members (ngo_id, name, phone, email, role, joined_date) VALUES (?, ?, ?, ?, ?, ?)";
        
        if(ngo_id == null)
        {
            System.out.println("Registration Number Is Null");
        }
            try {
            Connection con = DBConnector.getConnection();
            PreparedStatement pst = con.prepareStatement(query);
            pst.setInt(1, ngo_id);
            pst.setString(2, name);
            pst.setString(3, phone);
            pst.setString(4, email);
            pst.setString(5, role);
            pst.setDate(6, Date.valueOf(date));
            int row = pst.executeUpdate();
            
             if(row >0)
             {
                 System.out.println("Added");
                 response.sendRedirect("manage_volenteers.jsp");
             }
            }
        catch (SQLException e)
        {
            System.out.println(e);
        }
    }
}
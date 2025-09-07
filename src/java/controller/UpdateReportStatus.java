package controller;

import db.DBConnector;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdateReportStatus extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
       response.sendRedirect("view_reports.jsp");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String report_id = request.getParameter("report_id");
        String status = request.getParameter("status");
        
        try
        {
            Connection con = DBConnector.getConnection();
            String query = "UPDATE reports SET status = ? WHERE report_id = ?";
            PreparedStatement pst = con.prepareStatement(query);
            
            pst.setString(1, status);
            pst.setString(2, report_id);
            pst.executeUpdate();
            HttpSession session = request.getSession();
            session.setAttribute("updateSuccess", true);
            response.sendRedirect(request.getHeader("referer"));
        }
        catch (SQLException e)
        {
            System.out.println(e);
        }
    } 
}
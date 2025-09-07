package controller;

import javax.servlet.annotation.MultipartConfig;
import dao.NgoDAO;
import dao.CitizenDAO;
import db.DBConnector;
import dto.ReportsDTO;
import dto.UserDTO;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import model.Reports_Model;

@WebServlet(name = "ReportIssueServlet", urlPatterns = {"/ReportIssueServlet"})
@MultipartConfig
public class ReportIssueServlet extends HttpServlet
{

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("login_citizen.jsp");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        try
        {
            String type = request.getParameter("type");
            String description = request.getParameter("description");
            String location = request.getParameter("location");
            Part filePart = request.getPart("image");
            String fileName = filePart.getSubmittedFileName();
            
            String uploadPath = getServletContext().getRealPath("")+"Images";
            File uploadDir = new File(uploadPath);
            if(!uploadDir.exists())uploadDir.mkdirs();
            
            filePart.write(uploadPath + File.separator +fileName);
            String image = "Images/" + fileName;

            //Fetching Email From Session Because It is Secure And Then Fetching Name And Number From The Database Using Email
            HttpSession session = request.getSession(true);
            String email = (String) session.getAttribute("email");

            if (email == null)
            {
                System.out.println("Email Is Null");
                response.sendRedirect("login_citizen.jsp");
            }
            else
            {
                String name = null;
                String number = null;
                String citizen_id = null;
                double latitude = 0;
                double longitude = 0;

                Connection con = DBConnector.getConnection();
                String query = "SELECT * FROM citizens WHERE email = ?";
                PreparedStatement pst = con.prepareStatement(query);
                pst.setString(1, email);
                ResultSet rs = pst.executeQuery();

                if (rs.next())
                {
                    name = rs.getString("name");
                    number = rs.getString("number");
                    latitude = Double.parseDouble(rs.getString("latitude"));
                    longitude = Double.parseDouble(rs.getString("longitude"));
                    citizen_id = rs.getString("citizen_id");

                    ReportsDTO rep = new ReportsDTO();
                    UserDTO user = new UserDTO();
                    
                    rep.setDescription(description);
                    rep.setImage(image);
                    rep.setLocation(location);
                    rep.setType(type);
                    
                    user.setEmail(email);
                    user.setName(name);
                    user.setNumber(number);
                    user.setCitizen_id(citizen_id);
                    
                    CitizenDAO dao = new CitizenDAO();
                    dao.getCitizenByEmail(email);
                    user.setLatitude(latitude);
                    user.setLongitude(longitude);
                    
                    Reports_Model mod = new Reports_Model();
                    boolean send = mod.isReported(rep, user);

                    if (send)
                    {
                        System.out.println("Report Submitted");
                        session.setAttribute("reportSuccess", true); // pass variable to JSP
                        response.sendRedirect(request.getHeader("referer"));
                    }
                    else
                    {
                        System.out.println("Wrong");
                        response.sendRedirect("login_citizen.jsp");
                    }
                }
            }
        }
        catch (SQLException e)
        {
            System.out.println(e);
        }
    }
}
package controller;

import dto.UserDTO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Update_Model;

@WebServlet(name = "UpdateCitizenProfile", urlPatterns = {"/UpdateCitizenProfile"})
public class UpdateCitizenProfile extends HttpServlet
{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("login_citizen.jsp");
    }
    
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String number = request.getParameter("number");
            String location = request.getParameter("location");
            String age = request.getParameter("age");
            HttpSession session = request.getSession();
            String citizen_id = (String)session.getAttribute("citizen_id");
                                      
            UserDTO user = new UserDTO();
            user.setAge(age);
            user.setName(name);
            user.setEmail(email);
            user.setLocation(location);
            user.setNumber(number);
            user.setCitizen_id(citizen_id);
            
            Update_Model update = new Update_Model();
            boolean updated = update.UpdateCitizen(user);
            
            if(updated)
            {
                session.setAttribute("updateSuccess", true);
                response.sendRedirect(request.getHeader("referer"));
            }
            else
            {
                response.sendRedirect("citizen_profile_update.jsp");
            }
        }
        catch (SQLException e)
        {
            System.out.println(e);
        }
    }
}